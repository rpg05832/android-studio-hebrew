# Android Studio בעברית 🇮🇱

תרגום **מלא** של ממשק המשתמש של **Android Studio 2025.3.2** (IntelliJ build 253) לעברית —
כל התפריטים, תתי־התפריטים, הדיאלוגים, ההגדרות והאינספקציות. כ-47,000 מחרוזות.

## התקנה (פשוט — דרך תוסף)
1. הורד את `hebrew-language-pack-253.jar`.
2. ב-Android Studio: **Settings ⚙ → Plugins → ⚙ (גלגל שיניים) → Install Plugin from Disk…** ובחר את ה-jar.
3. **Settings → Appearance & Behavior → System Settings → Language and Region → Language = Hebrew (עברית)**.
4. **Restart IDE**.

זהו — הממשק כולו בעברית. ✅
לא דורש הרשאות מנהל, לא נוגע בקובצי ההתקנה, וניתן להסרה בקליק (Plugins → Uninstall).

## בנייה מחדש של התוסף (אופציונלי, למפתחים)
```powershell
powershell -ExecutionPolicy Bypass -File build-plugin.ps1
```
בונה מחדש את ה-jar מתוך `localization/he` + `plugin/META-INF/plugin.xml`.

## מבנה הפרויקט
```
hebrew-language-pack-253.jar    התוסף המוכן להתקנה
localization/he/                354 קובצי התרגום (escaped \uXXXX)
plugin/META-INF/plugin.xml      מקור התוסף
build-plugin.ps1                בניית ה-jar מחדש מהמקורות
```

## הערות
- **אין תמיכת RTL** — הטקסט בעברית, אך פריסת הממשק נשארת משמאל-לימין (מגבלת פלטפורמת IntelliJ).
- מותאם ל-build 253 (Android Studio 2025.3.2). בעדכון גרסה גדול ייתכן שיידרש לעדכן את `until-build` ב-`plugin.xml` ולבנות מחדש.

## כתב ויתור
המחרוזות המקוריות שייכות ל-JetBrains / Google. פרויקט קהילתי לא-רשמי, ללא קשר רשמי אליהם. השימוש על אחריותך בלבד.
