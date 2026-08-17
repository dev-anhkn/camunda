#!/usr/bin/env bash
# Ghi chú các lệnh docker compose dùng để chạy cluster Camunda 8
# (postgres + 3 zeebe broker + gateway + operate + tasklist)

# Start toàn bộ cluster ở chế độ nền (-d = detached)
docker compose up -d

# Xem trạng thái từng container - đợi tới khi zeebe-broker-0/1/2 và gateway
# hiện "healthy" thì cluster mới sẵn sàng nhận request
docker compose ps

# Xem log real-time của 1 service cụ thể khi cần debug
docker compose logs -f gateway

# Check cluster đã hình thành đúng chưa: kỳ vọng 3 broker, partitionsCount 3,
# replicationFactor 3, mỗi partition có 1 leader, health "healthy"
curl -s http://localhost:8080/v2/topology | python3 -m json.tool

# Truy cập UI:
#   Operate:  http://localhost:8081  (demo/demo)
#   Tasklist: http://localhost:8082  (demo/demo)

# Dừng cluster, giữ lại data trong volume (khởi động lại vẫn còn dữ liệu cũ)
docker compose down

# Dừng cluster và xoá luôn volume (postgres + data 3 broker) - reset về trạng thái sạch
docker compose down -v
