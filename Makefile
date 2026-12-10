VENV_BIN := .venv/bin

.PHONY: install format lint type test check smoke run

# 安装依赖：用 uv.lock 保证可复现；环境无 uv 时退回 pip
install:
	uv sync --frozen --extra dev

# 唯一会修改源文件的命令
format:
	$(VENV_BIN)/ruff format .

lint:
	$(VENV_BIN)/ruff check .

type:
	$(VENV_BIN)/pyright

test:
	$(VENV_BIN)/pytest

# 门禁：先静态后测试，顺序固定；只检查不改文件（非破坏性）
check:
	$(VENV_BIN)/ruff format --check .
	$(VENV_BIN)/ruff check .
	$(VENV_BIN)/pyright
	$(VENV_BIN)/pytest

run:
	$(VENV_BIN)/uvicorn app.main:app

smoke:
	./scripts/smoke_test.sh
