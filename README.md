# DevelopersiaShop One — handoff repository

This repository is the handoff point for the DevelopersiaShop Core + One development stream.

## Authoritative starting checkpoint

- Theme/source checkpoint: **0.19.10**
- Git branch: `work/cloud-core-one`
- Git bundle head: `9b589145b2fc0b9c97949d483ad2262bfa413282`
- WordPress root and cleaned SQL base: **0.19.9** (unchanged in 0.19.10)
- Core + One accepted progress: **59.1% (13/22 tasks)**
- Whole project accepted progress: **36.1% (13/36 tasks)**
- Next active task: **T019**

## Important import status

This first commit initializes the repository and handoff metadata. The complete WordPress root, SQL dump, media, and 0.19.10 source/theme payload must still be imported from the full transfer archive before this repository can be treated as a complete runnable source repository.

Expected full-repository layout after import:

- `wordpress/` — complete WordPress root, plugins, theme and media
- `database/developersiashop-one.sql` — complete cleaned demo database
- `theme/DevelopersiaShop-Theme-0.19.10.zip` — installable theme
- `source/DevelopersiaShop-0.19.10.bundle` — Git history for `work/cloud-core-one`
- `status/` — current task state, progress and test evidence
- `tools/` — restore and local server scripts

See [handoff/README-IMPORT-fa.md](handoff/README-IMPORT-fa.md) and [handoff/ARENA-PROMPT-fa.md](handoff/ARENA-PROMPT-fa.md).

## Local runtime baseline

The verified Work baseline used WordPress 7.1.5, WooCommerce 11.2.1, Elementor Free 4.4.2, PHP 8.4.27, MariaDB 11.8.9, Nginx 1.26.3, WP-CLI and Chromium.

The full transfer archive includes `tools/restore-one.sh` and sample Nginx/PHP-FPM configuration. Restore only into a fresh local database and a fresh WordPress directory.

## Security

This is a public repository. Never commit `wp-config.php`, passwords, WordPress salts, API credentials, SMS provider keys, payment credentials, real customer data, or production database dumps. Use only the cleaned demo SQL and rotate all local credentials after restore.

## Scope

Complete Core + One first. After One passes its full acceptance gate, continue the 12-storefront roadmap, Demo Studio, Showcase, and final Rightchin release gates. Do not start another demo while One is incomplete.
