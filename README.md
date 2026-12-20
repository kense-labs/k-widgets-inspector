# k-widgets-inspector

K1240 · 属性检查器 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

属性检查器字段校验与更新引擎，按属性类型（布尔/整数/枚举）约束值域并拦截只读属性编辑。

## 架构与安装

根门面 [`widgets_inspector.k`](widgets_inspector.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import widgets_inspector;`：

```sh
k add kense-labs/k-widgets-inspector --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](widgets_inspector.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：属性类型、只读标记、范围边界与目标值组合共 48 组属性检查验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
