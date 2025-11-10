# Makefile for Lua/LuaJIT Benchmarking

BENCHMARK := benchmark.lua

.PHONY: all benchmark_lua benchmark_luajit compare clean

all: compare

benchmark_lua:
	@echo "============================================"
	@echo "Running benchmark with standard Lua..."
	@echo "============================================"
	@lua $(BENCHMARK)
	@echo ""

benchmark_luajit:
	@echo "============================================"
	@echo "Running benchmark with LuaJIT..."
	@echo "============================================"
	@luajit $(BENCHMARK)
	@echo ""

compare: benchmark_lua benchmark_luajit
	@echo "============================================"
	@echo "Benchmark comparison complete!"
	@echo "============================================"

clean:
	@echo "Nothing to clean."

help:
	@echo "Available targets:"
	@echo "  make benchmark_lua    - Run benchmark with standard Lua"
	@echo "  make benchmark_luajit - Run benchmark with LuaJIT"
	@echo "  make compare          - Run both benchmarks for comparison (default)"
	@echo "  make help             - Show this help message"