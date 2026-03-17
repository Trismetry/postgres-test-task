Склад
Dockerfile — збірка образу на базі postgres:18 з компіляцією pg_cron.

docker-compose.yml — піднімає контейнер з Postgres 18, монтує конфіг.

SQL‑файли — кроки створення таблиць, функцій, job‑ів.
Пошаговый запуск
1️ Перейти в каталог проекта
cd d:/postgres-test-task

2️. Сборка и запуск контейнера
docker-compose down -v                   # удалить старые контейнеры и volume
docker-compose up -d --build             # собрать новый образ и поднять контейнер

5️. Запуск скрипта 
$sqlFiles = @(
    "01_extensions.sql",
    "02_create_main_table.sql",
    "03_create_partitions.sql",
    "13_partial_index.sql",
    "04_auto_partition_function.sql",
    "07_insert_operation_function.sql",
    "06_insert_job.sql",
    "14_update_state_function.sql",
    "08_update_job.sql",
    "09_incremental_aggregation_table.sql",
    "10_aggregation_trigger.sql",
    "11_replication_publisher.sql"
)

# Выполнение каждого SQL файла внутри контейнера
foreach ($file in $sqlFiles) {
    Write-Host "-> Executing $file"
    docker exec -i pg18-cron psql -U postgres -d testdb -v ON_ERROR_STOP=1 -f "/scripts/$file"
}

docker exec -i pg18-subscriber psql -U postgres -d testdb -v ON_ERROR_STOP=1 -f "/scripts/12_replication_subscriber.sql"
