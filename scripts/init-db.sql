-- AI错题集系统 - 数据库初始化脚本
-- 此脚本在 PostgreSQL 容器首次启动时自动执行

-- 启用 UUID 扩展（备用）
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 确认数据库连接正常
SELECT 'AI Wrong Book database initialized successfully' AS status;
