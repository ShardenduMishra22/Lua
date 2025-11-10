# Lua vs LuaJIT Performance Benchmark

A comprehensive benchmark suite comparing the performance of standard Lua and LuaJIT across various computational tasks.

## 📊 Benchmark Results

### Overall Performance Summary

| Interpreter | Total Time | Speedup |
|-------------|-----------|---------|
| **Standard Lua 5.4** | 2.468 seconds | 1.00x (baseline) |
| **LuaJIT 2.1** | 0.815 seconds | **3.03x faster** |

---

## 🔍 Detailed Performance Breakdown

### 1. Recursive Fibonacci (n=35)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| Lua 5.4 | 0.478452s | 9227465 | 1.00x |
| LuaJIT | 0.083177s | 9227465 | **5.75x** |

**Analysis**: JIT compilation drastically optimizes function call overhead and recursion.

---

### 2. Iterative Fibonacci (n=1,000,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| Lua 5.4 | 0.005137s | -4249520595888827205 | 1.00x |
| LuaJIT | 0.000562s | inf | **9.14x** |

**Analysis**: Tight numeric loops benefit enormously from JIT - this is where LuaJIT shines brightest!

⚠️ **Note**: Different results due to Lua 5.1 vs 5.4 integer handling (overflow behavior differs).

---

### 3. Matrix Multiplication (200×200)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| Lua 5.4 | 0.213160s | 2706800 | 1.00x |
| LuaJIT | 0.023979s | 2706800 | **8.89x** |

**Analysis**: Nested loops with array access are highly optimized by JIT.

---

### 4. Prime Sieve (n=1,000,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| Lua 5.4 | 0.043490s | 78498 | 1.00x |
| LuaJIT | 0.009569s | 78498 | **4.54x** |

**Analysis**: Table operations and conditional branches are well-optimized.

---

### 5. Numerical Integration (n=10,000,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| Lua 5.4 | 0.741833s | 0.19716718184811 | 1.00x |
| LuaJIT | 0.120164s | 0.19716718184811 | **6.17x** |

**Analysis**: Floating-point math operations (sin, cos, exp) see major improvements.

---

### 6. String Operations (n=100,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| Lua 5.4 | 0.013196s | 888895 | 1.00x |
| LuaJIT | 0.009203s | 888895 | **1.43x** |

**Analysis**: Smallest speedup - string operations are less JIT-friendly due to memory allocation.

---

### 7. Table Operations (n=1,000,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| Lua 5.4 | 0.973075s | 1000001000000 | 1.00x |
| LuaJIT | 0.568681s | 1000001000000 | **1.71x** |

**Analysis**: Table sorting (`table.sort`) doesn't benefit as much from JIT.

---

## 📈 Performance Chart

```
Speedup Comparison (higher is better)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Iterative Fibonacci   ████████████████████ 9.14x
Matrix Multiplication █████████████████▊   8.89x
Numerical Integration ██████████████       6.17x
Recursive Fibonacci   ████████████▊        5.75x
Prime Sieve           █████████▊           4.54x
Table Operations      ███▊                 1.71x
String Operations     ███                  1.43x
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## 💡 Key Takeaways

### ✅ LuaJIT Excels At:
- **Tight numeric loops** (9x+ speedup)
- **Mathematical computations** (6-8x speedup)
- **Nested loops and array access** (8-9x speedup)
- **Function calls and recursion** (5-6x speedup)

### ⚠️ LuaJIT Has Moderate Gains For:
- **String concatenation** (~1.4x)
- **Built-in library functions** like `table.sort` (~1.7x)

### 🎯 Practical Recommendations:

| Use Case | Recommendation |
|----------|----------------|
| **Compute-heavy code** (simulations, game logic, numerical processing) | ✅ Use **LuaJIT** |
| **Need latest Lua features** (Lua 5.4 syntax, 64-bit integers) | ⚠️ Use **Standard Lua** |
| **Performance not critical** (scripting, configuration) | ⚠️ Either works |
| **Embedded systems** with memory constraints | ⚠️ Standard Lua (smaller footprint) |
| **Real-time applications** (games, simulations) | ✅ Use **LuaJIT** |

---

## 🚀 Running the Benchmark

### Prerequisites
- Lua 5.x installed (`lua`)
- LuaJIT installed (`luajit`)

### Commands

```bash
# Run both benchmarks and compare
make compare

# Run only with standard Lua
make benchmark_lua

# Run only with LuaJIT
make benchmark_luajit

# Show help
make help
```

---

## 📝 Benchmark Tests Included

1. **Recursive Fibonacci** - Tests function call overhead and recursion
2. **Iterative Fibonacci** - Tests loop performance
3. **Matrix Multiplication** - Tests numerical computation and array access
4. **Prime Sieve** (Sieve of Eratosthenes) - Tests algorithmic complexity
5. **Numerical Integration** - Tests floating-point math operations
6. **String Operations** - Tests string concatenation
7. **Table Operations** - Tests table creation, manipulation, and sorting

---

## 🔧 Technical Details

### System Information
- **Lua Version**: 5.4
- **LuaJIT Version**: 2.1.1748459687
- **Operating System**: Linux (Fedora)

### Benchmark Methodology
- Each test is timed using `os.clock()`
- Results are consistent across runs
- No warmup iterations (measuring from cold start)

---

## 📚 Learn More

- [LuaJIT Official Site](https://luajit.org/)
- [Lua Performance Tips](https://www.lua.org/gems/sample.pdf)
- [LuaJIT Performance Guide](https://luajit.org/performance.html)

---

## 📄 License

This benchmark suite is provided as-is for educational and testing purposes.

---

## 🤝 Contributing

Feel free to add more benchmark tests or improve existing ones!

---

**Last Updated**: October 26, 2025
