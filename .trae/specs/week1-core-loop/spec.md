# 《防线崩解》- Week 1 核心循环 PRD

## Overview
- **Summary**: 实现游戏核心循环，包含TileMap地图系统、箭塔、步行者敌人、波次生成和动态路线计算。
- **Purpose**: 建立游戏的最小可玩原型，验证核心玩法机制。
- **Target Users**: 游戏开发团队内部测试。

## Goals
- 实现完整的单局游戏循环（准备→战斗→奖励）
- 实现动态路线计算（建塔改变敌人路径）
- 实现基础的箭塔攻击系统
- 实现步行者敌人的生成和移动

## Non-Goals (Out of Scope)
- 其他5种塔型
- 升级分支系统
- 全局Buff系统
- 局外成长系统
- 地形改造
- 音效和粒子效果

## Background & Context
- 引擎：Godot 4.x
- 项目结构参考设计文档第三章
- 核心玩法：建塔改变敌人行进路线

## Functional Requirements
- **FR-1**: 随机生成地图（包含入口、出口、路径、平地、障碍）
- **FR-2**: 箭塔建造和攻击（选中空地→建造→自动攻击范围内敌人）
- **FR-3**: 步行者敌人生成（从入口生成，沿最优路径移动到出口）
- **FR-4**: 波次生成系统（波次数据配置、敌人生成间隔、数量控制）
- **FR-5**: 动态路线计算（建塔后重新计算路径，更新敌人路线）
- **FR-6**: 游戏状态机（菜单→准备→战斗→结算）
- **FR-7**: 经济系统基础（初始金币、击杀奖励、波次奖励）
- **FR-8**: 生命系统（敌人到达出口扣除生命，归零游戏结束）

## Non-Functional Requirements
- **NFR-1**: 路径计算响应时间 < 100ms
- **NFR-2**: 同屏敌人数量上限 50，保持流畅运行
- **NFR-3**: 支持 20×15 地图尺寸

## Constraints
- **Technical**: Godot 4.x GDScript
- **Dependencies**: 无外部依赖

## Assumptions
- 使用 Godot 内置的 AStarGrid2D 进行路径计算
- 使用 TileMap 作为地图系统
- 使用 Area2D 作为塔的攻击范围检测

## Acceptance Criteria

### AC-1: 地图生成
- **Given**: 游戏开始
- **When**: 进入新游戏
- **Then**: 生成随机地图，包含入口、出口、路径和可建造区域
- **Verification**: `human-judgment`

### AC-2: 箭塔建造
- **Given**: 玩家有足够金币（50）且选中空地
- **When**: 点击建造箭塔
- **Then**: 箭塔出现在选中位置，金币减少50
- **Verification**: `programmatic`

### AC-3: 箭塔攻击
- **Given**: 箭塔已建造且敌人进入攻击范围
- **When**: 敌人在范围内
- **Then**: 箭塔自动发射箭矢攻击敌人
- **Verification**: `human-judgment`

### AC-4: 敌人移动
- **Given**: 波次开始
- **When**: 敌人从入口生成
- **Then**: 敌人沿当前计算路径移动到出口
- **Verification**: `human-judgment`

### AC-5: 动态路线
- **Given**: 玩家建造新塔阻挡了部分路径
- **When**: 塔建造完成
- **Then**: 系统重新计算路径，敌人更新路线
- **Verification**: `human-judgment`

### AC-6: 波次循环
- **Given**: 玩家完成当前波次
- **When**: 所有敌人被消灭或到达出口
- **Then**: 显示波次奖励，进入下一波准备阶段
- **Verification**: `human-judgment`

### AC-7: 游戏结束
- **Given**: 玩家生命归零
- **When**: 敌人到达出口导致生命为0
- **Then**: 显示游戏结束界面
- **Verification**: `human-judgment`

## Open Questions
- [ ] 地图生成算法的具体实现细节（随机还是预设模板）
- [ ] 箭塔攻击特效的具体样式
- [ ] UI界面的具体布局
