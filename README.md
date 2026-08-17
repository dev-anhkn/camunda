# Camunda 8 Learning Lab (Java + Spring Boot)

Repo cá nhân để học Camunda 8 (Zeebe) từ hạ tầng (Docker cluster) đến ứng dụng Java/Spring Boot: thiết kế BPMN, chạy job worker, viết test process.

## Cấu trúc repo

```
camunda/
├── demo1/                          # Bài học 1: dựng cluster Camunda 8 local bằng Docker Compose
│   ├── docker-compose.yaml         # Postgres + 3 Zeebe broker + gateway + Operate + Tasklist
│   ├── configuration/
│   │   └── application-cluster.yaml   # config chung cho các service (auth, secondary storage...)
│   ├── cluster.sh                  # ghi chú các lệnh docker compose hay dùng
│   ├── demo1.bpmn                  # BPMN mẫu: quy trình xử lý đơn hàng (Order Fulfillment)
│   ├── bpmn_order_exercise.html    # tài liệu mô tả bài tập BPMN
│   └── .env.example                # mẫu biến môi trường (copy thành .env trước khi chạy)
└── README.md
```

Các bài học tiếp theo (module Spring Boot) sẽ được thêm dưới dạng thư mục con mới (ví dụ `worker-demo/`, `process-app/`...).

## Yêu cầu môi trường

- Docker & Docker Compose
- JDK 17+ (cho các module Spring Boot sau này)
- Maven hoặc Gradle
- (Tuỳ chọn) Camunda Modeler để chỉnh sửa file `.bpmn`

## Chạy cluster Camunda 8 (demo1)

```bash
cd demo1
cp .env.example .env

# Khởi động cluster ở chế độ nền
docker compose up -d

# Theo dõi trạng thái, đợi tới khi các container "healthy"
docker compose ps

# Kiểm tra cluster đã hình thành đúng: 3 broker, partitionCount 3, replicationFactor 3
curl -s http://localhost:8080/v2/topology | python3 -m json.tool
```

Truy cập UI:

| Service  | URL                     | Đăng nhập |
|----------|-------------------------|-----------|
| Operate  | http://localhost:8081   | `demo` / `demo` |
| Tasklist | http://localhost:8082   | `demo` / `demo` |
| REST API v2 | http://localhost:8080 | - |
| gRPC gateway | localhost:26500     | - |

Dừng cluster:

```bash
docker compose down      # giữ lại data trong volume
docker compose down -v   # xoá luôn volume, reset về trạng thái sạch
```

> Cấu hình trong `application-cluster.yaml` dùng basic auth với user `demo` và bật `unprotectedApi` — chỉ phù hợp cho môi trường học/local, **không** dùng cho production.

## Lộ trình học

- [x] Dựng cluster Camunda 8 local với Docker Compose (Zeebe broker cluster + Operate + Tasklist)
- [x] Thiết kế BPMN đầu tiên (quy trình xử lý đơn hàng)
- [ ] Tạo ứng dụng Spring Boot dùng Spring Zeebe Client để deploy process
- [ ] Viết Job Worker (`@JobWorker`) xử lý service task
- [ ] Viết test cho process bằng `zeebe-process-test`
- [ ] Tìm hiểu DMN (bảng quyết định)
- [ ] Tìm hiểu Connectors
