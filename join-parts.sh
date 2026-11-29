#!/bin/bash
# دمج أي أجزاء (*.part1 .part2 ...) الموضوعة بجانب هذا السكربت + تحقق البصمات
# تطبيق ملاحظاتي My Notes — يتعامل تلقائياً مع أجزاء APK وأجزاء ZIP معاً
set -e
shopt -s nullglob
firsts=(*.part1)
if [ ${#firsts[@]} -eq 0 ]; then
  echo "[خطأ] لا يوجد أي ملف أجزاء *.part1 في هذا المجلد"
  echo "ضع الأجزاء وسكربت الدمج في مجلد واحد ثم شغّله مجدداً"
  exit 1
fi
for f1 in "${firsts[@]}"; do
  base="${f1%.part1}"
  echo "دمج أجزاء: $base.part1، part2، ..."
  cat $(ls "$base".part[0-9]* | sort -V) > "$base"
  echo "  ✓ تم الدمج في: $base"
done
echo
ok=1
for s in *.sha256; do
  if sha256sum -c "$s"; then
    echo "  ✓ البصمة مطابقة: $s"
  else
    ok=0
    echo "  [خطأ] بصمة لا تطابق: $s — أعد تنزيل الجزء التالف"
  fi
done
echo
if [ $ok -eq 1 ]; then
  echo "✅ كل الملفات المدمجة سليمة 100%"
  echo "   - أجزاء ZIP → فك الضغط عادي"
  echo "   - أجزاء APK → ثبّت الملف المدمج كأي تطبيق"
else
  exit 1
fi
