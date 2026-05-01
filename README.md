# slot_picker

A new Flutter project.

## Запуск

```bash
flutter pub get
flutter run
flutter test
```

## Стек

State management: BloC
DI: GetIt
Локалізація дат: intl
Порівняння об'єктів: Equatable

## Чому обрав BloC

1. Я вже працював з ним на попередньому проєкті, тому швидко пишу на ньому чистий код.
2. Це один із найпопулярніших підходів у State management.
3. Чітка логіка (Event,State).
4. Чиста архітектура, відокремлює бізнес-логіку від UI.
5. Тестованість

## Архітектура (Clean Architecture)

lib/
domain/
entities/
repositories/
usecases/
data/
datasources/
models/
repositories/
presentation/
bloc/
pages/
widgets/

## Тести

```bash
flutter test test/generate_slots_test.dart
```

1. Послуга 150 хв, єдине вікно між записами 90 хв → 0 доступних слотів
2. Послуга 90 хв, до кінця робочого дня 60 хв → слот 19:00 відсутній
3. Слот 13:45 перетинає перерву (обід 14:00–15:00) → статус breakTime
4. Два записи поспіль з буфером 15 хв → між ними немає available слотів

## Як можна було вдосконалити

1. При виборі часу, щоб UI перемальовувався.
2. Реальне API - змінити LocalDataSource на запити до API
3. Кешування - зберігати ScheduleData у shared_preferences для офлайну
4. Додавання анімацій

## Вигляд додатку

<p align="center">
  <img src="assets/app.jpg" width="350" title="Екран Новий запис">
</p>
