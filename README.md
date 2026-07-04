# AI 错题集系统

> AI 驱动的错题拍照管理与智能练习系统

## 项目结构

```
ai-wrong-book/
├── services/                    # 后端微服务
│   ├── user-service/            # 用户服务 (Python FastAPI :8001)
│   ├── question-service/        # 题目服务 (Python FastAPI :8002)
│   ├── practice-service/        # 练习服务 (Python FastAPI :8003)
│   ├── ai-service/              # AI 服务 (Python FastAPI :8004)
│   └── analytics-service/       # 数据分析服务 (Go Gin :8005)
├── frontend/                    # 前端应用
│   ├── web-user/                # Web 用户端 (Vue3)
│   ├── web-admin/               # 后台管理系统 (Vue3)
│   └── mobile/                  # 移动端 App (Flutter)
├── shared/                      # Python 公共库
│   ├── auth/                    # JWT 认证中间件
│   ├── cache/                   # Redis 缓存封装
│   ├── mq/                      # RabbitMQ 消息队列封装
│   ├── storage/                 # MinIO/OSS 文件存储
│   ├── response/                # 统一响应格式
│   └── config/                  # 配置管理
├── deploy/                      # 部署配置
│   ├── docker/                  # Dockerfile 集合
│   └── traefik/                 # API 网关配置
├── scripts/                     # 脚本工具
├── docs/                        # 项目文档
├── docker-compose.yml           # 本地基础设施编排
├── Makefile                     # 常用命令快捷方式
└── .env.example                 # 环境变量模板
```

## 技术栈

| 层级 | 技术 |
|------|------|
| 移动端 | Flutter 3.x + Dart |
| Web 前端 | Vue3 + TypeScript + Vite + Element Plus |
| API 网关 | Traefik v3 |
| 后端 | Python FastAPI / Go Gin |
| 数据库 | PostgreSQL 16 + MongoDB 7.x |
| 缓存 | Redis 7.x |
| 消息队列 | RabbitMQ 3.13 |
| 对象存储 | MinIO（开发）/ 阿里云 OSS（生产） |
| AI | 通义千问 Qwen-VL |
| 容器化 | Docker + Docker Compose |

## 快速开始

```bash
# 1. 复制环境变量配置
cp .env.example .env

# 2. 启动基础设施
make dev

# 3. 查看服务状态
make ps
```

## 基础设施访问

| 服务 | 地址 | 说明 |
|------|------|------|
| PostgreSQL | localhost:5432 | 关系型数据库 |
| MongoDB | localhost:27017 | 文档数据库 |
| Redis | localhost:6379 | 缓存 |
| RabbitMQ | localhost:15672 | 管理面板 |
| MinIO | localhost:9001 | 文件存储控制台 |
| Traefik | localhost:8080 | API 网关面板 |
