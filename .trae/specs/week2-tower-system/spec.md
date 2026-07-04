# 《防线崩解》- Week 2 塔系统 PRD

## Overview
- **Summary**: 实现完整的防御塔系统，包含6种基础塔、升级分支、建造/出售/移动操作和塔配置资源。
- **Purpose**: 丰富塔的多样性和策略深度，实现分支进化系统。
- **Target Users**: 游戏开发团队内部测试。

## Goals
- 实现6种基础塔（箭塔、炮塔、冰塔、电塔、毒塔、光塔）
- 实现每种塔的3条升级分支
- 实现塔操作：建造、升级、出售、移动、重置
- 创建塔配置资源系统

## Non-Goals (Out of Scope)
- 全局Buff系统
- 地形改造系统
- 局外成长系统
- 完整的敌人类型
- 音效和粒子效果

## Background & Context
- 基于Week 1的核心循环基础
- 参考设计文档第四章防御塔系统
- 每种塔有独特特性和升级路线

## Functional Requirements
- **FR-1**: 实现6种基础塔（箭塔、炮塔、冰塔、电塔、毒塔、光塔）
- **FR-2**: 实现升级分支系统（每种塔3条路线，最多3级）
- **FR-3**: 实现塔建造操作（点击空地→选择塔型→确认）
- **FR-4**: 实现塔升级操作（点击塔→选择分支→预览效果）
- **FR-5**: 实现塔出售操作（返还70%造价）
- **FR-6**: 实现塔移动操作（花费50%造价移动位置）
- **FR-7**: 实现塔重置操作（花费80%造价重置升级选择）
- **FR-8**: 创建塔配置资源系统（TowerData + UpgradeData）
- **FR-9**: 实现升级预览（显示Lv.2/Lv.3效果）
- **FR-10**: 实现建造预览（显示射程范围和路线变化）

## Non-Functional Requirements
- **NFR-1**: 升级操作响应时间 < 50ms
- **NFR-2**: 支持同时存在20+座塔
- **NFR-3**: 升级分支逻辑可扩展

## Constraints
- **Technical**: Godot 4.x GDScript
- **Dependencies**: Week 1实现的基础架构

## Assumptions
- 使用Resource系统存储塔配置数据
- 升级分支数据预定义在配置文件中
- 使用Area2D作为攻击范围检测

## Acceptance Criteria

### AC-1: 6种塔类型
- **Given**: 玩家打开建造菜单
- **When**: 选择不同塔型
- **Then**: 建造对应的塔，具有正确的属性和攻击方式
- **Verification**: `human-judgment`

### AC-2: 升级分支选择
- **Given**: 玩家点击Lv.1塔
- **When**: 选择升级分支
- **Then**: 塔升级到Lv.2，应用分支效果
- **Verification**: `human-judgment`

### AC-3: 三级升级
- **Given**: 玩家有Lv.2塔
- **When**: 再次选择升级
- **Then**: 塔升级到Lv.3，应用最终效果
- **Verification**: `human-judgment`

### AC-4: 塔出售
- **Given**: 玩家点击已有塔
- **When**: 选择出售
- **Then**: 塔被移除，返还70%总造价金币
- **Verification**: `programmatic`

### AC-5: 塔移动
- **Given**: 玩家点击已有塔且有足够金币
- **When**: 选择移动并点击新位置
- **Then**: 塔移动到新位置，花费50%造价
- **Verification**: `human-judgment`

### AC-6: 升级重置
- **Given**: 玩家点击已有塔且有足够金币
- **When**: 选择重置升级
- **Then**: 塔等级回退到Lv.1，花费80%造价，可重新选择分支
- **Verification**: `human-judgment`

### AC-7: 建造预览
- **Given**: 玩家选择塔型并悬停在空地
- **When**: 预览建造位置
- **Then**: 显示攻击范围和预计路线变化
- **Verification**: `human-judgment`

### AC-8: 升级预览
- **Given**: 玩家点击塔打开升级面板
- **When**: 悬停在升级选项上
- **Then**: 显示升级后的属性变化和效果描述
- **Verification**: `human-judgment`

## Open Questions
- [ ] 升级动画效果的具体实现
- [ ] 重置升级是否保留已花费金币的返还比例
- [ ] 移动塔时路线变化的实时预览
