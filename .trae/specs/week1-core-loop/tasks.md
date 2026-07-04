# 《防线崩解》- Week 1 核心循环实现计划

## [ ] Task 1.1: 项目结构搭建
- **Priority**: high
- **Depends On**: None
- **Description**: 
  - 创建目录结构：autoload/, scenes/, resources/, scripts/
  - 创建核心Autoload单例：GameManager, WaveManager, EconomyManager, PathManager
  - 设置Godot项目配置
- **Acceptance Criteria Addressed**: [AC-1, AC-6]
- **Test Requirements**:
  - `programmatic` TR-1.1.1: 所有目录和文件正确创建
  - `programmatic` TR-1.1.2: Autoload单例在Project Settings中正确注册
- **Notes**: 参考设计文档第三章系统架构

## [ ] Task 1.2: 地图系统实现
- **Priority**: high
- **Depends On**: Task 1.1
- **Description**: 
  - 创建TileMap场景和地图生成逻辑
  - 实现随机地图生成：入口、出口、路径、平地、障碍
  - 实现基础格子类型：平地、路径、入口、出口、障碍、水域
- **Acceptance Criteria Addressed**: [AC-1]
- **Test Requirements**:
  - `human-judgment` TR-1.2.1: 地图包含入口和出口，距离≥15格
  - `human-judgment` TR-1.2.2: 存在至少2条可行路线
  - `human-judgment` TR-1.2.3: 可建造区域≥40%
- **Notes**: 使用AStarGrid2D验证路径可行性

## [ ] Task 1.3: 路径计算系统
- **Priority**: high
- **Depends On**: Task 1.2
- **Description**: 
  - 实现PathManager，使用AStarGrid2D计算最短路径
  - 建塔时标记格子为障碍，触发路径重新计算
  - 提供路径更新信号，通知敌人更新路线
- **Acceptance Criteria Addressed**: [AC-5]
- **Test Requirements**:
  - `programmatic` TR-1.3.1: 建塔后路径重新计算时间<100ms
  - `human-judgment` TR-1.3.2: 敌人正确跟随新路径
- **Notes**: 仅在建塔/出售时重新计算，避免性能问题

## [ ] Task 1.4: 箭塔系统实现
- **Priority**: high
- **Depends On**: Task 1.1
- **Description**: 
  - 创建塔基类TowerBase
  - 实现箭塔TowerArrow：攻击范围、目标选择、箭矢发射
  - 实现建造逻辑：点击空地→选择塔型→确认建造
- **Acceptance Criteria Addressed**: [AC-2, AC-3]
- **Test Requirements**:
  - `programmatic` TR-1.4.1: 建造箭塔消耗50金币
  - `human-judgment` TR-1.4.2: 箭塔自动攻击范围内敌人
- **Notes**: 使用Area2D检测敌人进入范围

## [ ] Task 1.5: 敌人系统实现
- **Priority**: high
- **Depends On**: Task 1.3
- **Description**: 
  - 创建敌人基类EnemyBase
  - 实现步行者EnemyWalker：移动、血量、死亡
  - 实现敌人跟随路径移动逻辑
- **Acceptance Criteria Addressed**: [AC-4]
- **Test Requirements**:
  - `human-judgment` TR-1.5.1: 敌人从入口生成并沿路径移动
  - `human-judgment` TR-1.5.2: 敌人被击杀后消失并给予金币奖励
- **Notes**: 使用PathFollow2D实现路径跟随

## [ ] Task 1.6: 波次生成系统
- **Priority**: high
- **Depends On**: Task 1.5
- **Description**: 
  - 创建波次配置资源WaveData
  - 实现WaveManager：读取配置、控制生成间隔、数量
  - 实现波次预览：显示下一波敌人信息
- **Acceptance Criteria Addressed**: [AC-6]
- **Test Requirements**:
  - `programmatic` TR-1.6.1: 波次按配置正确生成敌人数量
  - `human-judgment` TR-1.6.2: 准备阶段显示下一波预览
- **Notes**: 先实现5波测试数据

## [ ] Task 1.7: 游戏状态机
- **Priority**: high
- **Depends On**: Task 1.1, 1.6
- **Description**: 
  - 实现GameManager状态机：MENU→PRE_WAVE→SPAWNING→FIGHTING→POST_WAVE→GAME_OVER
  - 实现状态转换逻辑和信号
- **Acceptance Criteria Addressed**: [AC-6, AC-7]
- **Test Requirements**:
  - `human-judgment` TR-1.7.1: 状态机正确流转
  - `human-judgment` TR-1.7.2: 生命归零显示游戏结束
- **Notes**: 使用enum定义状态

## [ ] Task 1.8: 经济与生命系统
- **Priority**: medium
- **Depends On**: Task 1.1, 1.5
- **Description**: 
  - 实现EconomyManager：初始金币、击杀奖励、波次奖励
  - 实现生命系统：初始20生命，漏怪扣血
- **Acceptance Criteria Addressed**: [AC-7]
- **Test Requirements**:
  - `programmatic` TR-1.8.1: 击杀敌人获得1-5金币
  - `programmatic` TR-1.8.2: 敌人到达出口扣1生命
- **Notes**: 使用信号传递经济和生命变化

## [ ] Task 1.9: 基础UI实现
- **Priority**: medium
- **Depends On**: Task 1.7, 1.8
- **Description**: 
  - 实现HUD：显示生命、金币、波次
  - 实现建造菜单：显示可用塔型
  - 实现游戏结束/胜利界面
- **Acceptance Criteria Addressed**: [AC-2, AC-7]
- **Test Requirements**:
  - `human-judgment` TR-1.9.1: HUD正确显示实时数据
  - `human-judgment` TR-1.9.2: 建造菜单可点击建造塔
- **Notes**: 使用CanvasLayer实现UI层级
