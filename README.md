# Mockup Lab — Flutter UI Mockups

Учебное Flutter-приложение с коллекцией из **четырёх UI-макетов**: два простых экрана и два сложных интерактивных экрана. Все макеты собраны вручную на стандартных виджетах Flutter, без сторонних UI-библиотек.

Приложение состоит из галереи с двумя вкладками — **«Простые»** и **«Сложные»**. Каждая карточка показывает живую миниатюру экрана, а по нажатию открывается полноэкранный просмотр макета в рамке устройства.

**Автор:** Воробьев Д.В.

---

## Скриншоты

### Простые макеты

| № | Макет | Описание |
|---|-------|----------|
| 01 | **Medinow** | Экран входа в приложение для медитации: градиент, иллюстрация, кнопки авторизации. |
| 02 | **Deep Relax** | Карточка медитационной сессии: обложка, описание, метаданные и список практик. |

<p align="center">
  <img src="screenshots/01_simple_medinow.png" width="320" alt="Medinow" />
  <img src="screenshots/02_simple_deep_relax.png" width="320" alt="Deep Relax" />
</p>

### Сложные макеты

| № | Макет | Описание |
|---|-------|----------|
| 03 | **Popular Menu** | Каталог блюд с поиском, фильтрами, избранным, счётчиком корзины и нижней навигацией. |
| 04 | **3D Design Basic** | Страница курса: hero-баннер, статистика, прогресс, раскрываемый список уроков и запись. |

<p align="center">
  <img src="screenshots/03_complex_popular_menu.png" width="320" alt="Popular Menu" />
  <img src="screenshots/04_complex_course.png" width="320" alt="3D Design Basic" />
</p>

### Галерея

<p align="center">
  <img src="screenshots/05_gallery_simple.png" width="320" alt="Галерея — простые макеты" />
  <img src="screenshots/06_gallery_complex.png" width="320" alt="Галерея — сложные макеты" />
</p>

---

## Возможности

- Две вкладки галереи с анимированным переключением.
- Живые миниатюры экранов 390 × 844 внутри карточек.
- Полноэкранный просмотр макета с рамкой устройства и плавным переходом.
- **Popular Menu:** поиск в реальном времени, категории, избранное, сортировка, bottom sheet с фильтрами, счётчик корзины, нижняя навигация.
- **3D Design Basic:** прогресс курса, статистика, раскрываемые уроки, анимации, запись на курс через bottom sheet.
- Адаптивная галерея с ограничением ширины контента.
- Полный набор виджетов: `Stack`, `Positioned`, `ListView`, `AnimatedContainer`, `AnimatedSwitcher`, `LinearProgressIndicator`, `ModalBottomSheet`, `InkWell` и другие.

---

## Технологии

| Компонент | Версия |
|-----------|--------|
| Flutter | 3.50.1 |
| Dart | 3.14.0 |
| Material 3 | `material_ui ^1.12.0` |
| Тесты | `flutter_test` |

---

## Структура проекта

```
flutter-ui-mockups/
├── assets/                     # Иллюстрации для макетов
├── docs/                       # Отчёт по практической работе
│   └── report.docx
├── lib/
│   ├── main.dart               # Точка входа и MaterialApp
│   ├── theme/
│   │   └── app_theme.dart      # Палитра и общая тема
│   ├── screens/
│   │   ├── gallery_screen.dart # Галерея с вкладками
│   │   ├── simple/
│   │   │   ├── medinow_screen.dart
│   │   │   └── deep_relax_screen.dart
│   │   └── complex/
│   │       ├── popular_menu_screen.dart
│   │       └── course_screen.dart
│   └── widgets/
│       ├── mock_status_bar.dart
│       ├── mockup_thumb.dart
│       ├── mockup_viewer.dart
│       └── round_icon_button.dart
├── screenshots/                # PNG-скриншоты для отчёта и README
├── test/
│   ├── widget_test.dart        # Тесты галереи и сборки экранов
│   └── screenshots_test.dart   # Генерация скриншотов
└── pubspec.yaml
```

---

## Запуск

```bash
# 1. Клонировать репозиторий
git clone https://github.com/Notcursed141/flutter-ui-mockups.git
cd flutter-ui-mockups

# 2. Установить зависимости
flutter pub get

# 3. Запустить приложение
flutter run
```

Для запуска в браузере:

```bash
flutter run -d chrome
```

---

## Тесты

```bash
# Анализ кода
flutter analyze

# Все тесты
flutter test

# Перегенерация скриншотов в screenshots/
flutter test test/screenshots_test.dart
```

Скриншоты генерируются в разрешении 780 × 1688 (pixelRatio 2) с загруженными шрифтами Roboto и Material Icons.

---

## Отчёт

Отчёт по практической работе находится в файле [`docs/report.docx`](docs/report.docx). В нём описаны цель и задачи работы, каждый из четырёх макетов, использованные виджеты, скриншоты и вывод.

---

## Ссылки

- **Репозиторий:** https://github.com/Notcursed141/flutter-ui-mockups
- **Пример-вдохновение:** https://github.com/Dmitrii4923/mobile_3
