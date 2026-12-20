# 有限域契约验证

- 实现提交 `27035cfb8dbc15da3cfb14d34581e626a9eee2ba`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为RFC 2392 内嵌 MIME 资源 cid: 关联解析：规范化 Content-ID 尖括号并匹配 HTML 内嵌资源表与允许 MIME 白名单。
- [独立判据及枚举](model.k) 生成 7 个观察值，期望为真的有 3 个，为假的有 4 个。
- 输入边界为带 cid: 前缀引用、存在与缺失内嵌资源、安全图像 MIME 与高危脚本 MIME 拦截组合。
- 契约文件 SHA-256 为 `be45196c5ce5559fc2e654ad136d10214143cc79d01f9a4762644cfe75f7a332`。

## 结果

```text
states: 13 generated, 7 distinct, 0 left on queue, depth 2
actions (times enabled): Done=6 Evaluate=6
VERDICT: PASS
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `!core::safe_inline_mime(mime)` 改为 `core::safe_inline_mime(mime)` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
