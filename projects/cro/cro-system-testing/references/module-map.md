# CRO Module Map

This reference records the currently known CRO web system structure from user-provided screenshots. Update it when the user provides new screenshots, menus, requirements, or account-role behavior.

## 1. 采样信息 / 信息录入

Path observed: `采样信息 / 信息录入`.

Tabs:

- 单个录入
- 批量录入
- 批量导入

Single-entry controls:

- 样本条码 input with scan placeholder
- 保存至草稿
- 提交

Required/important form fields:

- 项目编号
- 方案号
- 申请单, with 上传单据
- 送检医院
- 中心编号
- 受试者号
- 随机号
- 姓名缩写
- 出生日期
- 采集时间
- 性别
- 年龄
- 访视期
- 样本类型
- 送检备注

Related panels:

- 检测项目 table: checkbox, #, 仪器代号, 项目名称, 检测项目代号
- 申请单 panel with delete action

Submenus observed:

- 信息录入
- 录入记录
- 变更记录
- 信息审核
- 批量审核
- 审核记录
- 异常交接
- 推送记录
- 催办通知

Testing focus:

- Required-field validation and clinical identifier consistency.
- Barcode scanning/manual input behavior and duplicate barcode handling.
- Draft vs submit status and editability.
- Upload application form restrictions, preview/delete behavior.
- Detection item association and empty/invalid selection.
- Batch import template validation, partial success, and error feedback.

## 2. 项目管理 / 研究项目

Path observed: `项目管理 / 研究项目`.

Filters:

- 项目编号
- 方案号
- 状态
- 是否封库
- 是否设置
- 项目经理
- 启动日期
- 是否结束送样

Buttons:

- 查询
- 新增
- 显示完整信息 toggle

Table fields:

- 方案号
- 申办方
- 项目编号
- 项目经理
- 危急值邮箱
- 超阈值邮箱
- 启动日期
- 是否结束送样
- 结束日期
- 是否设置
- 结算模式
- 操作: 编辑, 封库, more menu

Submenus observed:

- 研究项目
- 研究中心
- 必填设置
- 访视期
- 项目设置
- 虚拟分拣设置
- 报告单模板
- 超阈值设置
- 预警发送记录查询
- 合同管理
- 组套管理

Testing focus:

- Project creation/edit required fields, date constraints, project number uniqueness.
- 封库 behavior and its effect on downstream sample entry, logistics, reports, and billing.
- Whether `是否设置` gates downstream workflows.
- Email masking and notification-recipient validation.
- Query filters, pagination, horizontal scrolling, and operation permissions.

## 3. 账单管理 / 费用分类

Path observed: `账单管理 / 费用分类`.

Filters:

- 费用分类
- 状态
- 创建时间

Buttons:

- 查询
- 新增

Table fields:

- 费用分类
- 状态
- 排序
- 创建人
- 创建时间
- 操作: 编辑

Known categories:

- 验证费用
- 项目管理费用
- 检测费用
- 耗材费用
- 物流费用
- 样本管理
- 档案管理
- 人工管理费用
- 测试

Submenus observed:

- 费用分类
- 服务名称
- 开票信息
- 锦测账户
- 结算设置记录
- 结算设置
- 账单结算
- 发票跟踪表
- 发票回款明细
- 账单汇总

Testing focus:

- Enable/disable status effects on service configuration and settlement.
- Sorting validation and duplicate sort values.
- Category edit permissions and auditability.
- Billing aggregation consistency with project, logistics, sample, and consumable data.

## 4. 物流预约 / 订单管理

Path observed: `物流预约 / 订单管理`.

Tabs/status filters:

- 全部
- 草稿箱
- 已提交
- 已分派
- 派件中
- 已签收
- 异常订单

Filters:

- 项目编号
- 研究中心
- 时间类型
- 时间范围
- 运输条件
- 物流单号
- 订单编号
- 样本条码
- 分类
- 特别关注

Buttons:

- 查询
- 导出物流账单
- 导出耗材物流单
- 导出列表
- 新建订单
- 新建耗材单
- 导入超重
- 导入取消
- 导入专人或专车

Alert:

- Shows pending `申请取消` order count and asks user to process.

Table fields:

- 订单编号
- 订单状态
- 分类
- 项目编号
- 特别关注
- 研究中心
- 中心编号
- 预约取件时间
- 运输条件
- 取件地址
- 收件人/phone fields may be masked
- 操作: 查看, 物流动态, 签收, more menu

Submenus observed:

- 订单管理
- 未预报物流
- 锦测地址
- 箱型管理
- 物流单价
- 物流账单
- 系统城市名
- 返寄订单

Testing focus:

- Order status transitions and permission by role.
- Sample order vs consumable order differences.
- Cancel request handling and abnormal order handling.
- Logistics dynamic tracking, signing, and export consistency.
- Address masking, required fields, cold-chain condition values, and special attention tags.
- Large data pagination and query performance.

## 5. 样本管理 / 虚拟分拣

Path observed: `样本管理 / 虚拟分拣`.

Search:

- 样本条码

Panels:

- 受试者信息
- 检测项目
- 虚拟分拣

受试者信息 fields:

- 样本条码
- 项目编号
- 方案号
- 送检医院
- 中心编号
- 访视期
- 受试者号
- 随机号
- 姓名缩写
- 性别
- 出生日期
- 样本类型
- 采集时间
- 样本性状
- 接收时间

检测项目 table:

- 项目名称
- 仪器代号
- 检测项目代号
- 系统码

虚拟分拣 table:

- 样本条码
- 分拣人
- 分拣时间
- 专业组
- 检测项目
- 操作

Submenus observed:

- 分拣分组
- 未虚拟分拣(0)
- 无需分拣
- 虚拟分拣
- 未交接样本(8407)
- 样本交接
- 未入库样本(22)
- 样本入库
- 玻片入库
- 样本出库
- 状态查询
- 并管分拆配置

Testing focus:

- Searching by barcode and loading subject/sample/detection data.
- Split allocation rules, repeat allocation prevention, and history records.
- Counts in submenu badges matching underlying data.
- Handover, receipt, storage, and outbound lifecycle traceability.

## 6. 样本库管理 / CRO样本库信息

Path observed: `样本库管理 / CRO样本库信息`.

Filters:

- 固定资产类型, observed value 冰箱
- 受试者号
- 项目编号
- 样本状态
- 样本类型
- 冻存盒 range
- 样本条码 range
- 固定资产编号 range
- 入库日期

Buttons:

- 查询

Visualization:

- Freezer/card grid with asset IDs, doors, temperatures, box/layer occupancy.
- Color legend: green empty, yellow occupied, red full, red dot double occupancy/system occupied.
- Shows usage and remaining percentage bars.

Submenus observed:

- 样本库信息
- GH样本库信息
- 冰箱管理
- GH冰箱管理
- 冻存盒管理
- 玻片柜管理
- 样本定位

Testing focus:

- Occupancy calculation and color status accuracy.
- Filter correctness across project/sample/status/date/type ranges.
- Freezer, door, shelf, and box hierarchy consistency.
- Sample positioning traceability and double-occupancy handling.
- Visual correctness at different viewport sizes and scroll positions.

## 7. 报告单 / 报告单查询

Path observed: `报告单 / 报告单查询`.

Filters:

- 项目编号
- 研究中心
- 访视期
- 检测项目
- 方案号
- 受试者号
- 随机号
- 样本条码
- 采样日期

Buttons:

- 查询
- 预览
- 导出至EXCEL
- 导出至EXCEL-非盲
- PDF报告下载
- 隐藏报告

Table fields:

- 方案号
- 访视期
- 受试者号
- 随机号
- 样本条码
- 姓名缩写
- 性别
- 采样日期
- 年龄
- 报告时间
- 操作

Submenus observed:

- 报告单查询
- 报告单电子签名
- GH报告签名
- CRO签名任务
- GH签名任务
- 日志查询
- 已隐藏报告单
- 反审记录
- 申请加做
- 申请复查
- 变更加签人
- NGS上传报告
- 月经出血量报告
- cro实验室签名

Testing focus:

- Blind/non-blind export permission and data exposure.
- PDF download, preview, hide/unhide, signature tasks, and audit logs.
- Report query filters and empty-result behavior.
- Add/recheck/reverse-review workflows and signer changes.

## 8. 耗材管理 / 耗材订单

Path observed: `耗材管理 / 耗材订单`.

Tabs/status filters:

- 全部
- 草稿箱
- 待审核
- 已提交
- 包装中
- 配送中
- 已签收
- 异常订单

Filters:

- 项目编号
- 研究中心
- 快递单号
- 订单编号
- 订单状态
- 时间类型
- 时间范围

Buttons:

- 查询
- 新建订单
- 耗材物流账单
- 导出列表
- 导出签收单据

Table fields:

- 订单编号
- 订单状态
- 项目编号
- 中心编号
- 研究中心
- 方案号
- 快递单号
- 收件地址
- 收件人
- 收件人电话
- 实际配送时间
- 操作: 详情, 物流动态

Submenus observed:

- 耗材字典
- 耗材管理
- 耗材包管理
- 耗材订单
- 条形码记录

Testing focus:

- Consumable order lifecycle, review, package, delivery, signing.
- Logistics tracking and receipt document export.
- Address/phone masking and permission.
- Dictionary/package dependencies when creating orders.

## Cross-Module Business Flow

Likely end-to-end test path:

1. Create/configure project and centers.
2. Configure visit periods, required fields, report templates, thresholds, contracts, and billing settings.
3. Enter or import sampling information with barcode and application form.
4. Create logistics reservation for sample pickup or consumable delivery.
5. Track logistics and sign/receive orders.
6. Receive, hand over, virtually split, and store samples.
7. Query storage location/occupancy in sample-bank.
8. Generate/query/sign/download reports.
9. Aggregate logistics/sample/testing/consumable fees into bills and settlement.

## Common Defect Categories

- Validation missing or inconsistent between single entry and batch import.
- Status transition permits invalid operations.
- Query filters ignored, sticky, or mismatched with table results.
- Export content differs from table/filter scope.
- Masked sensitive data becomes visible in export, preview, tooltip, or logs.
- Badge counts differ from actual list counts.
- Role without permission sees action buttons or can invoke backend action.
- Horizontal table columns misalign after scrolling.
- Empty state shown while stale previous data remains in another panel.
- Date range boundary errors, especially collection, pickup, report, storage, and creation dates.
