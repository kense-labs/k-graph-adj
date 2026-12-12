# 有限域契约验证

- 实现提交 `88aeaca11fda53da4ec0aa531446dfcdf25ea004`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为最多 64 个整数节点的有向图，拒绝重复边，支持删除和广度优先可达性查询。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 16 个，为假的有 20 个。
- 输入边界为四节点的全部源目标含相邻越界，重复插入与删除。
- 契约文件 SHA-256 为 `d77cc45381f3bdfb0dd8c0678d9fbdd5237d102ac10fc982550f12e23e5a9621`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if g.n > 64 || a < 0 || b < 0 || a >= g.n || b >= g.n || g.edges[a][b] { return false; }` 改为 `    if g.n > 64 || a < 0 || b < 0 || a >= g.n || b + 1 >= g.n || g.edges[a][b] { return false; }` 后，第 10 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
