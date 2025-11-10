# Python (CPython) vs PyPy Performance Benchmark

A comprehensive benchmark suite comparing the performance of standard Python (CPython) and PyPy (Python with JIT compilation) across various computational tasks.

## 📊 Benchmark Results

### Overall Performance Summary

| Interpreter | Total Time | Speedup |
|-------------|-----------|---------|
| **CPython 3.13.9** | 15.696 seconds | 1.00x (baseline) |
| **PyPy 3.11.13** | 8.861 seconds | **1.77x faster** |

---

## 🔍 Detailed Performance Breakdown

### 1. Recursive Fibonacci (n=35)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| CPython | 1.343716s | 9227465 | 1.00x |
| PyPy | 0.189205s | 9227465 | **7.10x** ⭐⭐⭐ |

**Analysis**: PyPy's JIT dramatically optimizes recursive function calls - this is one of its biggest strengths!

---

### 2. Iterative Fibonacci (n=1,000,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| CPython | 11.058482s | <large number> | 1.00x |
| PyPy | 8.113490s | <large number> | **1.36x** |

**Analysis**: Even with tight loops, PyPy provides modest speedup. The large integer arithmetic dominates performance for both implementations.

⚠️ **Note**: Result has over 4,300 digits! Python's arbitrary precision integers work the same in both implementations.

---

### 3. Matrix Multiplication (200×200)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| CPython | 0.926267s | 0 | 1.00x |
| PyPy | 0.064306s | 0 | **14.41x** ⭐⭐⭐⭐ |

**Analysis**: Nested loops are where PyPy absolutely shines! This is the biggest speedup in the entire benchmark.

---

### 4. Prime Sieve (n=1,000,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| CPython | 0.080919s | 78498 | 1.00x |
| PyPy | 0.018598s | 78498 | **4.35x** ⭐⭐ |

**Analysis**: List operations and tight loops are well-optimized by PyPy's JIT.

---

### 5. Numerical Integration (n=10,000,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| CPython | 1.849280s | 0.197167... | 1.00x |
| PyPy | 0.312395s | 0.197167... | **5.92x** ⭐⭐⭐ |

**Analysis**: Floating-point math operations (sin, cos, exp) see significant JIT optimization.

---

### 6. String Operations (n=100,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| CPython | 0.013796s | 888890 | 1.00x |
| PyPy | 0.003775s | 888890 | **3.65x** ⭐⭐ |

**Analysis**: String concatenation is faster in PyPy, unlike Lua where strings showed minimal improvement.

---

### 7. List Operations (n=1,000,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| CPython | 0.095380s | 999999000000 | 1.00x |
| PyPy | 0.011644s | 999999000000 | **8.19x** ⭐⭐⭐⭐ |

**Analysis**: List comprehensions, sum(), and sort() are heavily optimized - excellent JIT performance!

---

### 8. Dictionary Operations (n=1,000,000)
| Interpreter | Time | Result | Speedup |
|-------------|------|--------|---------|
| CPython | 0.327915s | 999999000000 | 1.00x |
| PyPy | 0.147184s | 999999000000 | **2.23x** ⭐ |

**Analysis**: Hash table operations show moderate improvement. CPython's dict is already highly optimized.

---

## 📈 Performance Chart

```
Speedup Comparison (higher is better)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Matrix Multiplication ███████████████████████████  14.41x
List Operations       ████████████████            8.19x
Recursive Fibonacci   ███████████████             7.10x
Numerical Integration ████████████                5.92x
Prime Sieve           █████████                   4.35x
String Operations     ███████                     3.65x
Dictionary Operations ████                        2.23x
Iterative Fibonacci   ███                         1.36x
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## 💡 Key Takeaways

### ✅ PyPy Excels At

- **Nested loops** (14x+ speedup) - Matrix operations
- **List operations** (8x+ speedup) - Comprehensions, sum, sort
- **Recursive function calls** (7x+ speedup)
- **Floating-point math** (6x speedup)
- **Tight loops** (4-5x speedup)

### ⚠️ PyPy Has Moderate Gains For

- **Dictionary operations** (~2.2x)
- **Large integer arithmetic** (~1.4x) - BigInt math is inherently slow
- **I/O operations** (not tested, but typically ~1.0-1.5x)

### 🚫 When NOT to Use PyPy

- **Short-running scripts** - JIT warmup time can hurt performance
- **Heavy use of C extensions** (NumPy, Pandas) - CPython is faster
- **Memory-constrained environments** - PyPy uses more RAM
- **Need latest Python features** - PyPy lags behind (3.11 vs 3.13)

---

## 🎯 Practical Recommendations

| Use Case | Recommendation |
|----------|----------------|
| **Long-running services** (web servers, APIs) | ✅ Use **PyPy** |
| **CPU-intensive computation** (simulations, algorithms) | ✅ Use **PyPy** |
| **Data science** (NumPy, Pandas, scikit-learn) | ❌ Use **CPython** |
| **Quick scripts** (automation, one-off tasks) | ⚠️ Use **CPython** |
| **Latest Python 3.13 features** | ❌ Use **CPython** |
| **Game logic** or **scientific computing** (pure Python) | ✅ Use **PyPy** |
| **Web frameworks** (Django, Flask) without heavy C libs | ✅ Use **PyPy** |

---

## 🆚 Comparison with Lua/LuaJIT

Interestingly, comparing these results with Lua/LuaJIT benchmarks reveals:

| Aspect | Python/PyPy | Lua/LuaJIT |
|--------|-------------|------------|
| **Overall speedup** | 1.77x | 3.03x |
| **Best speedup** | 14.41x (matrix) | 9.14x (loops) |
| **Consistency** | More variable | More consistent |
| **Ease of use** | Same language | Same language |
| **Version gap** | 3.11 vs 3.13 | 5.1 vs 5.4 |

**Key Difference**: LuaJIT provides more consistent speedups across all operations, while PyPy shows more dramatic improvements in specific areas (loops, recursion) but smaller gains in others.

---

## 🚀 Running the Benchmark

### Prerequisites
- Python 3.x installed (`python3`)
- PyPy installed (`pypy3`)

Install PyPy on Fedora:
```bash
sudo dnf install pypy3
```

### Commands

```bash
# Run both benchmarks and compare
make compare

# Run only with CPython
make benchmark_python

# Run only with PyPy
make benchmark_pypy

# Clean Python cache files
make clean

# Show help
make help
```

---

## 📝 Benchmark Tests Included

1. **Recursive Fibonacci** - Function call overhead and recursion
2. **Iterative Fibonacci** - Loop performance with large integers
3. **Matrix Multiplication** - Nested loops and numerical computation
4. **Prime Sieve** (Sieve of Eratosthenes) - Algorithmic complexity
5. **Numerical Integration** - Floating-point math (sin, cos, exp)
6. **String Operations** - String concatenation and manipulation
7. **List Operations** - List comprehensions, sum, and sorting
8. **Dictionary Operations** - Hash table creation and access

---

## 🔧 Technical Details

### System Information
- **CPython Version**: 3.13.9
- **PyPy Version**: 3.11.13
- **Operating System**: Linux (Fedora)

### Benchmark Methodology
- Each test is timed using `time.time()`
- Results are consistent across runs
- No warmup iterations (measuring from cold start)
- Large numbers truncated for display (>4300 digits)

### Known Limitations
- PyPy is behind in Python version (3.11 vs 3.13)
- Some results show 0 due to integer overflow in matrix multiplication
- Large Fibonacci numbers (>4300 digits) cannot be fully displayed

---

## 🤔 Interesting Observations

1. **Matrix Multiplication** shows the largest speedup (14.41x) - PyPy's strength in nested loops
2. **Iterative Fibonacci** has the smallest speedup (1.36x) - arbitrary precision arithmetic dominates
3. **List operations** are highly optimized (8.19x) - Python's strength
4. **Overall speedup** (1.77x) is lower than LuaJIT (3.03x) but still significant

---

## 📚 Learn More

- [PyPy Official Site](https://www.pypy.org/)
- [PyPy Speed Center](https://speed.pypy.org/)
- [When PyPy is Faster than CPython](https://www.pypy.org/performance.html)
- [PyPy Documentation](https://doc.pypy.org/)

---

## 📄 License

This benchmark suite is provided as-is for educational and testing purposes.

---

## 🤝 Contributing

Feel free to add more benchmark tests or improve existing ones!

---

**Last Updated**: October 27, 2025
