# Makefile for Python/PyPy Benchmarking

BENCHMARK := benchmark.py

.PHONY: all benchmark_python benchmark_pypy compare clean help

all: compare

benchmark_python:
	@echo "============================================"
	@echo "Running benchmark with CPython..."
	@echo "============================================"
	@python3 $(BENCHMARK)
	@echo ""

benchmark_pypy:
	@echo "============================================"
	@echo "Running benchmark with PyPy..."
	@echo "============================================"
	@pypy3 $(BENCHMARK)
	@echo ""

compare: benchmark_python benchmark_pypy
	@echo "============================================"
	@echo "Benchmark comparison complete!"
	@echo "============================================"

clean:
	@find . -type f -name '*.pyc' -delete
	@find . -type d -name '__pycache__' -delete
	@echo "Cleaned up Python cache files."

help:
	@echo "Available targets:"
	@echo "  make benchmark_python - Run benchmark with CPython"
	@echo "  make benchmark_pypy   - Run benchmark with PyPy"
	@echo "  make compare          - Run both benchmarks for comparison (default)"
	@echo "  make clean            - Remove Python cache files"
	@echo "  make help             - Show this help message"
