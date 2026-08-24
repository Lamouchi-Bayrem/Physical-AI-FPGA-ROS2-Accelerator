#!/usr/bin/env python3
"""Sobel reference for a single 3x3 grayscale window."""
def sobel(window):
    gx = -window[0][0] + window[0][2] - 2*window[1][0] + 2*window[1][2] - window[2][0] + window[2][2]
    gy =  window[0][0] + 2*window[0][1] + window[0][2] - window[2][0] - 2*window[2][1] - window[2][2]
    return min(255, abs(gx) + abs(gy))

if __name__ == "__main__":
    value = sobel([[0,0,255],[0,0,255],[0,0,255]])
    assert value == 255
    print("Sobel golden model PASS:", value)
