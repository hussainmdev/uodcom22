extension StringExtention on String {
  String normalizeArabicText() {
    return replaceAll(RegExp(r'[أآإ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll('االله', 'الله');
  }
}
