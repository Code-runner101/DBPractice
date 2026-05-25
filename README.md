# SQL scripts for database tasks

## Описание проекта

Проект содержит набор SQL-скриптов для создания, заполнения и анализа учебных баз данных. Скрипты написаны для PostgreSQL и демонстрируют работу с реляционными таблицами, первичными и внешними ключами, ограничениями `CHECK`, агрегатными функциями, `JOIN`, `UNION ALL`, CTE и рекурсивными запросами.

## Цель и задачи

Цель проекта - закрепить навыки проектирования структуры базы данных и написания SQL-запросов для получения аналитических выборок.

Основные задачи:

- создать таблицы для нескольких предметных областей;
- заполнить таблицы тестовыми данными;
- реализовать SQL-запросы для фильтрации, агрегации и ранжирования данных;

## Структура проекта

Файлы сгруппированы по предметным областям. Для каждой области есть скрипты создания таблиц, наполнения данными и выполнения заданий.

```text
.
├── Booking_create.sql
├── Booking_insert.sql
├── Booking_task1.sql
├── Booking_task2.sql
├── Booking_task3.sql
├── CarRaces_create.sql
├── CarRaces_insert.sql
├── CarRaces_task1.sql
├── CarRaces_task2.sql
├── CarRaces_task3.sql
├── CarRaces_task4.sql
├── CarRaces_task5.sql
├── OrganizationStruct_create.sql
├── OrganizationStruct_insert.sql
├── OrganizationStruct_task1.sql
├── OrganizationStruct_task2.sql
├── OrganizationStruct_task3.sql
├── Vehicles_create.sql
├── Vehicles_insert.sql
├── Vehicles_task1.sql
└── Vehicles_task2.sql
```

## Структура базы данных

### Vehicles

Модуль описывает транспортные средства разных типов.

- `Vehicle` - общая таблица моделей транспорта: производитель, модель и тип транспорта.
- `Car` - автомобили: VIN, модель, объем двигателя, мощность, цена и тип трансмиссии.
- `Motorcycle` - мотоциклы: VIN, модель, объем двигателя, мощность, цена и тип мотоцикла.
- `Bicycle` - велосипеды: серийный номер, модель, количество передач, цена и тип велосипеда.

Основные связи: таблицы `Car`, `Motorcycle` и `Bicycle` ссылаются на `Vehicle(model)`.

### CarRaces

Модуль описывает автомобильные гонки и результаты участников.

- `Classes` - классы автомобилей: тип, страна, количество дверей, объем двигателя и вес.
- `Cars` - автомобили, относящиеся к классам.
- `Races` - гонки с датами проведения.
- `Results` - результаты автомобилей в гонках.

Основные связи: автомобили связаны с классами, результаты связаны с автомобилями и гонками.

### Booking

Модуль описывает систему бронирования отелей.

- `Hotel` - отели с названием и местоположением.
- `Room` - номера отелей с типом, ценой и вместимостью.
- `Customer` - клиенты с контактными данными.
- `Booking` - бронирования номеров клиентами на конкретные даты.

Основные связи: номера связаны с отелями, бронирования связаны с номерами и клиентами.

### OrganizationStruct

Модуль описывает организационную структуру компании.

- `Departments` - отделы организации.
- `Roles` - роли сотрудников.
- `Employees` - сотрудники, их должности, руководители, отделы и роли.
- `Projects` - проекты, связанные с отделами.
- `Tasks` - задачи, назначенные сотрудникам в рамках проектов.

Основные связи: сотрудники могут ссылаться на руководителя из той же таблицы `Employees`; проекты связаны с отделами; задачи связаны с сотрудниками и проектами.

## Основные реализованные функции и запросы

### Vehicles

- поиск спортивных мотоциклов с мощностью выше 150 л.с. и ценой ниже 20000;
- объединенная выборка автомобилей, мотоциклов и велосипедов по условиям мощности, объема двигателя, количества передач и цены.

### CarRaces

- расчет средней позиции автомобиля и количества гонок;
- поиск лучших автомобилей по классам;
- поиск автомобиля с лучшей средней позицией;
- анализ классов с лучшими средними результатами;
- выбор автомобилей, которые выступают лучше среднего результата своего класса;
- поиск автомобилей со средней позицией хуже заданного порога.

### Booking

- поиск клиентов с более чем двумя бронированиями в разных отелях;
- расчет количества бронирований, списка посещенных отелей и средней длительности проживания;
- расчет общей стоимости бронирований;
- классификация отелей по средней цене и определение предпочтительного типа отеля для клиента.

### OrganizationStruct

- построение иерархии сотрудников через ключевое слово `RECURSIVE`;
- получение проектов и задач сотрудников из дерева подчинения;
- подсчет задач и непосредственных подчиненных;
- поиск менеджеров с подчиненными и агрегированной информацией по отделам, проектам и задачам.

## Инструкции по запуску

### Требования

- PostgreSQL;
- консольная утилита `psql`/pgAdmin (QueryTool).

### Создание тестовой базы

```bash
createdb db_scripts_lab
```

Если база уже существует и ее нужно пересоздать:

```bash
dropdb db_scripts_lab
createdb db_scripts_lab
```

### Запуск всех скриптов создания и наполнения

```bash
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f Vehicles_create.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f Vehicles_insert.sql

psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f OrganizationStruct_create.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f OrganizationStruct_insert.sql

psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f Booking_create.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f Booking_insert.sql

psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f CarRaces_create.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f CarRaces_insert.sql
```

### Запуск через pgAdmin

1. Откройте pgAdmin и подключитесь к локальному серверу PostgreSQL.
2. Создайте новую базу данных, например `db_scripts_lab`: правой кнопкой по `Databases` -> `Create` -> `Database`.
3. Выберите созданную базу данных и откройте `Query Tool`.
4. Последовательно откройте и выполните файлы создания таблиц и наполнения данными:

```text
Vehicles_create.sql
Vehicles_insert.sql

OrganizationStruct_create.sql
OrganizationStruct_insert.sql

Booking_create.sql
Booking_insert.sql

CarRaces_create.sql
CarRaces_insert.sql
```

5. Для выполнения файла в pgAdmin можно нажать `Open File`, выбрать нужный `.sql`-файл и запустить его кнопкой `Execute/Refresh` или клавишей `F5`.
6. Скрипты важно запускать именно в указанном порядке: сначала `*_create.sql`, затем соответствующий `*_insert.sql`, потому что файлы наполнения используют уже созданные таблицы и внешние ключи.

## Тестирование работы

После создания и заполнения таблиц можно запускать файлы с заданиями.

```bash
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f Vehicles_task1.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f Vehicles_task2.sql

psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f OrganizationStruct_task1.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f OrganizationStruct_task2.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f OrganizationStruct_task3.sql

psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f Booking_task1.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f Booking_task2.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f Booking_task3.sql

psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f CarRaces_task1.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f CarRaces_task2.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f CarRaces_task3.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f CarRaces_task4.sql
psql -d db_scripts_lab -v ON_ERROR_STOP=1 -f CarRaces_task5.sql
```

Также можно проверить отдельные таблицы вручную:

```sql
SELECT * FROM Vehicle;
SELECT * FROM Employees;
SELECT * FROM Booking;
SELECT * FROM Results;
```

Если все скрипты выполняются без ошибок и файлы `*_task*.sql` возвращают результаты, проект запущен и работает корректно.
