#!/bin/bash

# Đợi Kafka khởi động hoàn toàn
echo "Waiting for Kafka to be ready..."
sleep 20 # Tăng thời gian chờ để đảm bảo Kafka đã sẵn sàng

KAFKA_BROKER="localhost:9092" # Sử dụng localhost vì script này sẽ chạy bên trong container kafka

echo "Creating Kafka topics..."

# Order Processing Topics
kafka-topics --create --topic order_created --bootstrap-server "$KAFKA_BROKER" --partitions 1 --replication-factor 1 --if-not-exists
kafka-topics --create --topic payment_processed --bootstrap-server "$KAFKA_BROKER" --partitions 1 --replication-factor 1 --if-not-exists
kafka-topics --create --topic payment_failed --bootstrap-server "$KAFKA_BROKER" --partitions 1 --replication-factor 1 --if-not-exists
kafka-topics --create --topic order_status_updated --bootstrap-server "$KAFKA_BROKER" --partitions 1 --replication-factor 1 --if-not-exists

# Notification Topic
kafka-topics --create --topic notifications --bootstrap-server "$KAFKA_BROKER" --partitions 1 --replication-factor 1 --if-not-exists

# Logging Topic (for audit and general service logs)
kafka-topics --create --topic service_logs --bootstrap-server "$KAFKA_BROKER" --partitions 1 --replication-factor 1 --if-not-exists

echo "Kafka topics created."

# Liệt kê các topics để xác minh
kafka-topics --list --bootstrap-server "$KAFKA_BROKER"