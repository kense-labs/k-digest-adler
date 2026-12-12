# 有限域契约验证

- 实现提交 `e192219283ba3238b578c2b85dc69b8259903a78`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 https://www.rfc-editor.org/rfc/rfc1950 实现 Adler-32，支持增量更新、按右侧字节数合并两段校验和，以及已知移出和移入字节的定长窗口滚动。拒绝未知算法名、负长度与非法校验分量。调用者提供的窗口与字节对应关系不做追溯。
- [独立判据及枚举](model.k) 生成 288 个观察值，期望为真的有 144 个，为假的有 144 个。
- 输入边界为长度 1–16、三种旧字节、三种新字节和有效或非法长度。用加权和独立计算滑动结果及合并值，检查失败不改写。另测空输入、abc、Wikipedia、跨模数边界的 66560 字节分段输入与 zlib 固定向量。
- 契约文件 SHA-256 为 `fa0a1edd49ad034501343433a8dbe3e8559ed6cc5efdc75c4cb08b91d3db583e`。

## 结果

```text
states: 575 generated, 288 distinct, 0 left on queue, depth 2
actions (times enabled): Done=287 Evaluate=287
VERDICT: PASS
states: 577 generated, 289 distinct, 0 left on queue, depth 2
actions (times enabled): Done=288 Evaluate=288
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `* old + a - 1` 改为 `* old + a + 1` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
