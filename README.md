# k-digest-adler

K0308 · 滚动和校验 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.rfc-editor.org/rfc/rfc1950 实现 Adler-32，支持增量更新、按右侧字节数合并两段校验和，以及已知移出和移入字节的定长窗口滚动。拒绝未知算法名、负长度与非法校验分量。调用者提供的窗口与字节对应关系不做追溯。

## 使用与验证

在消费项目运行 `k add kense-labs/k-digest-adler` 和 `k lock`，然后在源码中使用 `import digest_adler;`。

[实现](digest_adler.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

长度 1–16、三种旧字节、三种新字节和有效或非法长度。用加权和独立计算滑动结果及合并值，检查失败不改写。另测空输入、abc、Wikipedia、跨模数边界的 66560 字节分段输入与 zlib 固定向量。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
