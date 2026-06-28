# Android Studio בעברית 🇮🇱

תרגום מלא של ממשק המשתמש של **Android Studio 2025.3.2** (IntelliJ build 253) לעברית —
כ-47,000 מחרוזות ב-354 קובצי משאבים.

יש **שתי דרכי התקנה**: תוסף (קל ובטוח) או סקריפט (כיסוי מלא כולל התפריטים).

---

## דרך 1 — התקנת התוסף (מומלץ להתחלה · בטוח · הפיך)
מתרגם חלק גדול מהממשק (פאנלים, דיאלוגים, Git, Android, Kotlin ועוד). לא דורש מנהל, לא נוגע בקובצי הליבה.
> הערה: בשיטה זו **שורת התפריט הראשית והגדרות הליבה עשויות להישאר באנגלית** (מגבלת פלטפורמה — נקודת ההרחבה ללשון שמורה ל-JetBrains).

1. הורד את `hebrew-language-pack-253.jar`.
2. ב-Android Studio: **Settings ⚙ → Plugins → ⚙ → Install Plugin from Disk…** ובחר את ה-jar.
3. **Settings → Appearance & Behavior → System Settings → Language and Region → Language = Hebrew**.
4. **Restart IDE**.
5. להסרה: Settings → Plugins → Hebrew Language Pack → Uninstall.

---

## דרך 2 — תרגום מלא (כולל תפריטים · דורש מנהל)
מחליף את קובצי ה-.properties המקוריים בעברית — מתרגם **הכול**, כולל שורת התפריט.

1. **סגור לגמרי את Android Studio** (ודא שאין `studio64`/`java` רץ ב-Task Manager).
2. PowerShell **כמנהל**, מתוך תיקיית הריפו:
   ```powershell
   powershell -ExecutionPolicy Bypass -File translate-inplace.ps1
   ```
3. פתח את Android Studio.

**שחזור (ביטול מלא):**
```powershell
powershell -ExecutionPolicy Bypass -File restore-all.ps1
```
כל קובץ מגובה אוטומטית ל-`<jar>.hebak` לפני שינוי.

> אם Android Studio מותקן בנתיב אחר — ערוך את המשתנה `$as` בתחילת `translate-inplace.ps1`.

---

## בנייה מחדש של התוסף (אופציונלי)
```powershell
powershell -ExecutionPolicy Bypass -File build-plugin.ps1
```
בונה מחדש את ה-jar מתוך `localization/he` + `plugin/META-INF/plugin.xml`.

## מבנה
```
localization/he/        קובצי התרגום (354 קבצים, escaped \uXXXX)
plugin/META-INF/plugin.xml
hebrew-language-pack-253.jar   התוסף המוכן להתקנה
translate-inplace.ps1   תרגום מלא במקום
restore-all.ps1         שחזור מגיבוי
build-plugin.ps1        בניית ה-jar מחדש
```

## מגבלות חשובות ⚠️
- **אין תמיכת RTL** — הטקסט בעברית, אך פריסת הממשק נשארת משמאל-לימין (מגבלת IntelliJ).
- **דרך 2 נשברת בעדכון** של Android Studio — צריך להריץ שוב את `translate-inplace.ps1` לאחר כל עדכון.
- דרך 2 דורשת הרשאות מנהל (כתיבה ל-`Program Files`) ו-Android Studio סגור.
- מותאם ל-build 253 (Android Studio 2025.3.2). גרסאות אחרות עשויות לדרוש התאמה.

## כתב ויתור
המחרוזות המקוריות שייכות ל-JetBrains / Google. זהו פרויקט קהילתי לא-רשמי, ללא קשר רשמי אליהם. השימוש על אחריותך בלבד.
