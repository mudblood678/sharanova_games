.PHONY: help install build package-install run clean

help:
	@echo "Доступные команды:"
	@echo "  make install        - Установить зависимости"
	@echo "  make build          - Собрать пакет"
	@echo "  make package-install - Установить пакет в систему"
	@echo "  make VD-games       - Запустить приложение"
	@echo "  make clean          - Очистить собранные файлы"

install:
	uv sync

build:
	uv build

package-install:
	uv pip install dist/*.whl

VD-games:
	uv run VD-games

clean:
	rm -rf dist/ build/ *.egg-info/
