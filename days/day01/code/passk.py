"""Day 01 练习：pass@k / pass^k 估计式（仅标准库）。

估计式来源：
- pass@k : 1 - C(n-c, k) / C(n, k)   （HumanEval, arXiv:2107.03374）
- pass^k : C(c, k) / C(n, k)         （tau-bench, arXiv:2406.12045）
n = 同一题独立运行次数，c = 其中成功次数，k = 取前 k 次。
"""
from math import comb


def pass_at_k(n: int, c: int, k: int) -> float:
    return 1 - comb(n - c, k) / comb(n, k)


def pass_hat_k(n: int, c: int, k: int) -> float:
    return comb(c, k) / comb(n, k)


def close(a: float, b: float, tol: float = 1e-9) -> bool:
    return abs(a - b) <= tol


# 1) 单次成功率 p，k=3（按每次独立理解）
for p in (0.8, 0.3, 0.6):
    print(f"p={p:.0%} k=3  pass@3={1 - (1 - p) ** 3:.1%}  pass^3={p ** 3:.1%}")

# 2) 原文例子：p=0.75，k=3
p = 0.75
print(f"p=75% k=3  pass@3={1 - (1 - p) ** 3:.3%}  pass^3={p ** 3:.3%}")

# 3) 10 题 × 3 次：6 题全对、3 题对一次、1 题全错
tasks = [3] * 6 + [1] * 3 + [0]
n, k = 3, 3
trial_rate = sum(tasks) / (len(tasks) * n)
avg_pass_at_k = sum(pass_at_k(n, c, k) for c in tasks) / len(tasks)
avg_pass_hat_k = sum(pass_hat_k(n, c, k) for c in tasks) / len(tasks)
print(f"10x3: trial={trial_rate:.0%} pass@3={avg_pass_at_k:.0%} pass^3={avg_pass_hat_k:.0%}")

# 4) 组合数练习：n=5、c=3、k=2
print(f"n=5 c=3 k=2  pass@2={pass_at_k(5, 3, 2):.0%}  pass^2={pass_hat_k(5, 3, 2):.0%}")

# 手算校验
assert close(1 - (1 - 0.8) ** 3, 0.992)
assert close(0.8 ** 3, 0.512)
assert close(1 - (1 - 0.3) ** 3, 0.657)
assert close(0.3 ** 3, 0.027)
assert close(1 - (1 - 0.6) ** 3, 0.936)
assert close(0.6 ** 3, 0.216)
assert close(1 - (1 - 0.75) ** 3, 0.984375)
assert close(0.75 ** 3, 0.421875)
assert close(trial_rate, 0.7)
assert close(avg_pass_at_k, 0.9)
assert close(avg_pass_hat_k, 0.6)
assert close(pass_at_k(5, 3, 2), 0.9)
assert close(pass_hat_k(5, 3, 2), 0.3)

print("OK: all assertions passed")
