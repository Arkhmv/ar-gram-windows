# AR Gram для Windows

Личный Telegram-клиент AR Gram для компьютера (Windows 10/11, 64 бит).
Версия для Android живёт отдельно; здесь только Windows.

**Основано на [AyuGram Desktop](https://github.com/AyuGram/AyuGramDesktop)** (Radolyn Labs),
который основан на [Telegram Desktop](https://github.com/telegramdesktop/tdesktop). Лицензия — GPL-3.0 (файл LICENSE).

## Скачать
Готовые файлы — в разделе **Releases**:
- `ARGram-…-setup.exe` — установка (ярлык появится на рабочем столе);
- `ARGram-…-portable.zip` — без установки: распаковать и запустить `ARGram.exe`.

При первом запуске Windows может показать предупреждение SmartScreen: «Подробнее» → «Выполнить в любом случае».

## Как это устроено
- `desktop/UPSTREAM` — адрес и коммит AyuGram Desktop, на котором основана сборка.
- `desktop/patches/` — изменения AR Gram (накладываются через `git am`).
- `desktop/installer/setup.iss` — установщик (Inno Setup).
- `desktop/FEATURES.md` — список функций.
- `.github/workflows/build-desktop.yml` — сборка на GitHub Actions. Ключи Telegram API берутся из секретов
  репозитория `TG_API_ID` и `TG_API_HASH` и в код не попадают.
