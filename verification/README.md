# 有限域契约验证

- 实现提交 `88ff6710a57d24b39a0b335b6fb09a4cb8a2358f`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为向量化列筛选内核，支持 EQ/GT/GE/LT 比较并遵循 SQL 三值逻辑（NULL 行永不满足条件），返回命中掩码与计数。
- [独立判据及枚举](model.k) 生成 40 个观察值，期望为真的有 32 个，为假的有 8 个。
- 输入边界为比较符 0..4、有效位图 0..7 与阈值 1..2 共 40 组向量筛选。
- 契约文件 SHA-256 为 `c70b0c4b0c34e9949c3546dfc5418b9263261dd5291eb90524114836541f2929`。

## 结果

```text
states: 79 generated, 40 distinct, 0 left on queue, depth 2
actions (times enabled): Done=39 Evaluate=39
VERDICT: PASS
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if valid && column_filter_core::cmp_val(op, vals[i], rhs) {` 改为 `        if column_filter_core::cmp_val(op, vals[i], rhs) {` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
