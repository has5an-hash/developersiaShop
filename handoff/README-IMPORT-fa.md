# راهنمای انتقال کامل DevelopersiaShop One به GitHub

## وضعیت فعلی انتقال

مخزن:
https://github.com/has5an-hash/developersiaShop

شاخهٔ کاری: `work/cloud-core-one`

### فایل‌هایی که واقعاً روی GitHub ثبت شده‌اند
- `README.md`
- `handoff/ARENA-PROMPT-fa.md`
- `handoff/README-IMPORT-fa.md`
- `database/developersiashop-one.sql` — دیتابیس پاک‌سازی‌شدهٔ One، بازیابی‌شده از بستهٔ 0.19.10

فایل SQL با طول متنی 312,957 کاراکتر در مخزن ثبت شده است.

### فایل‌هایی که هنوز منتقل نشده‌اند
- کل روت WordPress (پوشهٔ `wordpress/` شامل Core، افزونه‌ها، قالب و رسانه‌ها)
- `theme/DevelopersiaShop-Theme-0.19.10.zip`
- `source/DevelopersiaShop-0.19.10.bundle`
- پوشه‌های کامل `status/` و `tools/` و تمام evidenceها
- آرشیو کامل `DevelopersiaShop-One-0.19.10-Full-Transfer.zip`

**این مخزن هنوز بستهٔ کامل و مستقلِ قابل اجرا نیست.** اتصال GitHub فعلی امکان ایجاد فایل‌های متنی و Git blob را می‌دهد، اما endpoint بارگذاری باینری/آرشیو یا push دسته‌جمعی پوشهٔ محلی در اختیار این نشست نیست. بنابراین تا انتقال موارد بالا، ادعای تکمیل بارگذاری صحیح نیست.

## بستهٔ محلی کامل

فایل آمادهٔ انتقال:
`DevelopersiaShop-One-0.19.10-Full-Transfer.zip`

ساختار مورد انتظار پس از استخراج:
- `wordpress/` — روت کامل WordPress
- `database/developersiashop-one.sql` — SQL کامل
- `theme/DevelopersiaShop-Theme-0.19.10.zip` — بستهٔ نصب قالب
- `source/DevelopersiaShop-0.19.10.bundle` — Git bundle
- `status/` — وضعیت، TASKS، فهرست ابزارک‌ها و evidence
- `tools/` — restore و تست‌ها
- `BUILD.json`, `SHA256SUMS.txt`

## وضعیت Pull Request و ابزار انتقال

Pull Request شمارهٔ 1 با موفقیت در شاخهٔ `main` ادغام شده است. این ادغام فقط مستندات و دیتابیس را وارد کرد؛ به‌معنای انتقال روت کامل WordPress نیست.

اسکریپت آمادهٔ انتقال کامل در مخزن:
`tools/import-full-root-windows.ps1`

اسکریپت آرشیو را با SHA-256 مورد انتظار تطبیق می‌دهد، 14,123 ورودی checksum را بررسی می‌کند، فایل‌های محرمانهٔ رایج و فایل‌های بزرگ‌تر از 100MB را رد می‌کند، سپس محتویات را در شاخهٔ جداگانه commit و push می‌کند. Git for Windows و دسترسی Push در حساب محلی لازم است.

## تکمیل انتقال از Windows با Git

1. ZIP را در پوشه‌ای موقت استخراج کن.
2. مخزن را clone کن و شاخهٔ کاری را checkout کن:

```powershell
git clone https://github.com/has5an-hash/developersiaShop.git
cd developersiaShop
git checkout work/cloud-core-one
```

3. محتویات داخل پوشهٔ استخراج‌شدهٔ `DevelopersiaShop-One-0.19.10-Full-Transfer` را به ریشهٔ مخزن کپی کن. فایل‌های متنی موجود را در صورت پرسش با نسخهٔ داخل بسته جایگزین کن؛ فایل SQL باید با همان نسخهٔ بسته هم‌خوان باشد.
4. قبل از stage بررسی کن هیچ `wp-config.php`، `.env`، کلید API، رمز واقعی، دادهٔ مشتری یا دیتابیس واقعی وارد نشود. SQL موجود فقط دیتابیس آزمایشی است.
5. ساختار و فایل‌های بزرگ را بررسی کن:

```powershell
Get-ChildItem -Force
Get-ChildItem -Recurse -File | Measure-Object
Get-ChildItem -Recurse -File | Sort-Object Length -Descending | Select-Object -First 20 FullName,Length
```

6. اگر هیچ فایل منفردی از 100MB بیشتر نبود، فایل‌ها را با Git ثبت کن:

```powershell
git add wordpress database theme source status tools BUILD.json BUILD-incremental-0.19.10.json README-fa.md SHA256SUMS.txt
git status --short
git commit -m "chore: import full DevelopersiaShop One 0.19.10 transfer"
git push origin work/cloud-core-one
```

7. اگر فایل منفردی از 100MB بیشتر بود، آن فایل را با Git LFS یا Release Asset مدیریت کن؛ محدودیت GitHub را با شکستن دلخواه فایل دور نزن.
8. پس از push، این مسیرها را در GitHub بررسی کن:
- `wordpress/wp-settings.php`
- `wordpress/wp-content/themes/developersiashop/style.css`
- `database/developersiashop-one.sql`
- `theme/DevelopersiaShop-Theme-0.19.10.zip`
- `source/DevelopersiaShop-0.19.10.bundle`
- `status/TASKS.csv`
- `status/STATUS.json`
- `tools/restore-one.sh`

## نکات امنیتی و بازیابی

- SQL را فقط در دیتابیس تازه و خالی import کن.
- قبل از اجرای restore، از دیتابیس مقصد backup بگیر.
- `wp-config.php` را روی محیط مقصد از نمونه بساز و salts و رمزهای جدید تعیین کن.
- URL قدیمی را با WP-CLI و search-replace امن تغییر بده؛ GUIDها را تغییر نده.
- هیچ credential واقعی را در Git commit نکن.
- پس از تکمیل انتقال، تعداد فایل‌ها و SHA-256ها را با `SHA256SUMS.txt` تطبیق بده.
- تا وقتی مسیرهای مورد انتظار روی GitHub قابل مشاهده و قابل بازیابی نشده‌اند، مخزن را کامل اعلام نکن.
