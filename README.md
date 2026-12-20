# k-science-autodiff

K1638 · 自动微分 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

前向模式对偶数（Dual Number）自动微分引擎，支持加减乘除与多项式/有理函数精确链式求导。

## 架构与安装

根门面 [`science_autodiff.k`](science_autodiff.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import science_autodiff;`：

```sh
k add kense-labs/k-science-autodiff --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](science_autodiff.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：算子类型 0..4、除零边界与自变量取值共 30 组状态，对照解析求导公式。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
