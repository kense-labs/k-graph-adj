# k-graph-adj

K 语言的邻接表结构库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

最多 64 个整数节点的有向图，拒绝重复边，支持删除和广度优先可达性查询。

## 使用

```k
import graph_adj from "kense-labs/k-graph-adj@main";
```

[实际接口](graph_adj.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为四节点的全部源目标含相邻越界，重复插入与删除。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
