#!/bin/bash

PROJECT_DIR="/home/amine/projects/DAW_project"
DB_DIR="$PROJECT_DIR/data/db"
SOCKET="$DB_DIR/mysql.sock"
PID_FILE="$DB_DIR/mysql.pid"

# Ensure data directory exists
mkdir -p "$PROJECT_DIR/data"

# Function to stop MariaDB on script exit
cleanup() {
    echo "Shutting down database..."
    if [ -f "$PID_FILE" ]; then
        kill $(cat "$PID_FILE") 2>/dev/null
    fi
    exit 0
}
# Trap exit signals to clean up the DB process
trap cleanup SIGINT SIGTERM EXIT

# 1. Initialize DB if it doesn't exist
if [ ! -d "$DB_DIR/mysql" ]; then
    echo "Initializing MariaDB database directory..."
    mkdir -p "$DB_DIR"
    /usr/bin/mariadb-install-db --datadir="$DB_DIR" --auth-root-authentication-method=normal
fi

# 2. Start MariaDB in background
echo "Starting MariaDB on port 3306..."
/usr/sbin/mariadbd \
    --datadir="$DB_DIR" \
    --port=3306 \
    --bind-address=127.0.0.1 \
    --socket="$SOCKET" \
    --pid-file="$PID_FILE" > "$PROJECT_DIR/data/mysql.log" 2>&1 &

# Wait for MariaDB to start
echo "Waiting for MariaDB to start..."
for i in {1..15}; do
    if mysqladmin --socket="$SOCKET" ping >/dev/null 2>&1; then
        echo "MariaDB is online!"
        break
    fi
    sleep 1
done

if ! mysqladmin --socket="$SOCKET" ping >/dev/null 2>&1; then
    echo "Error: MariaDB failed to start. Check data/mysql.log for details."
    cat "$PROJECT_DIR/data/mysql.log"
    exit 1
fi

# 3. Seed DB if not already seeded
DB_EXISTS=$(mysql --socket="$SOCKET" -u root -e "SHOW DATABASES LIKE 'exam_platform';" | grep exam_platform)
if [ -z "$DB_EXISTS" ]; then
    echo "Creating database and user API..."
    mysql --socket="$SOCKET" -u root -e "
        CREATE DATABASE IF NOT EXISTS exam_platform;
        CREATE USER IF NOT EXISTS 'API'@'127.0.0.1' IDENTIFIED BY 'password';
        CREATE USER IF NOT EXISTS 'API'@'localhost' IDENTIFIED BY 'password';
        GRANT ALL PRIVILEGES ON exam_platform.* TO 'API'@'127.0.0.1';
        GRANT ALL PRIVILEGES ON exam_platform.* TO 'API'@'localhost';
        FLUSH PRIVILEGES;
    "
    echo "Seeding database with SqlScript.txt..."
    mysql --socket="$SOCKET" -u root exam_platform < "$PROJECT_DIR/SqlScript.txt"
    echo "Database seeded successfully!"
fi

# 4. Start Node Server
echo "Starting Express server..."
node "$PROJECT_DIR/server.cjs"
