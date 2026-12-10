-- Migration unit 1: schema_changes
-- Transaction mode: transactional
-- Boundary reason: default

SET check_function_bodies = false;

DROP EXTENSION pg_net;

ALTER SCHEMA public OWNER TO postgres;

GRANT CREATE ON SCHEMA public TO PUBLIC;

REVOKE ALL ON SCHEMA public FROM pg_database_owner;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT DELETE, INSERT, SELECT, UPDATE ON TABLES TO anon;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT SELECT, USAGE ON SEQUENCES TO anon;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON ROUTINES TO anon;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT DELETE, INSERT, SELECT, UPDATE ON TABLES TO authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT SELECT, USAGE ON SEQUENCES TO authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON ROUTINES TO authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT DELETE, INSERT, SELECT, UPDATE ON TABLES TO service_role;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT SELECT, USAGE ON SEQUENCES TO service_role;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON ROUTINES TO service_role;

CREATE TYPE public.assessment_item_type AS ENUM (
  'quiz',
  'assignment',
  'seminar',
  'activity'
);

CREATE TYPE public.exam_type AS ENUM (
  'theory',
  'practical',
  'quiz'
);

CREATE TYPE public.midterm_type AS ENUM (
  'practical',
  'theory'
);

CREATE TYPE public.term AS ENUM (
  'first',
  'second'
);

CREATE TYPE public.user_role AS ENUM (
  'student',
  'admin'
);

CREATE FUNCTION public.handle_new_user()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  SECURITY DEFINER
  SET search_path TO ''
  AS $function$
begin
  insert into public.users (id, email, name)
  values (
    new.id, 
    new.email,
    coalesce(new.raw_user_meta_data ->> 'display_name', 'New User')
  );
  return new;
end;
$function$;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();

GRANT ALL ON FUNCTION public.handle_new_user() TO anon;

GRANT ALL ON FUNCTION public.handle_new_user() TO authenticated;

GRANT ALL ON FUNCTION public.handle_new_user() TO service_role;

CREATE FUNCTION public.rls_auto_enable()
  RETURNS event_trigger
  LANGUAGE plpgsql
  SECURITY DEFINER
  SET search_path TO 'pg_catalog'
  AS $function$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN
    SELECT *
    FROM pg_event_trigger_ddl_commands()
    WHERE command_tag IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
      AND object_type IN ('table','partitioned table')
  LOOP
     IF cmd.schema_name IS NOT NULL AND cmd.schema_name IN ('public') AND cmd.schema_name NOT IN ('pg_catalog','information_schema') AND cmd.schema_name NOT LIKE 'pg_toast%' AND cmd.schema_name NOT LIKE 'pg_temp%' THEN
      BEGIN
        EXECUTE format('alter table if exists %s enable row level security', cmd.object_identity);
        RAISE LOG 'rls_auto_enable: enabled RLS on %', cmd.object_identity;
      EXCEPTION
        WHEN OTHERS THEN
          RAISE LOG 'rls_auto_enable: failed to enable RLS on %', cmd.object_identity;
      END;
     ELSE
        RAISE LOG 'rls_auto_enable: skip % (either system schema or not in enforced list: %.)', cmd.object_identity, cmd.schema_name;
     END IF;
  END LOOP;
END;
$function$;

GRANT ALL ON FUNCTION public.rls_auto_enable() TO anon;

GRANT ALL ON FUNCTION public.rls_auto_enable() TO authenticated;

GRANT ALL ON FUNCTION public.rls_auto_enable() TO service_role;

CREATE FUNCTION public.upload_mid (
  payload jsonb
)
  RETURNS TABLE (
    student_name text,
    score        real
  )
  LANGUAGE plpgsql
  SECURITY DEFINER
  AS $function$
DECLARE
    v_subject_name TEXT;
    v_max_score NUMERIC;
    v_avg NUMERIC;
    v_subject_id uuid; 
    v_midterm_id uuid; 
    v_grade_item JSONB;
    v_student_email TEXT;
    v_grade NUMERIC;
    v_student_id uuid;
    v_type midterm_type;
BEGIN
    -- Verify admin role
   
    -- Extract metadata from JSON payload
    v_subject_name := payload -> 'metadata' ->> 'subject_name';
    v_max_score := (payload -> 'metadata' ->> 'max_score')::NUMERIC;
    v_avg := (payload -> 'metadata' ->> 'avg')::NUMERIC;
    v_type := (payload -> 'metadata' ->> 'type')::midterm_type;

    -- Find subject ID
    SELECT id INTO v_subject_id
    FROM subjects
    WHERE title = v_subject_name;

    IF v_subject_id IS NULL THEN
        RAISE EXCEPTION 'Subject with name "%" not found.', v_subject_name;
    END IF;

    -- Insert into midterm table
    INSERT INTO midterm (subject_id, max_score, average_score, type)
    VALUES (v_subject_id, v_max_score, v_avg, v_type)
    RETURNING id INTO v_midterm_id;

    -- Loop through grades array and insert scores
    FOR v_grade_item IN SELECT * FROM jsonb_array_elements(payload -> 'grades')
    LOOP
        v_student_email := v_grade_item ->> 'student_email';
        v_grade := (v_grade_item ->> 'grade')::NUMERIC;

        SELECT id INTO v_student_id
        FROM users
        WHERE email = v_student_email;

        IF v_student_id IS NOT NULL THEN
            INSERT INTO student_midterm_scores (midterm_id, student_id, score, score_of_100)
            VALUES (v_midterm_id, v_student_id, v_grade, (v_grade / v_max_score) * 100);
        END IF;
    END LOOP;

    -- Return filtered results
    RETURN QUERY
    SELECT 
        u.name::TEXT AS student_name,
        sms.score
    FROM student_midterm_scores sms
    JOIN users u ON sms.student_id = u.id 
    WHERE sms.midterm_id = v_midterm_id
      AND u.is_included = FALSE;
END;
$function$;

GRANT ALL ON FUNCTION public.upload_mid(jsonb) TO anon;

GRANT ALL ON FUNCTION public.upload_mid(jsonb) TO authenticated;

GRANT ALL ON FUNCTION public.upload_mid(jsonb) TO service_role;

CREATE TABLE public.assessment_items (
  id                               uuid                        DEFAULT gen_random_uuid() NOT NULL,
  created_at                       timestamp with time zone    DEFAULT now() NOT NULL,
  title                            text                        NOT NULL,
  description                      text,
  type                             public.assessment_item_type NOT NULL,
  max_score                        real                        NOT NULL,
  subject_id                       uuid                        NOT NULL,
  is_part_of_continuous_assessment boolean                     DEFAULT false NOT NULL,
  arabic_title                     text
);

COMMENT ON COLUMN public.assessment_items.is_part_of_continuous_assessment IS 'note weather it is part of continous assessment calculation by the professor';

ALTER TABLE public.assessment_items
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.assessment_items
  ADD CONSTRAINT assessment_items_pkey PRIMARY KEY (id);

GRANT ALL ON public.assessment_items TO anon;

GRANT ALL ON public.assessment_items TO authenticated;

GRANT ALL ON public.assessment_items TO service_role;

CREATE POLICY "Enable read access for all users" ON public.assessment_items
  FOR SELECT
  TO authenticated
  USING (true);

CREATE TABLE public.continuous_assessment (
  id                  uuid                     DEFAULT gen_random_uuid() NOT NULL,
  created_at          timestamp with time zone DEFAULT now() NOT NULL,
  subject_id          uuid                     NOT NULL,
  theory_max_score    real,
  practical_max_score real,
  max_score           double precision         NOT NULL,
  activity_max_score  real
);

ALTER TABLE public.continuous_assessment
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.continuous_assessment
  ADD CONSTRAINT continuous_assessment_pkey PRIMARY KEY (id);

ALTER TABLE public.continuous_assessment
  ADD CONSTRAINT continuous_assessment_subject_id_key UNIQUE (subject_id);

GRANT ALL ON public.continuous_assessment TO anon;

GRANT ALL ON public.continuous_assessment TO authenticated;

GRANT ALL ON public.continuous_assessment TO service_role;

CREATE POLICY "Enable read access for all users" ON public.continuous_assessment
  FOR SELECT
  TO authenticated
  USING (true);

CREATE TABLE public.midterm (
  id            uuid                     DEFAULT gen_random_uuid() NOT NULL,
  created_at    timestamp with time zone DEFAULT now() NOT NULL,
  subject_id    uuid                     NOT NULL,
  max_score     smallint                 NOT NULL,
  average_score real                     NOT NULL,
  type          public.midterm_type      DEFAULT 'theory'::public.midterm_type NOT NULL
);

ALTER TABLE public.midterm
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.midterm
  ADD CONSTRAINT exams_pkey PRIMARY KEY (id);

GRANT ALL ON public.midterm TO anon;

GRANT ALL ON public.midterm TO authenticated;

GRANT ALL ON public.midterm TO service_role;

CREATE POLICY "Enable read access for all users" ON public.midterm
  FOR SELECT
  TO authenticated
  USING (true);

CREATE TABLE public.student_assessment_item (
  student_id         uuid                     NOT NULL,
  assessment_item_id uuid                     NOT NULL,
  score              real                     NOT NULL,
  created_at         timestamp with time zone DEFAULT now() NOT NULL,
  id                 uuid                     DEFAULT gen_random_uuid() NOT NULL
);

ALTER TABLE public.student_assessment_item
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.student_assessment_item
  ADD CONSTRAINT student_assessment_item_assessment_item_id_fkey FOREIGN KEY (assessment_item_id) REFERENCES public.assessment_items(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.student_assessment_item
  ADD CONSTRAINT student_assessment_item_pkey PRIMARY KEY (id);

ALTER TABLE public.student_assessment_item
  ADD CONSTRAINT unique_student_assessment_item UNIQUE (student_id, assessment_item_id);

GRANT ALL ON public.student_assessment_item TO anon;

GRANT ALL ON public.student_assessment_item TO authenticated;

GRANT ALL ON public.student_assessment_item TO service_role;

CREATE POLICY "Enable users to view their own data only" ON public.student_assessment_item
  FOR SELECT
  TO authenticated
  USING ((( SELECT auth.uid() AS uid) = student_id));

CREATE TABLE public.student_assessment_scores (
  id              uuid                     DEFAULT gen_random_uuid() NOT NULL,
  created_at      timestamp with time zone DEFAULT now() NOT NULL,
  assessment_id   uuid                     NOT NULL,
  student_id      uuid                     NOT NULL,
  score           real                     NOT NULL,
  theory_score    real,
  practical_score real,
  activity_score  real
);

ALTER TABLE public.student_assessment_scores
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.student_assessment_scores
  ADD CONSTRAINT student_assessment_scores_assessment_id_fkey FOREIGN KEY (assessment_id) REFERENCES public.continuous_assessment(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.student_assessment_scores
  ADD CONSTRAINT student_assessment_scores_pkey PRIMARY KEY (id);

ALTER TABLE public.student_assessment_scores
  ADD CONSTRAINT unique_student_assessment UNIQUE (student_id, assessment_id);

GRANT ALL ON public.student_assessment_scores TO anon;

GRANT ALL ON public.student_assessment_scores TO authenticated;

GRANT ALL ON public.student_assessment_scores TO service_role;

CREATE POLICY "Enable users to view their own data only" ON public.student_assessment_scores
  FOR SELECT
  TO authenticated
  USING ((( SELECT auth.uid() AS uid) = student_id));

CREATE TABLE public.student_midterm_scores (
  id           uuid DEFAULT gen_random_uuid() NOT NULL,
  student_id   uuid NOT NULL,
  midterm_id   uuid NOT NULL,
  score_of_100 real NOT NULL,
  score        real NOT NULL
);

ALTER TABLE public.student_midterm_scores
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.student_midterm_scores
  ADD CONSTRAINT results_exam_id_fkey FOREIGN KEY (midterm_id) REFERENCES public.midterm(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.student_midterm_scores
  ADD CONSTRAINT student_midterm_scores_pkey PRIMARY KEY (id);

ALTER TABLE public.student_midterm_scores
  ADD CONSTRAINT unique_student_midterm UNIQUE (student_id, midterm_id);

GRANT ALL ON public.student_midterm_scores TO anon;

GRANT ALL ON public.student_midterm_scores TO authenticated;

GRANT ALL ON public.student_midterm_scores TO service_role;

CREATE POLICY "Enable users to view their own data only" ON public.student_midterm_scores
  FOR SELECT
  TO authenticated
  USING ((( SELECT auth.uid() AS uid) = student_id));

CREATE TABLE public.subjects (
  id         uuid                     DEFAULT gen_random_uuid() NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  title      text                     NOT NULL,
  term       public.term              DEFAULT 'second'::public.term NOT NULL
);

ALTER TABLE public.subjects
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.subjects
  ADD CONSTRAINT subjects_pkey PRIMARY KEY (id);

ALTER TABLE public.assessment_items
  ADD CONSTRAINT assessment_items_subject_id_fkey FOREIGN KEY (subject_id) REFERENCES public.subjects(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.continuous_assessment
  ADD CONSTRAINT continuous_assessment_subject_id_fkey FOREIGN KEY (subject_id) REFERENCES public.subjects(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.midterm
  ADD CONSTRAINT midterm_subject_id_fkey FOREIGN KEY (subject_id) REFERENCES public.subjects(id) ON UPDATE CASCADE ON DELETE CASCADE;

GRANT ALL ON public.subjects TO anon;

GRANT ALL ON public.subjects TO authenticated;

GRANT ALL ON public.subjects TO service_role;

CREATE POLICY "Enable read access for all users" ON public.subjects
  FOR SELECT
  TO authenticated
  USING (true);

CREATE TABLE public.users (
  id          uuid                     DEFAULT gen_random_uuid() NOT NULL,
  created_at  timestamp with time zone DEFAULT now() NOT NULL,
  name        text                     NOT NULL,
  email       text                     NOT NULL,
  role        public.user_role         DEFAULT 'student'::public.user_role NOT NULL,
  is_included boolean                  DEFAULT false NOT NULL
);

COMMENT ON COLUMN public.users.is_included IS 'mark students wants their grades to be private';

ALTER TABLE public.users
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.users
  ADD CONSTRAINT users_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id);

ALTER TABLE public.users
  ADD CONSTRAINT users_pkey PRIMARY KEY (id);

ALTER TABLE public.student_assessment_item
  ADD CONSTRAINT student_assessment_item_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.student_assessment_scores
  ADD CONSTRAINT student_assessment_scores_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE public.student_midterm_scores
  ADD CONSTRAINT results_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.users(id);

GRANT ALL ON public.users TO anon;

GRANT ALL ON public.users TO authenticated;

GRANT ALL ON public.users TO service_role;

CREATE POLICY "Enable users to view their own data only" ON public.users
  FOR SELECT
  TO authenticated
  USING ((( SELECT auth.uid() AS uid) = id));

CREATE POLICY "users can change their grades visibility" ON public.users
  FOR UPDATE
  TO authenticated
  USING ((auth.uid() = id))
  WITH CHECK (((email = email) AND (name = name)));
