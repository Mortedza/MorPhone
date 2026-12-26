# Tether برای POCO M7 و iPhone 17

این مخزن نسخهٔ شخصی ما از [Tether](https://github.com/amirwmr/tether) را برای آیفون می‌سازد. سیم‌کارت‌ها در POCO M7 می‌مانند. آیفون از طریق بلوتوث رمزگذاری‌شده به پوکو وصل می‌شود تا با همان شماره‌ها تماس بگیریم، پیامک بفرستیم و مخاطبان و سابقهٔ تماس را ببینیم. برای این ارتباط به سرور واسط نیاز نداریم.

**آخرین نسخهٔ بررسی‌شده در این راهنما** [v1.3.8-iphone.3](https://github.com/PeexellZ/tether-iphone-build/releases/tag/v1.3.8-iphone.3) است. [ساخت موفق در GitHub Actions](https://github.com/PeexellZ/tether-iphone-build/actions/runs/51952393833) و وجود افزونه در IPA بررسی شده است. آزمایش کامل تماس دوطرفه، ظاهر آیلند و اتصال طولانی‌مدت روی این دو دستگاه هنوز باقی مانده است.

## دانلود و نصب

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

## چه چیزی تغییر داده‌ایم؟

هدف طراحی نزدیک شدن به Messages و Phone خود آیفون است. فارسی و چیدمان راست‌به‌چپ را در کنار انگلیسی حفظ می‌کنیم.

| نسخه | تغییر |
| --- | --- |
| [iphone.1](https://github.com/PeexellZ/tether-iphone-build/releases/tag/v1.3.8-iphone.1) | ظاهر روشن و تیره مطابق سیستم، بازطراحی ردیف گفت‌وگو، نتایج جست‌وجو و کادر نوشتن، تصویر مخاطب و نوع تماس در Recents و اصلاح شماره‌گیر |
| [iphone.2](https://github.com/PeexellZ/tether-iphone-build/releases/tag/v1.3.8-iphone.2) | افزودن Live Activity با ActivityKit و WidgetKit برای Dynamic Island و صفحهٔ قفل، همراه با کنترل شروع و توقف در Link |
| [iphone.3](https://github.com/PeexellZ/tether-iphone-build/releases/tag/v1.3.8-iphone.3) | نماد سفید اتصال در چپ و آنتن سفید هر دو سیم‌کارت در راست با SF Symbols، صفحهٔ تماس با کنترل‌های شیشه‌ای در iOS 26، قطع تماس وسط ردیف پایین و مهلت تکمیل اتصال بلوتوث در پس‌زمینه |

در حالت جمع‌شده، باتری نمایش داده نمی‌شود. با لمس طولانی، شبکهٔ هر خط و شارژ پوکو را می‌بینی. آنتن‌ها به ترتیب شمارهٔ اسلات و براساس اطلاعات دریافتی از پوکو هستند. پس از ۱۵ دقیقه بدون به‌روزرسانی، نشان ساعت جای دادهٔ قدیمی را می‌گیرد. iOS هر Live Activity را حداکثر ۸ ساعت فعال نگه می‌دارد. برای شروع دوباره از Link استفاده کن.

اتصال بلوتوث از قابلیت بازیابی CoreBluetooth پروژهٔ اصلی استفاده می‌کند. مهلت جدید فقط برای تکمیل اتصال در حال انجام است. iOS اجرای دائمی را تضمین نمی‌کند. اگر برنامه را با سوایپ ببندی باید دوباره بازش کنی. نمایش تماس سیستمی با CallKit است و صفحهٔ تماس داخل برنامه با SwiftUI طراحی شده است.

## ادامهٔ توسعه با Codex روی ویندوز

سورس کامل همین نسخه روی شاخهٔ اصلی قرار دارد. برای شروع در PowerShell این دو دستور را اجرا کن و پوشهٔ مخزن را در Codex باز کن.

```powershell
git clone https://github.com/PeexellZ/tether-iphone-build.git
Set-Location tether-iphone-build
```

اگر مخزن را از قبل داری، ابتدا `git status` را بررسی کن و روی شاخهٔ main با `git pull --ff-only` آن را به‌روز کن. نیازی به دریافت مخزن دیگری یا اعمال پچ نیست.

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
