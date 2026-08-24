#!/usr/bin/env python3
"""Small dependency-free INT8 matrix-multiplication reference model."""

def matmul_int8(a, b):
    assert a and b and len(a[0]) == len(b)
    return [[sum(a[i][k] * b[k][j] for k in range(len(b)))
             for j in range(len(b[0]))] for i in range(len(a))]

if __name__ == "__main__":
    a = [[1, -2], [3, 4]]
    b = [[5, 6], [-7, 8]]
    result = matmul_int8(a, b)
    expected = [[19, -10], [-13, 50]]
    assert result == expected, (result, expected)
    print("INT8 matmul golden model PASS:", result)
