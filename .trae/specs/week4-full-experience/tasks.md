# 《防线崩解》- Week 4 完整体验实现计划

## [ ] Task 4.1: 30波数据配置
- **Priority**: high
- **Depends On**: Week 3波次系统
- **Description**: 
  - 创建30波完整配置数据（Wave_01~Wave_30）
  - 实现难度递增：敌人数、类型混合、精英数
  - 实现波次预览：显示未来3波敌人信息（若已解锁）
- **Acceptance Criteria Addressed**: [AC-1]
- **Test Requirements**:
  - `human-judgment` TR-4.1.1: 30波完整运行无错误
  - `human-judgment` TR-4.1.2: 难度随波次递增明显
- **Notes**: 参考设计文档第六章波次数据表

## [ ] Task 4.2: Boss战实现
- **Priority**: high
- **Depends On**: Task 4.1
- **Description**: 
  - 创建Boss崩解者场景和脚本
  - 实现4个技能：路线撕裂、召唤浪潮、护甲切换、狂暴
  - 实现Boss血条UI
  - 实现Boss登场动画
- **Acceptance Criteria Addressed**: [AC-2]
- **Test Requirements**:
  - `human-judgment` TR-4.2.1: Boss在第30波出现
  - `human-judgment` TR-4.2.2: 4个技能正确触发和生效
- **Notes**: Boss生命50000，护甲类型阶段性切换

## [ ] Task 4.3: 局外成长系统
- **Priority**: high
- **Depends On**: Week 3奖励系统
- **Description**: 
  - 实现蓝图碎片获取：每局获得 = 波次×10 + 击杀数
  - 实现解锁商店：消耗碎片解锁新内容
  - 实现解锁项：新塔型、初始金币+50、初始生命+3等
- **Acceptance Criteria Addressed**: [AC-3]
- **Test Requirements**:
  - `programmatic` TR-4.3.1: 碎片正确计算和累积
  - `human-judgment` TR-4.3.2: 解锁项正确应用
- **Notes**: 参考设计文档第十章局外成长

## [ ] Task 4.4: 成就系统
- **Priority**: high
- **Depends On**: Task 4.3
- **Description**: 
  - 实现10种成就：初次防线、铜墙铁壁、塔之大师、经济天才等
  - 实现成就检测：游戏中实时检测条件
  - 实现成就奖励：获得碎片奖励
  - 实现成就展示：主菜单显示已解锁成就
- **Acceptance Criteria Addressed**: [AC-4]
- **Test Requirements**:
  - `human-judgment` TR-4.4.1: 成就条件正确检测
  - `human-judgment` TR-4.4.2: 成就获得时弹出提示
- **Notes**: 参考设计文档第十章成就系统

## [ ] Task 4.5: 主菜单实现
- **Priority**: high
- **Depends On**: Task 4.3, 4.4
- **Description**: 
  - 创建主菜单场景：背景、标题、按钮
  - 实现菜单选项：开始游戏、继续、设置、成就、退出
  - 实现解锁进度显示：已解锁内容展示
- **Acceptance Criteria Addressed**: [AC-5]
- **Test Requirements**:
  - `human-judgment` TR-4.5.1: 主菜单所有按钮可点击
  - `human-judgment` TR-4.5.2: 解锁进度正确显示
- **Notes**: 使用CanvasLayer实现UI层级

## [ ] Task 4.6: 结算界面
- **Priority**: high
- **Depends On**: Task 4.3, 4.4
- **Description**: 
  - 实现胜利界面：显示"VICTORY"大字、统计数据
  - 实现失败界面：显示"GAME OVER"大字、统计数据
  - 实现结算数据：波次、击杀数、碎片数、金币数
  - 实现按钮：再来一局、返回主菜单
- **Acceptance Criteria Addressed**: [AC-6, AC-10]
- **Test Requirements**:
  - `human-judgment` TR-4.6.1: 胜利界面在击败Boss后显示
  - `human-judgment` TR-4.6.2: 失败界面在生命归零后显示
- **Notes**: 统计数据从GameManager获取

## [ ] Task 4.7: UI系统完善
- **Priority**: medium
- **Depends On**: Week 2-3 UI基础
- **Description**: 
  - 完善HUD：生命、金币、波次、敌人计数、暂停按钮
  - 完善建造菜单：塔型图标、价格显示、金币不足禁用
  - 完善升级面板：分支选择、效果预览、费用显示
  - 完善奖励面板：三选一、效果描述、稀有度标识
- **Acceptance Criteria Addressed**: [AC-7]
- **Test Requirements**:
  - `human-judgment` TR-4.7.1: HUD实时数据正确更新
  - `human-judgment` TR-4.7.2: 所有UI面板交互流畅
- **Notes**: 参考设计文档第十一章UI/UX设计

## [ ] Task 4.8: 视觉反馈效果
- **Priority**: medium
- **Depends On**: Task 4.7
- **Description**: 
  - 实现建造动画：塔从地下升起+光芒
  - 实现升级动画：光芒爆发+模型变化
  - 实现击杀特效：粒子爆炸+金币弹出
  - 实现漏怪反馈：屏幕震动+红色闪烁
  - 实现波次结束：时间减缓+"WAVE CLEAR"大字
- **Acceptance Criteria Addressed**: [AC-7]
- **Test Requirements**:
  - `human-judgment` TR-4.8.1: 建造/升级动画流畅
  - `human-judgment` TR-4.8.2: 击杀特效明显
- **Notes**: 使用GPUParticles2D实现粒子效果

## [ ] Task 4.9: 音效系统
- **Priority**: medium
- **Depends On**: Week 1-3基础架构
- **Description**: 
  - 创建音效管理器：统一管理音效播放
  - 实现攻击音效：不同塔类型不同音效
  - 实现击杀音效：敌人死亡播放
  - 实现UI音效：按钮点击、建造、升级
  - 实现背景音乐：菜单BGM、战斗BGM
- **Acceptance Criteria Addressed**: [AC-8]
- **Test Requirements**:
  - `human-judgment` TR-4.9.1: 攻击音效正确播放
  - `human-judgment` TR-4.9.2: UI音效及时响应
- **Notes**: 使用AudioStreamPlayer节点

## [ ] Task 4.10: 存档系统
- **Priority**: high
- **Depends On**: Task 4.3, 4.4
- **Description**: 
  - 实现存档管理器：保存和加载局外进度
  - 保存数据：蓝图碎片、已解锁内容、已获得成就
  - 实现自动存档：游戏结束时自动保存
  - 实现手动存档：主菜单提供保存选项
- **Acceptance Criteria Addressed**: [AC-9]
- **Test Requirements**:
  - `programmatic` TR-4.10.1: 存档文件正确创建和读取
  - `programmatic` TR-4.10.2: 加载存档后数据正确恢复
- **Notes**: 使用Godot的FileAccess或ConfigFile

## [ ] Task 4.11: 数值平衡调整
- **Priority**: medium
- **Depends On**: Week 1-3所有系统
- **Description**: 
  - 测试30波完整流程，调整塔伤害和敌人生命
  - 调整经济系统：金币收入和支出平衡
  - 调整升级成本：保证升级性价比合理
- **Acceptance Criteria Addressed**: [AC-1]
- **Test Requirements**:
  - `human-judgment` TR-4.11.1: 30波难度曲线合理
  - `human-judgment` TR-4.11.2: 经济系统平衡
- **Notes**: 参考设计文档第十三章数值平衡表

## [ ] Task 4.12: Bug修复和Polish
- **Priority**: medium
- **Depends On**: 所有任务
- **Description**: 
  - 修复已知Bug：路径计算错误、塔攻击失效等
  - 优化性能：敌人数量多的时候流畅运行
  - 优化UI：按钮响应、动画流畅度
- **Acceptance Criteria Addressed**: [AC-1, AC-7]
- **Test Requirements**:
  - `human-judgment` TR-4.12.1: 无明显Bug
  - `human-judgment` TR-4.12.2: 游戏流畅运行
- **Notes**: 重点关注性能优化
