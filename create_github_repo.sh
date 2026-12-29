#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

REPO_NAME="${1:-CodeBoxAndroid}"

if ! command -v git >/dev/null 2>&1; then
  echo "خطأ: git غير مثبت."
  exit 1
fi
if ! command -v gh >/dev/null 2>&1; then
  echo "خطأ: GitHub CLI (gh) غير مثبت."
  exit 1
fi
if ! gh auth status >/dev/null 2>&1; then
  echo "سجّل الدخول أولاً بالأمر: gh auth login"
  exit 1
fi
if [ ! -f "settings.gradle.kts" ] || [ ! -d "app/src/main" ]; then
  echo "خطأ: شغّل السكربت من مجلد CodeBoxAndroid بعد فك ضغط المشروع."
  exit 1
fi

if [ ! -d .git ]; then
  git init -b main
fi

if ! git config user.name >/dev/null; then
  git config user.name "CodeBox User"
fi
if ! git config user.email >/dev/null; then
  git config user.email "codebox@users.noreply.github.com"
fi

git add .
if ! git diff --cached --quiet; then
  git commit -m "Create CodeBox Android editor project"
else
  echo "لا توجد تغييرات جديدة لإضافتها إلى commit."
fi

if git remote get-url origin >/dev/null 2>&1; then
  echo "يوجد remote باسم origin بالفعل؛ لن أستبدله."
  echo "راجع الرابط بالأمر: git remote -v"
  exit 2
fi

gh repo create "$REPO_NAME" --private --source=. --remote=origin --push

echo "تم إنشاء المستودع الخاص ورفع المصدر: $REPO_NAME"
echo "افتح تبويب Actions لمتابعة بناء APK."
