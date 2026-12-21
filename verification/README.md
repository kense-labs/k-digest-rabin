# 有限域契约验证

- 实现提交 `1065ed559ba8dfcdcdeef79a196465ad7cd413e6`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为内容定义分块 (CDC) Rabin 滚动多项式指纹切分器，严格保障每块长度落于 [min_sz, max_sz]（末块 <= max_sz）且总字节守恒。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 10 个，为假的有 22 个。
- 输入边界为覆盖不同 min_sz/max_sz 参数（含非法 min > max）与掩码阈值共 32 组样本。
- 契约文件 SHA-256 为 `2cefcda802448d4c28199f41cba2e4c1caecac9f99611cebf394ea15ecd15ff3`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if min_sz <= 0 || max_sz < min_sz || mask == 0 {` 改为 `if min_sz <= 0 || max_sz < min_sz - 10 || mask == 0 {` 后，第 8 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
