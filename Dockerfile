# 构建阶段
FROM golang:1.23-alpine AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
# 如果入口文件不在根目录，把最后的 . 改成对应路径（如 ./cmd/server）
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o doubao2api .

# 运行阶段
FROM alpine:latest
WORKDIR /app
RUN apk --no-cache add ca-certificates tzdata
COPY --from=builder /app/doubao2api .
# 端口按项目实际监听端口调整
EXPOSE 8080
CMD ["./doubao2api"]
