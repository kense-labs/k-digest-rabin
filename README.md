# k-digest-rabin

K0315 · 内容分块指纹 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

内容定义分块 (CDC) Rabin 滚动多项式指纹切分器，严格保障每块长度落于 [min_sz, max_sz]（末块 <= max_sz）且总字节守恒。

## 架构与安装

根门面 [`digest_rabin.k`](digest_rabin.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import digest_rabin;`：

```sh
k add kense-labs/k-digest-rabin --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](digest_rabin.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖不同 min_sz/max_sz 参数（含非法 min > max）与掩码阈值共 32 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
