# Procurator 论文复现实验

本仓库记录《Towards Efficient Verification of Distributed In-Network Computing Programs》（ACM SIGCOMM 2026）的服务器复现实验。论文 DOI 为 [10.1145/3789240.3829122](https://doi.org/10.1145/3789240.3829122)。

## 实验数据和结果

| 文件 | 内容 |
| --- | --- |
| [核心用例结果](results/core28/runs.csv) | 28 个用例在启用和禁用切片时的 56 次求解及校验状态 |
| [核心编译与运行时间](results/core28/compile_runtime.md) | 逐项运行、编译和回绕阶段计时 |
| [回绕结果](results/core28/wraparound-runs.csv) | 4 个回绕用例的 8 次验证 |
| [Table 2 对照](results/table2/comparison.csv) | 本机与作者归档的判定及计时 |
| [Table 2 配置明细](results/table2/variant-runs.csv) | 切片、回绕加速、超时与独立复核的状态 |
| [X2 用时对照](results/x2/comparison.csv) | 本机 8.12×，作者归档 9.14× |
| [X1 独立安全复核](results/x1-safety/) | 正向检查为 `SAFE`，可达性对照触发断言 |
| [作者 Table 2 计时数据](data/author-table2-runs.csv) | 用于对照的归档值 |

56 次核心求解均得到预期判定，回绕证书通过校验。Table 2 的 N1、N2、X2、X3 的判定与作者归档一致。X1 的 P4TV 主实验返回 `UNKNOWN`，独立安全复核得到 `SAFE`。N3 的 P4TV 主实验和备用安全检查缺少完整的公开运行材料，明细保留了归档状态和本机运行状态。P4TV 与 Procurator 的表项模型和步数边界存在差异，因此本机用时比适用于记录中的具体配置。

## 源码和运行环境

- [code/](code/) 包含在 AutoDL 上使用的环境搭建、工具构建、Table 2 运行、X1 模型转换、结果整理脚本及兼容性补丁。
- [data/upstream-sources.tsv](data/upstream-sources.tsv) 固定了上游源码与实验规格的提交。使用相应提交获取上游代码和输入。[实验输入校验](data/program-sha256.txt)记录了本机使用的四份 P4 输入。
- 运行脚本沿用服务器布局。Ubuntu 24.04 用户环境内，Procurator 检出目录为 `/procurator`，P4TV 和 Table 2 工作目录为 `/p4tv-table2`。启动环境、P4TV 的 Java 11 和 Procurator 的 Java 21 配置记录在 `code/` 中。历史规格目录布局见 [Table 2 运行说明](results/table2/run-notes.txt)。

公开版以结构化判定、计时、命令和校验摘要作为实验记录。`variant-runs.csv` 的 `local_log` 列以 AutoDL 的 `table2/results/` 为基准。原始反例轨迹和完整求解器日志保存在 AutoDL 数据盘，上游源码由各自的仓库发布。
