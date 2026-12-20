# k-collab-workspace

K1901 · 工作空间模型 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

协作工作空间打开与版本门禁，校验空间启用态、成员归属与客户端兼容版本下限，拒绝归档空间或过期客户端。

## 架构与安装

根门面 [`collab_workspace.k`](collab_workspace.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collab_workspace;`：

```sh
k add kense-labs/k-collab-workspace --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](collab_workspace.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：空间归档状态、成员权限与客户端版本共 16 组工作空间打开验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
