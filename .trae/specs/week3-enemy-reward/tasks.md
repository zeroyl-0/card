# 《防线崩解》- Week 3 敌人与奖励系统实现计划

## [ ] Task 3.1: 敌人配置资源系统
- **Priority**: high
- **Depends On**: Week 2基础架构
- **Description**: 
  - 创建EnemyData资源类（名称、生命、速度、护甲、特性、奖励）
  - 创建7种敌人的配置资源文件
  - 创建精英词缀配置
- **Acceptance Criteria Addressed**: [AC-1, AC-3]
- **Test Requirements**:
  - `programmatic` TR-3.1.1: 所有敌人配置资源正确加载
  - `programmatic` TR-3.1.2: 精英词缀配置可正确应用
- **Notes**: 参考设计文档第五章敌人系统数值

## [ ] Task 3.2: 敌人基类增强
- **Priority**: high
- **Depends On**: Task 3.1
- **Description**: 
  - 增强EnemyBase基类，支持护甲类型
  - 实现伤害计算：根据护甲和伤害类型
  - 实现状态效果系统：减速、中毒、冻结等
- **Acceptance Criteria Addressed**: [AC-2, AC-10]
- **Test Requirements**:
  - `programmatic` TR-3.2.1: 重甲敌人受到50%物理伤害，150%魔法伤害
  - `human-judgment` TR-3.2.2: 状态效果正确应用和持续
- **Notes**: 使用Dictionary存储状态效果

## [ ] Task 3.3: 7种敌人实现
- **Priority**: high
- **Depends On**: Task 3.2
- **Description**: 
  - 步行者：基础敌人
  - 冲刺者：高速直线冲锋，不绕路
  - 重甲兵：高生命高护甲，减伤50%
  - 飞行者：无视地形，直飞出口
  - 治疗者：每3秒恢复周围敌人20%生命
  - 分裂怪：死亡分裂为2个小怪
  - 隐身者：每5秒隐身2秒，塔无法锁定
- **Acceptance Criteria Addressed**: [AC-1, AC-7, AC-8, AC-9]
- **Test Requirements**:
  - `human-judgment` TR-3.3.1: 每种敌人具有独特行为
  - `human-judgment` TR-3.3.2: 飞行者无视地形障碍
- **Notes**: 飞行者使用独立路径计算

## [ ] Task 3.4: 精英敌人系统
- **Priority**: high
- **Depends On**: Task 3.3
- **Description**: 
  - 实现精英敌人生成：每5波出现1个
  - 实现随机词缀：狂暴、再生、护盾、召唤、自爆、分裂+
  - 精英敌人属性：生命3×普通敌人
- **Acceptance Criteria Addressed**: [AC-3]
- **Test Requirements**:
  - `human-judgment` TR-3.4.1: 精英敌人在第5波开始出现
  - `human-judgment` TR-3.4.2: 词缀效果正确触发
- **Notes**: 词缀通过组件或状态效果实现

## [ ] Task 3.5: 波次奖励系统
- **Priority**: high
- **Depends On**: Week 1 GameManager
- **Description**: 
  - 实现奖励阶段：战斗结束后弹出三选一面板
  - 实现奖励类型：全局Buff(40%)、新塔解锁(20%)、地形改造(20%)、经济奖励(15%)、稀有事件(5%)
  - 实现随机奖励生成：按概率生成三个选项
- **Acceptance Criteria Addressed**: [AC-4]
- **Test Requirements**:
  - `programmatic` TR-3.5.1: 奖励按概率正确生成
  - `human-judgment` TR-3.5.2: 三选一面板正确显示和交互
- **Notes**: 使用随机数生成器，可配置权重

## [ ] Task 3.6: 全局Buff系统
- **Priority**: high
- **Depends On**: Task 3.5
- **Description**: 
  - 创建BuffData资源类
  - 实现30种全局Buff：普通(攻速狂热、火力全开等)、稀有(连锁反应、元素共鸣等)、史诗(无限弹药、绝对零度等)、传说(核弹降临、时间停止等)
  - 实现Buff应用和移除逻辑
- **Acceptance Criteria Addressed**: [AC-5]
- **Test Requirements**:
  - `human-judgment` TR-3.6.1: Buff效果正确应用到所有塔
  - `human-judgment` TR-3.6.2: 稀有度不同的Buff视觉区分
- **Notes**: Buff通过信号或全局变量影响塔属性

## [ ] Task 3.7: 地形改造系统
- **Priority**: high
- **Depends On**: Week 1地图系统
- **Description**: 
  - 实现地形改造：沼泽、岩浆、高地、传送门、荆棘丛、水晶矿、风暴眼、神圣祭坛
  - 实现改造效果：减速、伤害、增益、传送等
  - 实现改造后地图数据更新
- **Acceptance Criteria Addressed**: [AC-6]
- **Test Requirements**:
  - `human-judgment` TR-3.7.1: 地形改造正确改变格子属性
  - `human-judgment` TR-3.7.2: 改造效果正确生效
- **Notes**: 地形改造影响TileMap数据

## [ ] Task 3.8: 状态效果组件
- **Priority**: medium
- **Depends On**: Task 3.2
- **Description**: 
  - 创建StatusEffectComponent组件
  - 实现减速效果：冰塔攻击触发
  - 实现中毒效果：毒塔攻击触发，持续掉血
  - 实现冻结效果：冰塔进阶效果
- **Acceptance Criteria Addressed**: [AC-10]
- **Test Requirements**:
  - `human-judgment` TR-3.8.1: 减速效果正确降低敌人速度
  - `human-judgment` TR-3.8.2: 中毒效果持续造成伤害
- **Notes**: 使用协程实现效果持续时间

## [ ] Task 3.9: 奖励面板UI
- **Priority**: medium
- **Depends On**: Task 3.5
- **Description**: 
  - 实现三选一奖励面板：显示三个奖励选项
  - 实现奖励预览：悬停显示效果描述
  - 实现选择确认：点击选择奖励并应用
- **Acceptance Criteria Addressed**: [AC-4]
- **Test Requirements**:
  - `human-judgment` TR-3.9.1: 奖励面板正确显示三个选项
  - `human-judgment` TR-3.9.2: 选择后奖励正确应用
- **Notes**: 使用PopupMenu或自定义面板

## [ ] Task 3.10: 波次数据扩展
- **Priority**: medium
- **Depends On**: Task 3.3
- **Description**: 
  - 扩展波次数据到15波
  - 实现波次难度递增：敌人数增加、类型混合
  - 实现动态难度调整：根据漏怪率微调
- **Acceptance Criteria Addressed**: [AC-1]
- **Test Requirements**:
  - `human-judgment` TR-3.10.1: 波次难度随波次递增
  - `human-judgment` TR-3.10.2: 动态难度调整生效
- **Notes**: 参考设计文档第六章波次与难度
