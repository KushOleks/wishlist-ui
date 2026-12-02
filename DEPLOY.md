# UI — лабораторна №6

| Середовище | UI | API |
| --- | --- | --- |
| staging | https://wishlist-ui-staging-kusholeks.onrender.com | https://wishlist-api-staging-kusholeks.onrender.com |
| production | https://wishlist-ui-prod-kusholeks.onrender.com | https://wishlist-api-prod-kusholeks.onrender.com |

Один GHCR-образ використовується на staging і production.
VITE_API_BASE передається **при запуску** контейнера: `docker/15-runtime-config.sh`
генерує runtime-config.js, який index.html завантажує перед основним JS.
Налаштування публічне; секретів у ньому немає. PORT також задається при запуску.
nginx template і try_files забезпечують глибокі SPA-маршрути без 404.
Runtime config і version.json мають Cache-Control: no-store, щоб після деплою
не перевіряти закешовану стару адресу чи revision.

Ціна рішення — додатковий запит конфігурації при відкритті сторінки й потреба
перезапуску контейнера після зміни API origin. Зате JS/образ не перебудовується
між середовищами: production отримує той самий sha, що пройшов staging.

Конвеєр `.github/workflows/deploy.yml`: успішний CI main → staging → smoke →
незалежний approval Porchuk у production → розгортання того самого sha-образу.
Міграції виконує конвеєр API, UI не отримує доступу до бази.
Відкат обирає попередній повний SHA через workflow_dispatch, без перебудови.

[Перша підтверджена доставка](https://github.com/KushOleks/wishlist-ui/actions/runs/46735443030)
використала sha-df3caf717e7d38bef21fbb3fd6716884a1051031 в обох середовищах.
[Історія наступних доставок](https://github.com/KushOleks/wishlist-ui/actions/workflows/deploy.yml).
Render Free може засинати; перший запит після паузи потребує холодного старту.

Повний звіт, рішення, обмеження та докази:
[API DEPLOY.md](https://github.com/KushOleks/withlist-api/blob/main/DEPLOY.md).
