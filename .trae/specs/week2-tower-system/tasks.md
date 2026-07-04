# 《防线崩解》- Week 2 塔系统实现计划

## [ ] Task 2.1: 塔配置资源系统
- **Priority**: high
- **Depends On**: Week 1基础架构
- **Description**: 
  - 创建TowerData资源类（名称、造价、伤害、射程、攻速、伤害类型、升级数据）
  - 创建UpgradeData资源类（等级、分支、属性变化、效果描述）
  - 创建6种塔的配置资源文件
- **Acceptance Criteria Addressed**: [AC-1]
- **Test Requirements**:
  - `programmatic` TR-2.1.1: 所有塔配置资源正确加载
  - `programmatic` TR-2.1.2: get_upgrade()方法正确返回升级数据
- **Notes**: 参考设计文档第四章的数值平衡表

## [ ] Task 2.2: 塔基类重构
- **Priority**: high
- **Depends On**: Task 2.1
- **Description**: 
  - 重构TowerBase基类，支持配置化数据
  - 实现升级系统：upgrade(branch)方法
  - 实现属性应用：apply_stats()方法
  - 添加升级分支状态管理
- **Acceptance Criteria Addressed**: [AC-2, AC-3]
- **Test Requirements**:
  - `programmatic` TR-2.2.1: 塔等级正确提升（1→2→3）
  - `programmatic` TR-2.2.2: 升级后属性正确应用
- **Notes**: 使用@export变量绑定配置资源

## [ ] Task 2.3: 6种基础塔实现
- **Priority**: high
- **Depends On**: Task 2.2
- **Description**: 
  - 箭塔：单体攻击，可暴击
  - 炮塔：范围爆炸，溅射伤害
  - 冰塔：减速30%，无直接伤害
  - 电塔：弹射3个目标
  - 毒塔：持续伤害，可叠加
  - 光塔：穿透直线，对重甲+50%
- **Acceptance Criteria Addressed**: [AC-1]
- **Test Requirements**:
  - `human-judgment` TR-2.3.1: 每种塔具有独特攻击方式和效果
  - `human-judgment` TR-2.3.2: 属性数值符合设计文档
- **Notes**: 箭塔在Week 1基础上完善

## [ ] Task 2.4: 升级分支实现
- **Priority**: high
- **Depends On**: Task 2.3
- **Description**: 
  - 每种塔实现3条升级分支（Lv.2和Lv.3效果）
  - 箭塔：狙击手/机枪塔/分裂箭
  - 炮塔：重炮/迫击炮/核弹
  - 冰塔：暴风雪/冰川/时间冻结
  - 电塔：特斯拉/磁暴/雷神
  - 毒塔：瘟疫/酸液/寄生
  - 光塔：激光/圣光/棱镜
- **Acceptance Criteria Addressed**: [AC-2, AC-3]
- **Test Requirements**:
  - `human-judgment` TR-2.4.1: 升级后塔具有分支独特效果
  - `human-judgment` TR-2.4.2: Lv.3效果比Lv.2更强大
- **Notes**: 升级效果通过修改塔属性或添加组件实现

## [ ] Task 2.5: 建造菜单UI
- **Priority**: high
- **Depends On**: Task 2.3
- **Description**: 
  - 实现底部建造栏：6种塔型按钮
  - 实现建造预览：射程范围显示、路线变化预览
  - 实现金币不足时按钮禁用
- **Acceptance Criteria Addressed**: [AC-7]
- **Test Requirements**:
  - `human-judgment` TR-2.5.1: 建造菜单显示所有6种塔
  - `human-judgment` TR-2.5.2: 悬停显示射程和路线预览
- **Notes**: 使用CanvasLayer实现UI

## [ ] Task 2.6: 塔信息面板
- **Priority**: high
- **Depends On**: Task 2.4
- **Description**: 
  - 点击塔显示信息面板：等级、属性、升级选项
  - 实现升级预览：悬停显示Lv.2/Lv.3效果
  - 实现升级按钮：选择分支进行升级
- **Acceptance Criteria Addressed**: [AC-2, AC-8]
- **Test Requirements**:
  - `human-judgment` TR-2.6.1: 面板显示塔当前属性
  - `human-judgment` TR-2.6.2: 升级预览显示效果描述
- **Notes**: 使用PopupMenu或自定义面板

## [ ] Task 2.7: 塔出售功能
- **Priority**: medium
- **Depends On**: Task 2.2
- **Description**: 
  - 实现出售按钮：返还70%总造价
  - 出售后触发路径重新计算
  - 更新经济系统
- **Acceptance Criteria Addressed**: [AC-4]
- **Test Requirements**:
  - `programmatic` TR-2.7.1: 出售返还70%总造价金币
  - `human-judgment` TR-2.7.2: 出售后路线重新计算
- **Notes**: 总造价 = 基础造价 + 升级花费

## [ ] Task 2.8: 塔移动功能
- **Priority**: medium
- **Depends On**: Task 2.2
- **Description**: 
  - 实现移动按钮：花费50%总造价
  - 拖拽或点击新位置移动塔
  - 每座塔每局限1次移动
- **Acceptance Criteria Addressed**: [AC-5]
- **Test Requirements**:
  - `programmatic` TR-2.8.1: 移动花费50%总造价
  - `human-judgment` TR-2.8.2: 塔成功移动到新位置
- **Notes**: 移动时需要验证新位置是否有效

## [ ] Task 2.9: 升级重置功能
- **Priority**: medium
- **Depends On**: Task 2.2
- **Description**: 
  - 实现重置按钮：花费80%总造价
  - 重置后塔等级回退到Lv.1
  - 保留塔位置，可重新选择分支
  - 每局限3次重置
- **Acceptance Criteria Addressed**: [AC-6]
- **Test Requirements**:
  - `programmatic` TR-2.9.1: 重置花费80%总造价
  - `human-judgment` TR-2.9.2: 重置后可重新选择分支
- **Notes**: 重置次数在GameManager中管理

## [ ] Task 2.10: 子弹系统完善
- **Priority**: medium
- **Depends On**: Task 2.3
- **Description**: 
  - 创建ProjectileBase基类
  - 实现不同类型子弹：Arrow、Cannonball、IceShard、Lightning、PoisonBlob、LightBeam
  - 实现子弹碰撞检测和伤害计算
- **Acceptance Criteria Addressed**: [AC-1]
- **Test Requirements**:
  - `human-judgment` TR-2.10.1: 每种子弹具有独特视觉效果
  - `human-judgment` TR-2.10.2: 子弹正确造成对应类型伤害
- **Notes**: 简单子弹使用Sprite2D而非RigidBody2D
