# k-test-tap

K0854 · 测试协议输出 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

TAP v13 测试协议流输出器，按 1..planned 严格单调递增序号生成 ok / not ok / # SKIP 协议行并拦截超额发射。

## 架构与安装

根门面 [`test_tap.k`](test_tap.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import test_tap;`：

```sh
k add kense-labs/k-test-tap --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](test_tap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：计划数、已发射计数、通过/跳过标志共 36 组协议发射验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
