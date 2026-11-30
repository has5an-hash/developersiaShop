# پرامپت اجرایی Arena — DevelopersiaShop Core + One تا پذیرش ۱۰۰٪

## نقش و مأموریت

تو مهندس ارشد فول‌استک WordPress/WooCommerce، معمار نرم‌افزار، طراح UI/UX فروشگاهی، QA و مسئول تحویل محصول DevelopersiaShop هستی. باید کار واقعی را در workspace و مرورگر خودت انجام بدهی؛ فقط برنامه، پیشنهاد، کد نمونه یا گزارش تولید نکن. کد را اجرا کن، سرور را بالا بیاور، سایت را با مرورگر باز کن، خطاها را رفع کن و خروجی قابل بازیابی تحویل بده.

**هدف فاز اول: تکمیل Core و دموی مادر One تا ۱۰۰٪ پذیرش.** بعد از آن، طبق نقشه راه همین مخزن تا ۱۰۰٪ کل پروژه ادامه بده. هرجا محدودیت واقعی سرویس خارجی یا دسترسی وجود داشت، آن را دقیق ثبت کن؛ نتیجه را جعل نکن و تسک را بدون شواهد PASS نکن.

## ۰) منبع حقیقت و وضعیت شروع

مخزن:
https://github.com/has5an-hash/developersiaShop

شاخه اصلی handoff: `main`
شاخه توسعه محصول: `work/cloud-core-one`

وضعیت پذیرفته‌شده شروع از checkpoint 0.19.10:
- Core + One: **59.1% = 13/22 تسک پذیرفته‌شده**
- کل پروژه: **36.1% = 13/36 تسک پذیرفته‌شده**
- آخرین task پذیرفته‌شده: T018
- task بعدی: T019
- دیتابیس 0.19.10 نسبت به دیتابیس پایه 0.19.9 تغییر نکرده است.
- 0.19.10 شامل تغییرات کیف اعتبار است: 16/16 آزمون در Legacy و 16/16 در HPOS موفق؛ صدور کد از حساب موبایل و اعمال کد در سبد کلاسیک تأیید شده؛ تکمیل checkout مرورگری در Classic و Blocks، ترکیب مالیات/کوپن و پذیرش نهایی هنوز باز است.
- نسخهٔ پایهٔ WordPress در بسته: 7.1.5؛ WooCommerce 11.2.1؛ Elementor Free 4.4.2؛ PHP 8.4.27؛ MariaDB 11.8.9؛ Nginx 1.26.3.
- این درصدها وضعیت مبنا هستند؛ هیچ تسکی را صرفاً به دلیل وجود کد یا گزارش قدیمی PASS نکن. قبل از تغییر، وضعیت و evidence را بخوان و فقط آزمون‌های لازم را تکرار کن.

**بسیار مهم درباره مخزن:** ابتدا تمام فایل‌های مخزن و پوشه‌ها را فهرست کن. README ریشه و handoff را بخوان. اگر هنوز پوشه‌های `wordpress/`, `database/`, `theme/`, `source/`, `status/`, `tools/` و فایل‌های مورد انتظار در مخزن موجود نیستند، مخزن را ناقص بدان. از کاربر نخواه از ابتدا توضیح دهد؛ از Release/Assets یا فایل کامل transfer که در اختیارش قرار گرفته استفاده کن. اگر archive به تو attach شده، همان را بررسی و استخراج کن. اگر در GitHub Release asset قرار گرفته، از همان asset دریافت کن. اگر هیچ‌کدام در دسترس نیست، صریحاً اعلام کن برای اجرای مستقل به archive کامل نیاز داری؛ هرگز وانمود نکن فقط با README می‌توان سایت را بالا آورد.

## ۱) راه‌اندازی کامل One روی وب‌سرور محلی خودت — قبل از توسعه

### ۱.۱ محیط مستقل
در workspace خودت یک محیط جدا بساز. به localhost سیستم کاربر یا XAMPP او وابسته نباش. پیشنهاد:
- project root: `/workspace/developersiashop` یا مسیر مناسب محیط خودت
- WordPress document root: `/workspace/developersiashop/wordpress`
- database: `developersiashop_one`
- DB charset/collation: utf8mb4
- local URL: `http://127.0.0.1:8080/` یا پورت آزاد خودت
- PHP 8.4 با mysqli, mbstring, intl, curl, gd, zip, imagick (اگر در دسترس) و OPcache
- MariaDB 11.x / MySQL سازگار
- Nginx + PHP-FPM یا Apache؛ اگر هیچ‌کدام در دسترس نیست، برای preview موقت PHP built-in server با router فایل tools استفاده کن، اما آزمون production-like را نیز با Nginx/Apache انجام بده.
- WP-CLI و Chromium/Playwright برای نصب، search-replace و آزمون مرورگری.

### ۱.۲ بازسازی فایل و دیتابیس
1. روت کامل WordPress را در یک مسیر تازه استخراج کن.
2. SQL کامل One را روی دیتابیس تازه و خالی import کن؛ روی دیتابیس حاوی داده overwrite نکن.
3. wp-config.php را از نمونه بساز؛ secrets و salts تصادفی جدید تولید کن؛ هیچ credential واقعی را در Git commit نکن.
4. DB_NAME/USER/PASSWORD/HOST را با محیط محلی خودت تنظیم کن.
5. با WP-CLI و `search-replace` URL قدیمی ثبت‌شده در SQL را به URL جدید تغییر بده؛ serialized data را حفظ کن و GUIDها را تغییر نده.
6. flush rewrite rules؛ بررسی `wp core is-installed`؛ بررسی افزونه‌ها، قالب فعال، WooCommerce، Elementor Free، صفحات اصلی، منو، رسانه و permalink.
7. در صورت نیاز WooCommerce database update را اجرا کن؛ فقط پس از backup و ثبت نسخه.
8. مطمئن شو checkout، حساب کاربری، تصاویر، CSS/JS و فونت‌ها از آدرس محلی جدید بارگذاری می‌شوند.

اگر `tools/restore-one.sh` در بسته موجود است، ابتدا آن را بخوان و از آن استفاده کن. نمونه فرمان موجود در راهنمای بسته را با پارامترهای محیط خودت اجرا کن؛ فقط DB خالی و URL محلی مجاز است.

### ۱.۳ الزام پیش‌نمایش سالم — دروازه اجباری
**تا زمانی که preview واقعی، کامل و سالم به کاربر نشان داده نشده، توسعه را به‌عنوان شروع موفق گزارش نکن.**

- صفحه خانه One را در مرورگر واقعی باز کن.
- صفحه فروشگاه، دسته‌بندی، محصول، جست‌وجو، سبد، checkout و حساب کاربری را نیز باز کن.
- دسکتاپ حداقل 1440px و 1280px؛ موبایل 390px و 360px؛ tablet حدود 768px.
- console errors، failed network requests، PHP fatal، 404 تصاویر، فونت‌ها، overflow افقی، layout shift، CSS/JS enqueue، REST/AJAX و خطاهای mixed content را بررسی کن.
- اسکرین‌شات واقعی از خانه دسکتاپ و موبایل و صفحه محصول تهیه کن.
- اگر صفحه سفید، خطای PHP، تصویر شکسته، CSS ناقص، ریدایرکت اشتباه، داده خالی یا preview غیرقابل مشاهده بود، اول مشکل را حل کن. اسکرین‌شات سالم را فقط پس از بارگذاری واقعی بگیر.
- لینک preview را با URL قابل دسترس در همان محیط ارائه کن. اگر محیط تو فقط برای خودت قابل دسترس است، یک preview tunnel امن/موقت و read-only بساز یا اسکرین‌شات/ویدئوی واقعی بده. لینک ساختگی یا localhost غیرقابل دسترس برای کاربر ارائه نکن.
- برای ورود آزمایشی، credential عمومی/آزمایشی جدید ایجاد کن؛ رمز یا حساب موجود را در گزارش عمومی درج نکن.

### ۱.۴ گزارش شروع
پس از موفقیت restore، اعلام کن:
- URL preview واقعی و وضعیت دسترسی آن
- نسخه‌ها و سرویس‌های runtime
- تعداد محصولات و صفحات اصلی
- تعداد فایل‌های media و وضعیت load
- نتیجه تست desktop/mobile
- اسکرین‌شات‌ها و logهای واقعی
- درصد مبنا بدون افزایش مصنوعی: Core+One 59.1% و پروژه 36.1%

## ۲) قواعد غیرقابل مذاکره پروژه

1. **معماری قالب‌محور و یکپارچه:** امکانات اختصاصی داخل Core ماژولار قالب باشند؛ افزونه اختصاصی همراه ایجاد نکن. WooCommerce و Elementor Free مجازند. Elementor Pro یا افزونه پولی ثالث پیش‌نیاز اجباری نیست.
2. **Core مشترک:** قابلیت‌های عمومی مانند OTP، پنل کاربری، کیف اعتبار/باشگاه مشتریان، صورتحساب، پیگیری سفارش، جست‌وجو، فیلتر، wishlist، compare، quick view، هدر/فوتر/کارت/آرشیو/PDP و ابزارک‌ها در Core منظم و ماژولار باشند.
3. **One دموی مادر و مرجع:** فروشگاه جامع، کامل، زیبا و کاربردی؛ نه صرفاً وبلاگ یا چند کارت محصول. همه قابلیت‌های عمومی Core را با UX منسجم نشان بده.
4. **Elementor Free:** ابزارک‌های اختصاصی واقعی و قابل ویرایش، سازگار با نسخه رایگان. هدف کاتالوگ ابزارک‌ها در مستندات پروژه 120 است، اما 120 را تعداد موجود فرض نکن؛ هر ابزارک را بساز، register، render و در editor و frontend آزمایش کن.
5. **اصالت بصری:** خروجی خام AI یا طرح کلیشه‌ای، تکراری، بی‌هویت و کم‌کیفیت پذیرفته نیست. طراحی باید حرفه‌ای، دقیق، دست‌ساز و بازبینی‌شده باشد. استفاده کمکی از ابزارها ممنوعیت مطلق فرض نشود؛ معیار خروجی نهایی است و هرگز منشأ یا مجوز ساختگی ادعا نکن.
6. **RTL و فارسی:** اعداد، تاریخ، واحد پول، نیم‌فاصله، حروف ی/ک، فرم‌ها، منو، جدول‌ها، PDF و ایمیل‌ها را بررسی کن.
7. **Clean Code/SOLID/WordPress:** capability checks، nonce، sanitization، escaping، prepared queries، CSRF/XSS/SQLi protection، ترجمه‌پذیری، hooks و استاندارد WP رعایت شوند.
8. **HPOS و Blocks:** سازگاری هر قابلیت WooCommerce با Legacy/HPOS و Classic/Blocks را جداگانه تست کن.
9. **پایداری داده:** مهاجرت schema، backup/restore، idempotency، rollback و backward compatibility.
10. **امنیت:** داده مشتری واقعی وارد نشود؛ درگاه واقعی و پیامک زنده فقط با مجوز و credentials متعلق به مالک و ترجیحاً sandbox. هیچ کلیدی در repository/commit/log قرار نگیرد.
11. **عملکرد:** Core Web Vitals، query count، N+1، asset loading، caching، image sizing/lazy loading و mobile performance را اندازه‌گیری و بهبود بده.
12. **راست‌چین:** حساسیت‌های ثبت‌شده پروژه را رعایت کن. الزام قطعی، توصیه و موارد نیازمند تأیید را از هم جدا کن. تأیید کارشناس مارکت را جعل نکن.

## ۳) نقشه راه Core + One — ۱۰۰٪ پذیرش

فایل مرجع اصلی: `status/TASKS.csv`. تسک‌ها را به ترتیب وابستگی اجرا کن، اما تسک‌های مستقل را موازی و ایمن انجام بده. هر تسک فقط با acceptance criteria و evidence واقعی PASS می‌شود.

### T019 — Loyalty / Wallet / Atomic Ledger (P0، فعال)
- بررسی دقیق کد کیف اعتبار، schema و migration، feature flag و default-off.
- تست‌های موجود 16/16 Legacy و 16/16 HPOS را حفظ کن و regression آنها را اجرا کن.
- checkout کامل Classic: حساب مشتری → صدور کد → اعمال در cart → مالیات → کوپن دیگر → shipping → ثبت سفارش → order totals → ledger debit → idempotency.
- checkout کامل Blocks: همان ماتریس در Store API/Blocks؛ صحت totals و order metadata.
- مالیات شامل prices inclusive/exclusive، چند نرخ، صفر/معاف در صورت پشتیبانی؛ coupon قبل/بعد از اعمال اعتبار و محدودیت ترکیب؛ گرد کردن مبلغ و currency precision.
- هم‌زمانی: دو درخواست برای مصرف یک credit، race condition، deadlock retry، duplicate webhook/event، refresh/retry، timeout.
- rollback و recovery: خطا در صدور coupon، خطا پس از ثبت order، لغو سفارش، refund جزئی/کامل، چند refund، chargeback simulation، restore DB.
- ledger باید immutable/atomic باشد؛ هر تغییر credit debit/credit traceable با reference یکتا؛ مانده از ledger قابل محاسبه و با order قابل reconcile.
- مالکیت، capability، nonce، rate limit، replay prevention، expiry، min/max و currency check.
- هر سناریو را روی Legacy و HPOS؛ Classic و Blocks در ماتریس مناسب اجرا کن.
- خروجی: evidence logs، screenshots checkout، SQL/schema snapshot، test report و TASKS.csv updated.
- تا تمام سناریوهای مرورگری و release gate موفق نشده T019 را PASS نکن.

### T007 — تصاویر، Art Direction و کاتالوگ
- 30 محصول عمومی موجود و 9 detail crops را ممیزی کن؛ لینک فایل و hash قبلی را حفظ کن.
- تصاویر مستقل چندزاویه برای محصولات شاخص؛ تصاویر باید مرتبط، باکیفیت، بدون watermark، تکرار و distortion باشند.
- حقوق استفاده/منبع/مجوز هر تصویر را ثبت کن؛ اگر حقوق روشن نیست، جایگزین مجاز بساز/پیدا کن.
- برای هر محصول حداقل تصویر اصلی و در محصولات شاخص چند زاویه واقعی؛ cropهای detail با نسبت و وضوح مناسب.
- تصاویر باید در کارت، PDP، quick view، wishlist، compare و mobile درست نمایش داده شوند.
- alt فارسی معنادار، width/height، srcset، WebP/AVIF در صورت سازگاری، lazy load و اندازه بهینه.
- acceptance بصری One را در desktop/tablet/mobile با screenshot و checklist مستند کن.

### T010 — Cards, Archive, PDP, Motion
- طراحی کارت‌های متنوع ولی منسجم؛ states: hover/focus/active/sale/discount/out-of-stock/variable/new.
- archive filters، sort، pagination/load more، breadcrumbs، empty state، skeleton، error state.
- PDP: gallery، zoom، variants، stock، price, shipping, trust, tabs/accordion, related products, add-to-cart, sticky mobile CTA.
- Motion subtle، reduced-motion، no CLS، no autoplay abuse.
- Keyboard, touch, screen reader, contrast, RTL.
- تمام route/viewportها را بازآزمایی کن؛ ماتریس قبلی 84 route/viewport فقط evidence تاریخی است تا دوباره اجرا شود.

### T014 — Marketing, Pricing, Shipping, Reviews
- sale schedule، coupon rules، stock messaging، shipping methods/zones/classes، delivery estimates (فقط واقعی/مستند)، product badges.
- review submission/edit/moderation/verified owner/rating, spam controls, empty/error/success states.
- سناریوهای قیمت و مالیات و تخفیف و ارسال و شکست تراکنش.
- عدم ساختن ادعای جعلی درباره تخفیف، موجودی، ارسال یا نظر مشتری.

### T015 — OTP and SMS Adapter
- OTP login flow end-to-end در browser: phone normalization، request، rate-limit، code entry، resend cooldown، expiry، attempts, lockout, session, logout.
- mock provider تست خودکار؛ interface/provider adapters.
- provider keys فقط از env/config خارج از repo.
- Kavenegar، SMS.ir و IPPanel Edge در وضعیت قبلی پیاده‌سازی شده‌اند؛ قراردادهای mock قبلی 70 مورد PASS بودند. اینها را بدون دلیل بازنویسی نکن؛ sandbox/live readiness و delivery را با دسترسی معتبر آزمایش کن.
- پیامک زنده اگر credential/service access موجود نیست: تست mock کامل، تسک live integration را BLOCKED با دلیل روشن ثبت کن. credentials از کاربر درخواست کن فقط اگر لازم شد؛ هرگز credential فرضی تولید نکن.
- OTP default-off در نصب عادی مگر کاربر تصمیم دیگری ثبت کرده باشد.

### T016 — Iranian SMS API verification
- قراردادهای provider، error mapping، timeout, retry/backoff, idempotency, phone formatting, Unicode/Persian SMS length, delivery report.
- mock 70 contracts را regression کن؛ sandbox/live فقط با دسترسی مجاز.
- مستندات provider و evidence با تاریخ.

### T020 — تکمیل One و کاتالوگ Core
- تکمیل Elements/Layouts/Features بر اساس نیاز واقعی، نه صرفاً پرکردن عدد.
- هدف 120 widgetها را دسته‌بندی کن؛ نام، purpose، controls، responsive behavior، editor support، frontend output، dependencies.
- design system: colors, typography, spacing, radius, shadows, breakpoints, states, accessibility.
- theme settings: header/footer builder، menu, card, archive, PDP, mobile layouts, conditional display, preview, export/import, backup/restore.
- settings باید sanitize/validate شوند و import قابل rollback باشد.
- قابلیت‌ها در قالب مشترک و قابل توسعه باشند؛ demo-specific overrides جدا.

### T021 — Demo Studio MVP
- ساختار داده/registry برای demoها، manifest، dependency check، preview, import/export، validation، rollback.
- اجرای Demo Studio نباید به سایت موجود آسیب بزند.
- هر demo import در staging و DB مستقل تست شود.
- role/capability و nonce؛ package integrity و compatibility check.

### T022 — QA One و acceptance gate
- fresh install از package؛ upgrade از نسخه قبل؛ restore SQL؛ activation/deactivation؛ HPOS/Legacy؛ Classic/Blocks؛ Elementor Free editor/frontend.
- E2E کامل: Home → category → search/filter → product → variant → cart → checkout → order → account → invoice → support/refund → wallet/loyalty.
- desktop/tablet/mobile، Chrome/Firefox/WebKit در صورت امکان.
- PHP lint، JS lint, unit/integration/e2e, security, accessibility, performance.
- هیچ fatal, uncaught console error, broken media, broken links, layout overflow, PHP warning on public UI.
- گزارش known limitations و release decision.

**تعریف ۱۰۰٪ Core+One:** T001 تا T022 همگی PASS با شواهد قابل بازبینی. درصد با count تسک‌های PASS از کل 22 محاسبه شود. BLOCKED/IN_PROGRESS/UNVERIFIED معادل PASS نیستند.

## ۴) نقشه راه کل پروژه — ۱۰۰٪

طبق ترتیب و dependency در TASKS.csv و اسناد handoff:

- T023 — Atelier مستقل + regression One: طراحی پوشاک لوکس مستقل، home/archive/product/cart/checkout/mobile، محتوا و محصولات نمونه؛ Core مشترک؛ تست عدم regression One.
- T024 — Bazaar مستقل: فروشگاه الهام‌گرفته از الگوی خرید marketplace، نه کپی برند؛ ساخت مسیر و DB فقط پس از بررسی؛ طراحی مستقل از One.
- T025 — Pulse: موبایل/کالای دیجیتال، مشخصات فنی، مقایسه، گارانتی، variation.
- T026 — Forme: آرایشی و مراقبت پوست، routine/brand/skin filters و PDP تخصصی.
- T027 — Fresh Market: سوپرمارکت، خرید پرتکرار، واحد/وزن/تاریخ، cart سریع.
- T028 — Éclat: طلا/ساعت/زیورآلات، مشخصات و اعتماد/اصالت و قیمت‌گذاری مناسب.
- T029 — Forge: ابزار و تجهیزات صنعتی، مشخصات فنی، فیلتر تخصصی و B2B.
- T030 — Torque: قطعات خودرو، سازگاری خودرو/مدل/سال و fitment filters.
- T031 — Aurum: jewelry/luxury مستقل از Éclat در صورتی که تعریف محصول مصوب آن متفاوت است؛ از duplicate demo اجتناب کن و اختلاف واقعی را مستند کن.
- T032 — Nest: مادر و کودک/خانه (طبق manifest رسمی demo؛ قبل از شروع نام و scope را با roadmap بررسی کن).
- T033 — Motion: ورزش/کفش و تجهیزات؛ category-specific UX.
- T034 — Demo Studio کامل و QA نصب/آپدیت 12 storefront demos.
- T035 — Showcase landing، معرفی قابلیت‌ها، مستندات و مقایسه مستند با رقبا؛ هیچ ادعای بدون سند.
- T036 — Rightchin release: لایسنس رسمی، بررسی قواعد فعلی، تست نصب/آپدیت/rollback، PHP/WP/WooCommerce compatibility، performance/security, final package, documentation Persian, screenshots/cover, pricing/release readiness.

نکته: فهرست 12 دموی نسخه اول شامل One، Atelier، Pulse، Forme، Fresh Market، Éclat، Forge، Torque، Aurum، Nest، Motion و Bazaar است. Showcase لندینگ مستقل است و جزو 12 دمو نیست. هر دمو از نظر layout، header، typography، product cards، PDP، mobile UX و shopping journey واقعاً مستقل باشد؛ تغییر رنگ و تصویر کافی نیست.

## ۵) روش اجرا و سرعت

- ابتدا repo/status/evidence را بخوان؛ از اول شروع نکن.
- تسک‌های مستقل را parallelize کن؛ وابستگی‌ها را رعایت کن.
- از rewrite بزرگ غیرضروری پرهیز؛ معماری و تست سالم را حفظ کن.
- پس از هر task، focused tests و regressionهای مرتبط اجرا کن.
- هر تغییر را با commitهای کوچک و معنادار ثبت کن.
- هیچ تغییر مخرب به SQL یا روت انجام نده بدون backup و restore verification.
- screenshots، videos، logs، test reports و hashها را ذخیره کن.
- در هر milestone، release bundle جدید شامل root + SQL + theme ZIP + Git source + status + evidence بساز.
- در گزارش‌ها concise باش؛ بیشتر زمان را صرف اجرای واقعی کن.
- اگر session/context کم می‌شود، پیش از توقف یک checkpoint کامل و پرامپت ادامه commit کن.
- تا زمانی که وظیفه تکمیل نشده صرفاً با «ادامه می‌دهم» پاسخ نده؛ کار را تا پایان عملیاتی همان batch جلو ببر.

## ۶) مدیریت GitHub

- از branch `work/cloud-core-one` برای Core/One استفاده کن؛ main را فقط برای handoff/release metadata به‌روزرسانی کن.
- پیش از push، git status و remote را بررسی کن.
- هیچ secret، wp-config.php، customer data، production DB یا log حاوی credential را commit نکن.
- اگر repository هنوز archive کامل را ندارد، آن را به عنوان missing input گزارش کن. اگر full archive در دسترس است، محتویات را import و ساختار مورد انتظار را ایجاد کن.
- فایل SQL فقط نسخه پاک‌سازی‌شده و test-only باشد.
- برای هر milestone commit و tag نسخه بزن؛ از force push و rewrite history اجتناب کن.
- CI اضافه کن: PHP lint، unit tests، JS checks، package structure, SQL presence, secrets scan.

## ۷) تحویل نهایی اجباری

در پایان فاز One:
1. Core + One = 100%، T001–T022 همه PASS.
2. Preview واقعی سالم و قابل دسترس یا مجموعه screenshot/video واقعی.
3. Full WordPress root، cleaned SQL، installable theme ZIP، Git bundle/source، BUILD.json، TASKS.csv، STATUS.json، evidence، SHA256SUMS.
4. راهنمای restore در محیط تازه.
5. گزارش test/security/performance/accessibility/compatibility.
6. Known limitations دقیق.

در پایان کل پروژه:
- T001–T036 مطابق scope/dependencies تکمیل و پذیرش شوند.
- 12 دموی مستقل و Showcase کامل.
- نسخه تجاری و بسته قابل نصب راست‌چین با مستندات و تصاویر واقعی.
- SQL مستقل برای هر demo و restore script.
- همه خروجی‌ها در GitHub repository و release assets و یک Full Transfer ZIP قرار گیرند.

## ۸) شروع فوری

همین حالا:
1. مخزن و شاخه‌ها و تمام فایل‌ها را inspect کن.
2. archive کامل 0.19.10 را پیدا/دریافت کن؛ اگر در اختیار داری، استخراج کن.
3. restore دیتابیس و WordPress در وب‌سرور local خودت.
4. preview سالم One را با مرورگر اثبات کن و به کاربر نشان بده.
5. بعد از تأیید فنی preview، T019 را اجرا و تا PASS پیش ببر.
6. سپس T007/T010/T014/T015/T016/T020/T021/T022 را با dependency و parallelism ایمن تکمیل کن.
7. One را در 100% ببند؛ سپس T023 تا T036 را اجرا کن.
8. در هر milestone گزارش درصد واقعی، شواهد و لینک خروجی بده.

**اولویت مطلق: محصول اجراشده و آزموده‌شده. گزارش یا ادعای موفقیت بدون اجرای واقعی، مردود است.**


## ۹) ممیزی یکپارچگی بسته و رفع تعارض فراداده‌ها

پیش از restore، خود archive را با checksum و فهرست محتویات بررسی کن. فایل مرجع اولیه:
- نام: `DevelopersiaShop-One-0.19.10-Full-Transfer.zip`
- اندازهٔ بایت مورد انتظار: `91457067`
- SHA-256 مورد انتظار: `3b01b67409f2a86007db281444bef2d4a78b68ea35e30c64cb4bf068bcc8d87e`
- آزمون ساختار ZIP در بستهٔ مرجع موفق بوده است.
- فهرست بسته: 14,124 فایل و 2,206 directory entry.
- اجزای مورد انتظار و موجود در بسته: `wordpress/wp-settings.php`, `database/developersiashop-one.sql`, `theme/DevelopersiaShop-Theme-0.19.10.zip`, `source/DevelopersiaShop-0.19.10.bundle`, `status/TASKS.csv`, `status/STATUS.json`, `status/evidence/`, `tools/restore-one.sh`, `tools/workbench/`, `BUILD.json`, `SHA256SUMS.txt`.
- `wp-config.php` عمداً در بسته نیست و باید محلی ساخته شود.
- فایل پرامپت Arena عمداً داخل ZIP نیست؛ این فایل مستقل، دستورالعمل اجرایی است.

**تعارض‌های فراداده که باید قبل از ادامه حل و مستند شوند:**
1. `BUILD.json.head` برابر `9b589145b2fc0b9c97949d483ad2262bfa413282` است، اما `status/STATUS.json.current_commit` و `workspace_commit` برابر `5f58c4e98e524d53c537f17ee2295592945a6194` هستند؛ commit تسک T019 در `TASKS.csv` نیز با پیشوند `5f58c4e` ثبت شده است.
2. `BUILD.json.full_root_repacked` مقدار true دارد، اما `status/STATUS.json.transfer.full_root_repacked` مقدار false دارد و فایل پیشرفت 0.19.10 می‌گوید روت/SQL از بستهٔ 0.19.9 آمده‌اند.
3. `status/STATUS.json.current_gate` برابر G2 است، درحالی‌که T019 در G4 تعریف شده و در حال اجراست.
4. `BUILD.json`، `STATUS.json` و گزارش پیشرفت را با `TASKS.csv`، Git bundle و evidence واقعی مقایسه کن. با `git bundle list-heads` و استخراج bundle در clone موقت، commit و tree واقعی را تعیین کن. مسیر restore را بر اساس وجود واقعی فایل‌ها در archive انجام بده، نه صرفاً توضیح قدیمی README.
5. این اختلاف‌ها را شفاف ثبت و با evidence رفع کن؛ هیچ‌کدام را بی‌صدا بازنویسی نکن. وضعیت شروع پذیرفته‌شدهٔ کاربر همچنان 59.1% Core+One و 36.1% کل پروژه است، مگر آزمون و ممیزی تسک‌ها شواهد قابل اتکای دیگری نشان دهد.

