#!/usr/bin/env python3
"""
Benchmark script to test Python vs PyPy performance
This script performs various compute-intensive operations
"""

import time
import sys
import math


def fibonacci(n):
    """Recursive fibonacci - tests function call overhead"""
    if n <= 1:
        return n
    return fibonacci(n - 1) + fibonacci(n - 2)


def iterative_fibonacci(n):
    """Iterative fibonacci - tests loop performance"""
    if n <= 1:
        return n
    a, b = 0, 1
    for _ in range(2, n + 1):
        a, b = b, a + b
    return b


def matrix_multiplication(size):
    """Matrix multiplication - tests numerical computation and array access"""
    # Initialize matrices
    a = [[i + j for j in range(size)] for i in range(size)]
    b = [[i * j for j in range(size)] for i in range(size)]
    c = [[0 for _ in range(size)] for _ in range(size)]
    
    # Multiply matrices
    for i in range(size):
        for j in range(size):
            for k in range(size):
                c[i][j] += a[i][k] * b[k][j]
    
    return c[0][0]


def prime_sieve(n):
    """Sieve of Eratosthenes - tests algorithmic complexity"""
    is_prime = [True] * (n + 1)
    is_prime[0] = is_prime[1] = False
    
    for i in range(2, int(math.sqrt(n)) + 1):
        if is_prime[i]:
            for j in range(i * i, n + 1, i):
                is_prime[j] = False
    
    count = sum(is_prime)
    return count


def numerical_integration(n):
    """Numerical integration - tests floating-point math operations"""
    total = 0.0
    dx = 1.0 / n
    
    for i in range(n):
        x = i * dx
        total += math.sin(x) * math.cos(x) * math.exp(-x)
    
    return total * dx


def string_operations(iterations):
    """String operations - tests string concatenation"""
    result = 0
    
    for i in range(iterations):
        s = "test" + str(i)
        result += len(s)
    
    return result


def list_operations(size):
    """List operations - tests list creation, manipulation, and sorting"""
    # Create list
    lst = [i * 2 for i in range(size)]
    
    # Sum all elements
    total = sum(lst)
    
    # Sort list in reverse
    lst.sort(reverse=True)
    
    return total


def dictionary_operations(size):
    """Dictionary operations - tests hash table performance"""
    # Create dictionary
    d = {i: i * 2 for i in range(size)}
    
    # Access and sum values
    total = 0
    for i in range(size):
        total += d[i]
    
    # Update values
    for i in range(size):
        d[i] = d[i] + 1
    
    return total


def benchmark(name, func, *args):
    """Run a benchmark and return the elapsed time"""
    start_time = time.time()
    result = func(*args)
    end_time = time.time()
    elapsed = end_time - start_time
    
    # Handle very large numbers by truncating the string representation
    try:
        result_str = str(result)
        if len(result_str) > 50:
            result_str = result_str[:20] + "..." + result_str[-20:] + f" ({len(result_str)} digits)"
    except (ValueError, OverflowError):
        result_str = f"<large number with >4300 digits>"
    
    print(f"{name:<35}: {elapsed:.6f} seconds (result: {result_str})")
    return elapsed


def get_python_info():
    """Get Python implementation information"""
    implementation = sys.implementation.name
    version = sys.version.split()[0]
    
    if implementation == 'pypy':
        return f"PyPy {version}", "ENABLED (PyPy JIT)"
    else:
        return f"CPython {version}", "DISABLED (Standard Python)"


def main():
    """Main benchmark suite"""
    print("=" * 70)
    print("Python Performance Benchmark")
    print("=" * 70)
    
    python_version, jit_status = get_python_info()
    print(f"Python Version: {python_version}")
    print(f"JIT Status: {jit_status}")
    print("=" * 70)
    print()
    
    total_time = 0.0
    
    print("1. Recursive Fibonacci (n=35)")
    total_time += benchmark("Recursive Fibonacci", fibonacci, 35)
    print()
    
    print("2. Iterative Fibonacci (n=1000000)")
    total_time += benchmark("Iterative Fibonacci", iterative_fibonacci, 1000000)
    print()
    
    print("3. Matrix Multiplication (200x200)")
    total_time += benchmark("Matrix Multiplication", matrix_multiplication, 200)
    print()
    
    print("4. Prime Sieve (n=1000000)")
    total_time += benchmark("Prime Sieve", prime_sieve, 1000000)
    print()
    
    print("5. Numerical Integration (n=10000000)")
    total_time += benchmark("Numerical Integration", numerical_integration, 10000000)
    print()
    
    print("6. String Operations (n=100000)")
    total_time += benchmark("String Operations", string_operations, 100000)
    print()
    
    print("7. List Operations (n=1000000)")
    total_time += benchmark("List Operations", list_operations, 1000000)
    print()
    
    print("8. Dictionary Operations (n=1000000)")
    total_time += benchmark("Dictionary Operations", dictionary_operations, 1000000)
    print()
    
    print("=" * 70)
    print(f"TOTAL TIME: {total_time:.6f} seconds")
    print("=" * 70)


if __name__ == "__main__":
    main()
