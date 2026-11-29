"""Bit-accurate Python model of rtl/cic2.v (modular arithmetic, W bits) and the 10-bit output wrapper."""
import numpy as np

def cic2(bits, log2r=7):
    """bits: iterable of 0/1. Returns the list of dout words, one per R input bits (same timing as the RTL)."""
    R = 1 << log2r; W = 2 * log2r + 1; mask = (1 << W) - 1
    i1 = i2 = c1d = c2d = 0; out = []
    for n, b in enumerate(bits):
        i1 = (i1 + int(b)) & mask
        i2 = (i2 + i1) & mask
        if n % R == R - 1:
            c1 = (i2 - c1d) & mask; c2 = (c1 - c2d) & mask
            c1d, c2d = i2, c1
            out.append(c2)
    return out

def code10(w):
    return min(w >> 4, 1023)
