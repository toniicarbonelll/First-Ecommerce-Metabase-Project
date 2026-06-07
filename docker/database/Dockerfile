FROM postgres:15

# Set environment variables for PostgreSQL user, password, and default database
ENV POSTGRES_USER=acarbone
ENV POSTGRES_PASSWORD=mb090995!
ENV POSTGRES_DB=ecommerce_db

# Copy your DDL and DTL files to the initialization directory
COPY DDL.sql /docker-entrypoint-initdb.d/
COPY DML.sql /docker-entrypoint-initdb.d/

# Expose default PostgreSQL port
EXPOSE 5432
