# MorPhone برای POCO M7 و iPhone 17

این مخزن نسخهٔ شخصی ما از [Tether](https://github.com/amirwmr/tether) را برای آیفون می‌سازد. سیم‌کارت‌ها در POCO M7 می‌مانند. آیفون از طریق بلوتوث رمزگذاری‌شده به پوکو وصل می‌شود تا با همان شماره‌ها تماس بگیریم، پیامک بفرستیم و مخاطبان و سابقهٔ تماس را ببینیم. برای این ارتباط به سرور واسط نیاز نداریم.

## نسخهٔ MorPhone

این نسخهٔ شخصی از Tether با نام و آیکن MorPhone برای هر دو دستگاه، فاصلهٔ مناسب نام مخاطب از آواتار در گفت‌وگو و اصلاح دکمهٔ بازگشت از پیامک آماده شده است. آزمون رابط آیفون، ساخت دو برنامه و امضای نسخهٔ POCO موفق بودند. نصب و تماس روی دو گوشی واقعی هنوز بررسی نشده است.

[دانلود IPA بدون امضا](https://github.com/PeexellZ/tether-iphone-build/releases/tag/untagged-c659e9fb650777c8d5b2) · [دانلود APK امضاشده](https://github.com/PeexellZ/tether-iphone-build/releases/tag/untagged-fc85824e995ee20ac196) · [تصاویر شبیه‌ساز](https://github.com/PeexellZ/tether-iphone-build/releases/tag/untagged-fba269537c1040c7f1c5)

برای نصب آیفون از MyUD با حفظ افزونهٔ Live Activity استفاده کن. نام برنامه در هر دو دستگاه MorPhone است. شناسهٔ بستهٔ پوکو و کلید امضا مثل نسخهٔ شخصی قبلی هستند. [نتایج آزمون](CHANGELOG.md) را ببین.

## نسخهٔ آزمایشی شخصی ۴

شاخهٔ [dev/iphone-4](https://github.com/PeexellZ/tether-iphone-build/tree/dev/iphone-4) شامل تغییرات آیفون و پوکو است. فایل‌ها در [پیش‌نویس‌های خصوصی GitHub](https://github.com/PeexellZ/tether-iphone-build/releases) نگهداری می‌شوند. [شرح تغییرات و نتایج آزمون](CHANGELOG.md) را ببین. نصب و تماس روی دو گوشی واقعی هنوز بررسی نشده است.

[دانلود IPA نهایی بدون امضا](https://github.com/PeexellZ/tether-iphone-build/releases/tag/untagged-3f98dec60b9ec7dbd73c) · [دانلود APK امضاشده](https://github.com/PeexellZ/tether-iphone-build/releases/tag/untagged-dd2ff10c3a8b1dda3c68) · [تصاویر شبیه‌ساز](https://github.com/PeexellZ/tether-iphone-build/releases/tag/untagged-2d06fea48c4b6f61ea94)

### نصب روی POCO M7 و iPhone 17

1. **قبل از جفت‌سازی دوباره** صبر کن تا صف ارسال خالی شود و از پیش‌نویس‌های مهم آیفون کپی بگیر. جفت‌سازی، داده‌های محلی برنامه را از نو می‌سازد. برای برگشت به نسخهٔ قبلی هم ممکن است به اسکن دوباره نیاز داشته باشی.
2. فایل `Tether-POCO.apk` را نصب کن. شناسهٔ برنامه `app.tether.android.poco` است و با نسخهٔ رسمی فرق دارد. نسخهٔ قبلی را متوقف کن تا هم‌زمان برای بلوتوث و تماس فعال نباشند. فقط Tether POCO را برنامهٔ پیش‌فرض تماس قرار بده.
3. مجوزهای تماس، مخاطبان، بلوتوث، پیامک و اعلان‌ها را برای برنامهٔ جدید بررسی کن. در HyperOS گزینه‌های Background autostart و No restrictions را برای همان برنامه فعال کن. در صورت نیاز Wireless debugging را تنظیم کن تا Audio helper در وضعیت Running قرار گیرد.
4. فایل `Tether-Island.ipa` را در MyUD با حفظ افزونهٔ TetherIsland امضا و نصب کن. دسترسی بلوتوث، اعلان‌ها و Live Activities را بررسی کن. نام برنامه روی آیفون Cellular است.
5. روی پوکو Pair iPhone و روی آیفون در Link گزینهٔ Pair with Android phone را انتخاب کن. QR جدید را اسکن کن و Show on Dynamic Island را بزن.

در نمای فشرده، خط دوم زیر خط اول است. وقتی دریافت اطلاعات عقب بیفتد، آخرین آنتن‌ها می‌مانند. قطع واقعی بلوتوث با آیکون قطع و ردیف‌های خالی مشخص می‌شود. در تب Link وضعیت هر سیم‌کارت، باتری و زمان آخرین دریافت را ببین. اجرای پس‌زمینه و مدت Live Activity به iOS وابسته است. پس از پایان فعالیت، دوباره از Link آن را شروع کن.

در گفت‌وگو، روی نام مخاطب برای گزینه‌ها و روی علامت مثبت برای انتخاب سیم‌کارت بزن. در صفحهٔ تماس، گزینهٔ More برای برگشت به برنامه یا مخاطبان است.

### بازگشت به نسخهٔ قبلی

روی پوکو نسخهٔ شخصی را متوقف و نسخهٔ رسمی را دوباره پیش‌فرض تماس کن. وضعیت Audio helper را بررسی کن. برای نصب نسخهٔ قبلی آیفون از جدول زیر استفاده کن. پیش از هر جفت‌سازی دوباره به هشدار مرحلهٔ اول توجه کن.

### ساخت‌های بررسی‌شده

- [ساخت و امضای APK پوکو](https://github.com/PeexellZ/tether-iphone-build/actions/runs/51968561264)
- [ساخت آیفون و شبیه‌ساز](https://github.com/PeexellZ/tether-iphone-build/actions/runs/51969188042)
- [آخرین اصلاح نمایش و بررسی تماس آزمایشی](https://github.com/PeexellZ/tether-iphone-build/actions/runs/51969984650)

## دانلود و نصب نسخهٔ قبلی iphone.3

| دستگاه | فایل | روش نصب |
| --- | --- | --- |
| iPhone 17 | [Tether-Island.ipa](https://github.com/PeexellZ/tether-iphone-build/releases/download/v1.3.8-iphone.3/Tether-Island.ipa) | با **MyUD** امضا و نصب کن. افزونهٔ Widget را نگه دار. نام برنامه روی آیفون Cellular است. |
| POCO M7 | [Tether-A54-1.3.8.apk](https://github.com/PeexellZ/tether-iphone-build/releases/download/v1.3.8-iphone.1/Tether-A54-1.3.8.apk) | نسخهٔ رسمی گوشی سیم‌کارت‌دار است. A54 نام فایل مشترک مدل‌هاست. کد اندروید را تغییر نداده‌ایم. |

برای دریافت فایل‌ها وارد حساب دارای دسترسی به این مخزن خصوصی شو. سازگاری امضای افزونه در MyUD را روی دستگاه بررسی کن.

1. روی پوکو مجوزهای Tether را بده، آن را برنامهٔ پیش‌فرض تماس انتخاب کن و در HyperOS گزینه‌های Background autostart و No restrictions را برایش فعال کن.
2. برای صدای مکالمه از داخل Tether مراحل Wireless debugging را انجام بده تا Audio helper در وضعیت Running باشد.
3. بلوتوث هر دو را روشن کن. روی پوکو Pair iPhone را بزن و در تب Link آیفون از Pair with Android phone کد QR را اسکن کن.
4. روی آیفون از Link گزینهٔ Show on Dynamic Island را بزن. برای توقف از Stop Live Activity استفاده کن.

[راهنمای فارسی پروژهٔ اصلی](https://github.com/amirwmr/tether/blob/e0a79c1d222fd45b3e3e0d306cc7b4b80487f3e6/docs/fa/README.md)

## تغییرات تا نسخهٔ iphone.3

هدف طراحی نزدیک شدن به Messages و Phone خود آیفون است. فارسی و چیدمان راست‌به‌چپ را در کنار انگلیسی حفظ می‌کنیم.

| نسخه | تغییر |
| --- | --- |
| [iphone.1](https://github.com/PeexellZ/tether-iphone-build/releases/tag/v1.3.8-iphone.1) | ظاهر روشن و تیره مطابق سیستم، بازطراحی ردیف گفت‌وگو، نتایج جست‌وجو و کادر نوشتن، تصویر مخاطب و نوع تماس در Recents و اصلاح شماره‌گیر |
| [iphone.2](https://github.com/PeexellZ/tether-iphone-build/releases/tag/v1.3.8-iphone.2) | افزودن Live Activity با ActivityKit و WidgetKit برای Dynamic Island و صفحهٔ قفل، همراه با کنترل شروع و توقف در Link |
| [iphone.3](https://github.com/PeexellZ/tether-iphone-build/releases/tag/v1.3.8-iphone.3) | نماد سفید اتصال در چپ و آنتن سفید هر دو سیم‌کارت در راست با SF Symbols، صفحهٔ تماس با کنترل‌های شیشه‌ای در iOS 26، قطع تماس وسط ردیف پایین و مهلت تکمیل اتصال بلوتوث در پس‌زمینه |

در حالت جمع‌شده، باتری نمایش داده نمی‌شود. با لمس طولانی، شبکهٔ هر خط و شارژ پوکو را می‌بینی. آنتن‌ها به ترتیب شمارهٔ اسلات و براساس اطلاعات دریافتی از پوکو هستند. پس از ۱۵ دقیقه بدون به‌روزرسانی، نشان ساعت جای دادهٔ قدیمی را می‌گیرد. iOS هر Live Activity را حداکثر ۸ ساعت فعال نگه می‌دارد. برای شروع دوباره از Link استفاده کن.

اتصال بلوتوث از قابلیت بازیابی CoreBluetooth پروژهٔ اصلی استفاده می‌کند. مهلت جدید فقط برای تکمیل اتصال در حال انجام است. iOS اجرای دائمی را تضمین نمی‌کند. اگر برنامه را با سوایپ ببندی باید دوباره بازش کنی. نمایش تماس سیستمی با CallKit است و صفحهٔ تماس داخل برنامه با SwiftUI طراحی شده است.

## ادامهٔ توسعه با Codex روی ویندوز

پایهٔ iphone.3 روی main و نسخهٔ شخصی ۴ روی dev/iphone-4 است. برای شروع در PowerShell این دو دستور را اجرا کن و پوشهٔ مخزن را در Codex باز کن.

```powershell
git clone https://github.com/PeexellZ/tether-iphone-build.git
Set-Location tether-iphone-build
git switch dev/iphone-4
```

اگر مخزن را از قبل داری، ابتدا `git status` را بررسی کن و روی شاخهٔ dev/iphone-4 با `git pull --ff-only` آن را به‌روز کن. نیازی به دریافت مخزن دیگری یا اعمال پچ نیست.

پایهٔ پروژه [نسخهٔ ۱.۳.۸ تتر](https://github.com/amirwmr/tether/tree/e0a79c1d222fd45b3e3e0d306cc7b4b80487f3e6) است. [راهنمای اصلی](README.upstream.md)، [راهنمای ساخت](docs/BUILD.md) و [تست‌ها](docs/TESTING.md) را هم ببین. گردش‌های کاری پروژهٔ بالادستی در [پوشهٔ مرجع](docs/upstream-workflows) نگهداری می‌شوند.

### کجا را ویرایش کنیم؟

| مسیر در سورس اصلی | کاربرد |
| --- | --- |
| `ios/Island/Island.swift` | چیدمان فشرده، بازشده، مینیمال و صفحهٔ قفل |
| `ios/Shared/PhoneStatus.swift` | مدل مشترک دادهٔ برنامه و افزونه |
| `ios/Tether/App/LinkActivity.swift` | شروع، به‌روزرسانی و توقف Live Activity |
| `ios/Tether/Views/LinkViews.swift` | کنترل فعال‌سازی در تب Link |
| `ios/Tether/Views/InCallView.swift` | صفحهٔ تماس داخل برنامه |
| `ios/Tether/Views/MessagesViews.swift`، `PhoneViews.swift` و `RootView.swift` | پیام‌ها، تماس‌های اخیر، شماره‌گیر و ظاهر کلی |
| `ios/Tether/App/TetherApp.swift` و `ios/Tether/Model/AppModel.swift` | چرخهٔ برنامه، اتصال پس‌زمینه و انتقال وضعیت پوکو |
| `ios/project.yml` و `ios/Tether/Resources/Info.plist` | تعریف و جاسازی افزونه و فعال‌سازی Live Activities |

### ساخت APK پوکو

گردش کار [Build Tether POCO](https://github.com/PeexellZ/tether-iphone-build/actions/workflows/android-host.yml) را روی شاخهٔ شخصی اجرا کن. امضا با کلید ثابت از اسرار مخزن `POCO_P12` و `POCO_PASS` انجام می‌شود. کلید و رمز را وارد سورس یا گزارش نکن. امضا و شناسه قبل از ساخت پیش‌نویس بررسی می‌شوند.

### ساخت IPA بدون مک شخصی

1. کد را مستقیماً در همین مخزن ویرایش کن. تغییرات لازم را در شاخهٔ کاری commit و push کن. فایل‌های امضا، اطلاعات حساب و تنظیمات شخصی را وارد Git نکن.
2. در [Actions مربوط به آیفون](https://github.com/PeexellZ/tether-iphone-build/actions/workflows/tether-iphone.yml) روی Run workflow بزن و شاخهٔ موردنظر را انتخاب کن. ساخت با push خودکار شروع نمی‌شود.
3. مک ابری سورس همان شاخه را می‌گیرد و با XcodeGen و Xcode خروجی بدون امضا می‌سازد. فایل در [Releases](https://github.com/PeexellZ/tether-iphone-build/releases) به شکل پیش‌نویس ذخیره می‌شود. این روش به سهمیهٔ ذخیرهٔ Actions Artifacts وابسته نیست.
4. وجود افزونهٔ `Payload/*.app/PlugIns/TetherIsland.appex` و کلید `NSSupportsLiveActivities` را بررسی کن. پس از آزمایش، نسخه را با تگ جدید منتشر کن. برای تغییرات صرفاً iOS به اجرای workflow قدیمی اندروید نیازی نیست.

### بررسی فایل IPA روی ویندوز

در شاخهٔ توسعه، GitHub Actions پیش از ذخیرهٔ پیش‌نویس، ساختار فایل IPA را بررسی می‌کند. اگر MyUD فایل امضاشده را برای دانلود در اختیارت گذاشت، آن را با نام `Tether-signed.ipa` در Downloads ذخیره کن و از پوشهٔ مخزن با Python 3 اجرا کن.

```powershell
py -3 tools/check_island_ipa.py "$HOME\Downloads\Tether-signed.ipa"
```

پیام `Live Activity packaging OK` یعنی افزونه، فایل‌های اجرایی و تنظیمات لازم در بسته پیدا شده‌اند و شناسهٔ افزونه با برنامه سازگار است. اگر خطای `Missing, empty or duplicate file` برای افزونه دیدی، هنگام امضای مجدد گزینهٔ نگه‌داشتن Widget را بررسی کن. اعتبار امضا و اجرای Live Activity را روی آیفون آزمایش کن.

تغییرات هر مرحله و نتیجهٔ تست‌ها را در [گزارش تغییرات](CHANGELOG.md) ثبت می‌کنیم.

## اولویت‌های تست بعدی

- [ ] روی آیفون ۱۷ بعد از امضای MyUD بررسی کن افزونه حذف نشده و Live Activity شروع می‌شود.
- [ ] در فارسی و انگلیسی با دو سیم‌کارت، جای نمادها و تغییر قدرت آنتن هر خط را جداگانه بررسی کن.
- [ ] در Link بخش Test your first call را اجرا کن. هنگام قفل بودن آیفون تماس بگیر و پوکو را دور از صدا نگه دار تا میکروفون آیفون را هم آزمایش کنی.
- [ ] خروج از برد بلوتوث، برگشت، قفل شدن حین اتصال و دریافت پیامک در پس‌زمینه را آزمایش کن.
- [ ] هنگام تماس، بلندگو، قطع میکروفون، نگه داشتن تماس، شماره‌گیر و قطع تماس را امتحان کن.

## پیام شروع برای Codex سیستم خانه

> README را بخوان و وضعیت گیت را بررسی کن. همین مخزن سورس کامل نسخهٔ شخصی ماست. توسعه را از همین کد ادامه بده. گوشی‌ها POCO M7 و iPhone 17 هستند. برای ساخت آیفون از GitHub Actions و برای نصب از MyUD استفاده می‌کنم.
