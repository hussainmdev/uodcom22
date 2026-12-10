-- upload_mid is SECURITY DEFINER and has no role check, so only trusted
-- server-side callers (service_role) may execute it.
revoke execute on function public.upload_mid(jsonb) from public, anon, authenticated;
grant execute on function public.upload_mid(jsonb) to service_role;

-- Signed-in users may change only their own grade visibility, never
-- role, email or name.
revoke update on public.users from anon, authenticated;
grant update (is_included) on public.users to authenticated;

drop policy "users can change their grades visibility" on public.users;
create policy "users can change their grades visibility" on public.users
  for update
  to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);
