FROM ghcr.io/astral-sh/uv:0.9.17-python3.13-alpine AS builder
WORKDIR /app

# 仅复制依赖文件（最大化缓存命中率）
COPY pyproject.toml uv.lock ./

# 安装依赖（会自动创建 /app/.venv）
RUN uv sync --frozen --no-install-project --no-dev

# 再复制源代码（不会触发依赖重新安装）
COPY main.py .

FROM python:3.13-alpine AS runtime

WORKDIR /app

# 创建安全用户
RUN addgroup --system appgroup && adduser --system --ingroup appgroup appuser

# 复制 venv + 项目代码（只复制必要内容）
COPY --from=builder --chown=appuser:appgroup /app /app

ENV PATH="/app/.venv/bin:$PATH" \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

USER appuser

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
