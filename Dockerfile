FROM postgres:18

# Встановлення залежностей
RUN apt-get update && \
    apt-get install -y build-essential git postgresql-server-dev-18 && \
    rm -rf /var/lib/apt/lists/*

# Збірка pg_cron
RUN git clone https://github.com/citusdata/pg_cron.git /tmp/pg_cron && \
    cd /tmp/pg_cron && \
    make && make install && \
    rm -rf /tmp/pg_cron

# Увімкнення pg_cron
RUN echo "shared_preload_libraries = 'pg_cron'" >> /usr/share/postgresql/postgresql.conf.sample && \
    echo "cron.database_name = 'postgres'" >> /usr/share/postgresql/postgresql.conf.sample

EXPOSE 5432