# k-mail-sendmail

K0537 · 本地投递接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

本地 MTA sendmail 投递校验：验证发件人与收件人信封地址（防注入与命令行选项 `-` 注入）、收件人数及邮件体积上限。

## 架构与安装

根门面 [`mail_sendmail.k`](mail_sendmail.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import mail_sendmail;`：

```sh
k add kense-labs/k-mail-sendmail --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](mail_sendmail.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法信封、选项注入 `-f`、CRLF 注入、收件人数量与最大邮件体积组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
