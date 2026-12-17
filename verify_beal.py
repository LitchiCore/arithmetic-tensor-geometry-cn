# SPDX-FileCopyrightText: 2026 LitchiCore
# SPDX-License-Identifier: MIT
"""复算《算术张量几何》第 22.4 节表 22-1。只检验给定上界内的和与差。"""
import argparse
from math import gcd

import numpy as np


def powers_below(bound, exponent):
    """依次列出固定指数的正整数幂。用整数乘方判断严格上界。"""
    base = 1
    while (power := base**exponent) < bound:
        yield power
        base += 1


def count_pairs(bound):
    if not 2 <= bound <= 2**57:
        raise ValueError("复算范围为 2 到 2^57。")
    # 底数为 1 时单独处理。其余底数至少是 2。
    high = {1}
    for exponent in range(4, (bound - 1).bit_length()):
        high.update(powers_below(bound, exponent))
    all_powers = high.union(powers_below(bound, 3))
    s = np.array(sorted(high), dtype=np.int64)
    # 2N 大于所有可能的和，也不会溢出。它保证二分查找得到的下标有效。
    v = np.array(sorted(all_powers) + [2 * bound], dtype=np.int64)
    hits = []
    for operation in (np.add, np.subtract):
        total = coprime = 0
        for i, u in enumerate(s):
            larger = s[i:]  # v >= u，允许相等
            values = operation(larger, u)
            positions = v.searchsorted(values)
            matches = np.flatnonzero(v[positions] == values)
            total += len(matches)
            coprime += sum(gcd(int(u), int(larger[j])) == 1 for j in matches)
        hits.append((total, coprime))
    return len(s), len(all_powers), len(s) * (len(s) + 1) // 2, *hits


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--small", action="store_true", help="仅计算书中 N=100 的例子")
    limit = 100 if parser.parse_args().small else 2**57
    result = count_pairs(limit)
    print(f"N = {limit}, |S| = {result[0]}, |V| = {result[1]}, 数对 = {result[2]}")
    for operation, (hits, coprime) in zip(("和", "差"), result[3:]):
        print(f"{operation}在 V 中有 {hits} 对，其中互素 {coprime} 对。")
    if limit == 2**57 and result != (23299, 546773, 271433350, (167, 0), (258, 0)):
        raise SystemExit("与表 22-1 或正文的计数不符。")
