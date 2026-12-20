# k-column-filter

K0728 · 向量化筛选 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

向量化列筛选内核，支持 EQ/GT/GE/LT 比较并遵循 SQL 三值逻辑（NULL 行永不满足条件），返回命中掩码与计数。

## 架构与安装

根门面 [`column_filter.k`](column_filter.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import column_filter;`：

```sh
k add kense-labs/k-column-filter --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](column_filter.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：比较符 0..4、有效位图 0..7 与阈值 1..2 共 40 组向量筛选。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
