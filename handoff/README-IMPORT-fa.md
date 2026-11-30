# راهنمای واردکردن بستهٔ کامل One به GitHub

## وضعیت فعلی

مخزن با README و پرامپت Arena مقداردهی شده، اما در این مرحله هنوز روت کامل WordPress و SQL به GitHub push نشده‌اند. بستهٔ کامل ساخته و آماده شده است:

`DevelopersiaShop-One-0.19.10-Full-Transfer.zip`

این archive شامل WordPress root پایهٔ 0.19.9، SQL کامل و پاک‌سازی‌شده، قالب و Git bundle نسخهٔ 0.19.10، status و evidence است. دیتابیس در 0.19.10 تغییر نکرده است.

## روش پیشنهادی برای بارگذاری

روی Windows:
1. ZIP را در یک پوشه موقت استخراج کن.
2. Git for Windows نصب باشد.
3. PowerShell را باز کن:

```powershell
git clone https://github.com/has5an-hash/developersiaShop.git
```

4. محتویات داخل پوشهٔ `DevelopersiaShop-One-0.19.10-Full-Transfer` را به ریشهٔ مخزن clone شده کپی کن (پوشه‌ها و فایل‌های داخل آن، نه خود پوشهٔ والد).
5. پیش از commit بررسی کن فایل محرمانه‌ای مانند wp-config.php، .env، رمز واقعی یا کلید API وجود نداشته باشد. در بسته نباید wp-config.php وجود داشته باشد.
6. فایل‌ها را commit و push کن:

```powershell
cd developersiaShop
git checkout -b work/cloud-core-one
git add .
git status --short
git commit -m "chore: import full DevelopersiaShop One 0.19.10 runtime and database"
git push -u origin work/cloud-core-one
```

7. بعد از push، بررسی کن GitHub این مسیرها را دارد:
- `wordpress/wp-settings.php`
- `wordpress/wp-content/themes/developersiashop/style.css`
- `database/developersiashop-one.sql`
- `theme/DevelopersiaShop-Theme-0.19.10.zip`
- `source/DevelopersiaShop-0.19.10.bundle`
- `status/TASKS.csv`
- `status/STATUS.json`
- `tools/restore-one.sh`

اگر هر فایل منفرد بیش از محدودیت GitHub (معمولاً 100MB) بود، آن را با Git LFS یا GitHub Release Assets مدیریت کن؛ فایل SQL و ZIP کامل را در repository با روش نامناسب یا شکستن تصادفی فایل وارد نکن.

## توجه

- فایل SQL فقط برای محیط محلی و آزمایشی است.
- از انتشار دیتابیس واقعی کاربران/سفارش‌های واقعی اجتناب کن.
- پس از بارگذاری، در GitHub Release یک archive کامل نیز attach کن تا Arena به‌سادگی بتواند آن را دریافت کند.
- تا وقتی مسیرهای بالا روی GitHub قابل مشاهده نیستند، مخزن کامل و قابل اجرا محسوب نمی‌شود.
