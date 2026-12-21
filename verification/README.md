# 有限域契约验证

- 实现提交 `c724abe5b517c6fb7298a53e82a676ba3a9f3323`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有界函数记忆化表，缓存确定性函数计算结果并统计命中/重算次数，超容量采用环形槽位覆盖避免无界增长。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 8 个，为假的有 8 个。
- 输入边界为容量 0..2、初始记忆键与输入参数 0..4 共 30 组记忆化求值。
- 契约文件 SHA-256 为 `63684a4b43cf74de8868443675c42e60da910e821d4c59a29c71e5a0df53f25b`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if m.cap <= 0 || m.cap > 8 {` 改为 `    if m.cap <= 0 || m.cap >= 8 {` 后，第 8 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
