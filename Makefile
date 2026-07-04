.PHONY: dev down logs ps clean

# 启动所有基础设施（后台运行）
dev:
	docker compose up -d

# 停止所有服务
down:
	docker compose down

# 查看日志
logs:
	docker compose logs -f

# 查看服务状态
ps:
	docker compose ps

# 停止并清除所有数据卷（谨慎使用）
clean:
	docker compose down -v

# 重启某个服务，用法: make restart s=redis
restart:
	docker compose restart $(s)
