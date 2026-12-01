# UI — лабораторна №6

Один GHCR-образ використовується на staging і production.
VITE_API_BASE передається **при запуску** контейнера: `docker/15-runtime-config.sh`
генерує runtime-config.js, який index.html завантажує перед основним JS.
Налаштування публічне; секретів у ньому немає. PORT також задається при запуску.
nginx template і try_files забезпечують глибокі SPA-маршрути без 404.

Конвеєр `.github/workflows/deploy.yml`: успішний CI main → staging → smoke →
незалежний approval production → розгортання того самого sha-образу.
Міграції виконує конвеєр API, UI не отримує доступу до бази.
Відкат обирає попередній повний SHA через workflow_dispatch, без перебудови.

Повний звіт, рішення, обмеження та докази:
[API DEPLOY.md](https://github.com/KushOleks/withlist-api/blob/main/DEPLOY.md).
Хмарні адреси та історія запусків будуть додані після налаштування сервісів.
