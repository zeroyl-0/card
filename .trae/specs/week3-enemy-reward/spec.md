# 《防线崩解》- Week 3 敌人与奖励系统 PRD

## Overview
- **Summary**: 实现完整的敌人系统（7种基础敌人+护甲系统+精英敌人）和波次奖励系统（三选一奖励+全局Buff+地形改造）。
- **Purpose**: 增加游戏多样性和策略深度，实现Roguelite核心玩法循环。
- **Target Users**: 游戏开发团队内部测试。

## Goals
- 实现7种基础敌人类型
- 实现护甲系统（无护甲/轻甲/重甲/魔法免疫）
- 实现精英敌人和随机词缀
- 实现波次奖励三选一系统
- 实现全局Buff系统（30种Buff）
- 实现地形改造奖励

## Non-Goals (Out of Scope)
- Boss战
- 局外成长系统
- 完整30波数据
- 音效和粒子效果
- 每日挑战

## Background & Context
- 基于Week 1和Week 2的基础架构
- 参考设计文档第五章敌人系统和第七章波次奖励
- 波次奖励是Roguelite玩法的核心

## Functional Requirements
- **FR-1**: 实现7种基础敌人（步行者、冲刺者、重甲兵、飞行者、治疗者、分裂怪、隐身者）
- **FR-2**: 实现护甲系统（伤害计算根据护甲类型和伤害类型）
- **FR-3**: 实现精英敌人（每5波出现，带随机词缀）
- **FR-4**: 实现波次奖励系统（战斗结束后三选一）
- **FR-5**: 实现全局Buff系统（30种Buff，影响所有塔）
- **FR-6**: 实现地形改造奖励（沼泽、岩浆、高地等）
- **FR-7**: 实现状态效果系统（减速、中毒、冻结等）
- **FR-8**: 实现飞行敌人（无视地形，直飞出口）
- **FR-9**: 实现分裂敌人（死亡分裂为2个小怪）
- **FR-10**: 实现治疗敌人（恢复周围敌人生命）

## Non-Functional Requirements
- **NFR-1**: 同屏敌人数量上限100，保持流畅
- **NFR-2**: Buff应用和移除响应时间 < 10ms
- **NFR-3**: 精英词缀系统可扩展

## Constraints
- **Technical**: Godot 4.x GDScript
- **Dependencies**: Week 1和Week 2实现的基础架构

## Assumptions
- 使用Resource系统存储敌人配置数据
- 使用Area2D检测治疗范围
- 飞行敌人使用独立的路径计算

## Acceptance Criteria

### AC-1: 7种敌人类型
- **Given**: 游戏进行到对应波次
- **When**: 敌人生成
- **Then**: 生成对应类型敌人，具有正确属性和行为
- **Verification**: `human-judgment`

### AC-2: 护甲系统
- **Given**: 敌人受到不同类型伤害
- **When**: 塔攻击敌人
- **Then**: 根据护甲类型和伤害类型计算最终伤害
- **Verification**: `programmatic`

### AC-3: 精英敌人
- **Given**: 到达第5/10/15/20/25波
- **When**: 波次开始
- **Then**: 生成带随机词缀的精英敌人
- **Verification**: `human-judgment`

### AC-4: 波次奖励三选一
- **Given**: 波次战斗结束
- **When**: 所有敌人被消灭或到达出口
- **Then**: 弹出三选一奖励面板
- **Verification**: `human-judgment`

### AC-5: 全局Buff效果
- **Given**: 玩家选择全局Buff奖励
- **When**: Buff应用
- **Then**: 所有塔获得对应增益效果
- **Verification**: `human-judgment`

### AC-6: 地形改造
- **Given**: 玩家选择地形改造奖励
- **When**: 改造应用
- **Then**: 对应格子变为改造地形，产生效果
- **Verification**: `human-judgment`

### AC-7: 飞行敌人
- **Given**: 飞行者敌人出现
- **When**: 敌人移动
- **Then**: 敌人无视地形，直飞出口
- **Verification**: `human-judgment`

### AC-8: 分裂敌人
- **Given**: 分裂怪被击杀
- **When**: 敌人死亡
- **Then**: 分裂为2个小怪
- **Verification**: `human-judgment`

### AC-9: 治疗敌人
- **Given**: 治疗者在敌人附近
- **When**: 治疗者存活
- **Then**: 每3秒恢复周围敌人20%生命
- **Verification**: `human-judgment`

### AC-10: 状态效果
- **Given**: 敌人受到冰塔/毒塔攻击
- **When**: 攻击命中
- **Then**: 敌人获得减速/中毒效果
- **Verification**: `human-judgment`

## Open Questions
- [ ] 精英词缀的随机算法
- [ ] Buff效果的叠加规则
- [ ] 飞行敌人的路径计算方式
- [ ] 治疗者的治疗范围检测精度
