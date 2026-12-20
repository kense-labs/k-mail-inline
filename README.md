# k-mail-inline

K0535 · 内嵌资源关联 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RFC 2392 内嵌 MIME 资源 cid: 关联解析：规范化 Content-ID 尖括号并匹配 HTML 内嵌资源表与允许 MIME 白名单。

## 架构与安装

根门面 [`mail_inline.k`](mail_inline.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import mail_inline;`：

```sh
k add kense-labs/k-mail-inline --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](mail_inline.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：带 cid: 前缀引用、存在与缺失内嵌资源、安全图像 MIME 与高危脚本 MIME 拦截组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
