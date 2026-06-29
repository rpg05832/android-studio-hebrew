# Android Studio בעברית

חבילת שפה עברית לא רשמית עבור **Android Studio 2025.3.x** על בסיס IntelliJ Platform build `253`.

החבילה מתרגמת תפריטים, פעולות, חלונות, הגדרות, בדיקות, תיקונים מהירים וחלק גדול מהודעות השגיאה לעברית. היא מותקנת כתוסף רגיל בלבד, ללא שינוי קבצי ההתקנה של Android Studio.

## הורדה והתקנה

מומלץ להתקין את:

`hebrew-language-pack-253-plugin.zip`

אפשר גם להתקין ישירות את:

`hebrew-language-pack-253.jar`

שלבי התקנה:

1. פתח את Android Studio.
2. עבור אל `Settings` > `Plugins`.
3. לחץ על גלגל השיניים.
4. בחר `Install Plugin from Disk...`.
5. בחר את `hebrew-language-pack-253-plugin.zip`.
6. סגור ופתח את Android Studio מחדש, גם אם לא מוצע Restart אוטומטי.
7. אם השפה לא הופעלה לבד: עבור אל `Settings` > `Appearance & Behavior` > `System Settings` > `Language and Region`, ובחר `Hebrew`.

## מה כלול

- קבצי תרגום עבור Android Studio / IntelliJ build `253`.
- כיסוי מורחב לתפריטי `File`, `Edit`, `View`, `Navigate`, `Code`, `Refactor`, `Build`, `Run`, `Tools`, `VCS`, `Window`, `Help`.
- תרגום נוסף לפעולות Android Studio שמוגדרות בקבצי plugin XML פנימיים.
- תיקונים לשורות תרגום שהיו דבוקות או פגומות.
- תרגום משופר להודעות שגיאה, בדיקות, quick fixes ותפריטי Android.

## מגבלות ידועות

- זהו תוסף שפה, ולכן הוא מתרגם טקסט בלבד. הוא לא משנה את כיוון ממשק Android Studio ל-RTL מלא.
- שמות טכנולוגיה ומוצרים כמו `Gradle`, `Kotlin`, `Git`, `XML`, `Firebase`, `Logcat` נשארים בדרך כלל באנגלית.
- חלק קטן מהטקסטים ב-Android Studio קשיחים בקוד או נטענים ממנגנונים שלא תמיד ניתנים לדריסה דרך תוסף שפה.

## בנייה מחדש

דרישות:

- Windows PowerShell
- Java/Android Studio אינם נדרשים לבנייה הפשוטה של ה-JAR

הרצה:

```powershell
powershell -ExecutionPolicy Bypass -File .\build-plugin.ps1
```

הפקודה יוצרת מחדש את:

- `hebrew-language-pack-253.jar`
- `hebrew-language-pack-253-plugin.zip`

## מבנה הפרויקט

```text
localization/he/                         קבצי התרגום
plugin/META-INF/plugin.xml               הגדרת התוסף
build-plugin.ps1                         בניית JAR מתוך המקורות
hebrew-language-pack-253.jar             JAR מוכן להתקנה
hebrew-language-pack-253-plugin.zip      ZIP מוכן להתקנה דרך Install Plugin from Disk
```

## הסרה

ב-Android Studio:

`Settings` > `Plugins` > בחר את התוסף > `Uninstall`

לאחר מכן סגור ופתח את Android Studio.

## כתב ויתור

הפרויקט קהילתי ולא רשמי. Android Studio, IntelliJ, JetBrains ו-Google הם סימנים/מוצרים של בעליהם. השימוש על אחריות המשתמש בלבד.
