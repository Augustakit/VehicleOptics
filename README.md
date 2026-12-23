# VehicleOptics — 战地3 载具观瞄套件（Venice Unleashed）

一套共五个 Venice Unleashed (VU) 模组，全面改造战地3的载具观瞄：**两种控制流派的第三人称相机改造** + **完整的热成像（FLIR）路由系统**。

套件内每个模组均为 **Version 1.1.0**，在专用服务器上经历多场次实测，所有蓝图改动均与原版游戏数据（Venice-EBX 转储）逐索引核对。

---

## ⚠️ 安装矩阵 —— 每行只能选一个

| 你想要 | 安装以下**其一** |
|---|---|
| **C 键后视** + 完整热成像 | `VehicleOptics_PUC` **或** `PlaneUniqueCamera` + `VehicleThermal` |
| **按住右键翻转** + 完整热成像 | `VehicleOptics_RCC` **或** `ReverseChaseCam` + `VehicleThermal` |

**绝对禁止同时安装：**
- `VehicleOptics_PUC` + `VehicleOptics_RCC`（两者都会对 F35B 蓝图同一条连线执行 erase，第二刀会误杀信号）
- 合并版（`VehicleOptics_*`）与它所替代的独立版（例如 `VehicleOptics_RCC` + `ReverseChaseCam` + `VehicleThermal`）

---

## 截图

### 后视相机（相机模组）

![后视 1](screenshots/1.png)
![后视 2](screenshots/2.jpg)
![后视 3](screenshots/3.jpg)
![后视 4](screenshots/4.jpg)

### 热成像（FLIR）

![热成像 1](screenshots/5.png)
![热成像 2](screenshots/6.png)
![热成像 3](screenshots/7.png)
![热成像 4](screenshots/8.png)
![热成像 5](screenshots/9.png)
![热成像 6](screenshots/10.png)
![热成像 7](screenshots/11.png)
![热成像 8](screenshots/12.png)

---

## 两种相机流派

| | **C 键流派**（PlaneUniqueCamera 家族） | **右键流派**（ReverseChaseCam 家族） |
|---|---|---|
| 看车尾的方式 | 按 **C** 轮切到专用后视相机（档位式，切过去就停住） | **按住右键**让追逐相机实时翻转（松手弹回） |
| 实现机制 | 给每个座位追加一台后向相机，其余交给引擎内置相机轮切 | 壳包裹追逐相机 + alternateView + TransformSelector 翻转矩阵逐车接线 |
| 准星 | 直连原版准星代理 | Not/And 门：翻转期间准星自动隐藏 |
| 手感 | 多一个机位 | 一个"后视镜" |

两种流派覆盖相同的车系：
- **运载/轻载具** —— VDV 突击车、RHIB 快艇、DPV、Growler ITV、沙滩车、KLR650、PHOENIX、BARSUK
- **直升机** —— AH-6 小鸟、Z-11w、AH-1Z 蝰蛇、Mi-28 浩劫、UH-1Y 毒液、KA-60 杀人鲸
- **主战坦克** —— T-90、M1A2
- **步战车** —— LAV-25、BMP-2、BTR-90（+ XP5 伞降变体）
- **火炮** —— M142 海玛斯、BM-23
- **防空/机动炮** —— LAV-AD、通古斯卡、M1128 前锋、SPRUT-SD、RHINO
- **特种** —— AAV-7A1、悍马（装甲/TOW/ASRAD）、GAZ-3937、Vodnik Phoenix
- **喷气机** —— F35B、F/A-18、SU-35、A-10、SU-25（+ XP5 空中出生变体）

---

## 五个模组详解

### 1. `VehicleOptics_PUC` — 合并版：C 键相机套件 + 完整热成像 ⭐ 一体化

**相机功能**（PlaneUniqueCamera 流派）：
- 给上述每个车系的**每个座位的相机轮切池**追加一台后视相机（180° 翻转安放，FOV 45）——按 **C** 切进去，再按切出来。
- 逐车系准星接线：地面车系 = Or4 池克隆门控；喷气机 = 双准星代理——任何座位、任何相机位置准星都正确。
- F35B 特殊路径：追逐相机调校（FOV 45、随机体滚转）、`SimpleCrosshair` 直连边、后视相机——F35B 与其它喷气机行为一致。

**热成像功能**（完整 VehicleThermal 系统）：
- **T-90**：炮手 + 观测手 + 车组屏热成像走 Or 链——修复了原模组"观测手被无声顶掉"的缺陷，三者共存。
- **M1A2**：炮手热成像走 Or4 空闲引脚（不踩任何已有信号）。
- **步战车**（LAV-25、BMP-2、BTR-90 + XP5 伞降变体）：FLIR 触发从"相机激活"改写为"右键触发"。
- **武装直升机**（AH-1Z、Mi-28）：飞行员右键触发热成像，走池的空闲引脚。
- **毒液（UH-1Y）**：飞行员 + 左右舱门炮手热成像全新搭建，视角锁定 + 开镜变焦——体验与武装直升机看齐。
- **KA-60 杀人鲸**：毒液式全套热成像（飞行员 + 2 炮手）。
- **Some Vehicles 组**：AH-6 / Z-11W 飞行员+副驾驶合流门（副驾驶热成像**恢复**）、装甲悍马、GAZ-3937、M142 海玛斯 / BM-23（3 个武器屏热成像）、RHINO。
- **喷气机**（F35B、F18、SU-35、A-10、SU-25 + 空中出生变体）：逐机搭建 FLIR 池。
- **配件**：EOD 排爆机器人、SOFLAM 激光指示器热成像。
- **变焦池**：AC-130（×2）、C-RAM、百夫长、铠甲——变焦信号改写为 FLIR。
- **体验组**：NoZoom ×15、StaticCamera 视角锁定、PilotAlternateView 变焦配置。
- **健壮性**：喷气机循环有空值守卫 + pcall；若某图的热成像公共预制件（Tank1pFX）加载偏晚，相关段**自动登记并在注册期补跑**（空域优势图已覆盖）。

### 2. `VehicleOptics_RCC` — 合并版：右键翻转相机套件 + 完整热成像 ⭐ 一体化

**相机功能**（ReverseChaseCam 流派）：
- 壳包裹追逐相机 + `alternateView` + `TransformSelector` 翻转矩阵，覆盖上述**全部车系**——**按住右键**实时翻转视角，松手弹回。
- 每个车系都有准星 Not/And 门：**翻转期间准星自动隐藏**，松手恢复。
- F35B 特殊路径：完整翻转电路（壳 + 选择器 + 准星门，+5 组件）、后视通道改接、`erase(112)` 经 EBX 逐位验证。

**热成像功能**：与 `VehicleOptics_PUC` 完全相同（见上方清单）——同样的文件、同样的修复。

### 3. `PlaneUniqueCamera` — 独立版：纯相机

- 全车系 C 键后视相机改造（功能清单见 `VehicleOptics_PUC` 的相机部分）。
- 准星直连、F35B 特殊路径。
- **不含热成像**——配合 `VehicleThermal` 获得完整体验。

### 4. `ReverseChaseCam` — 独立版：纯相机

- 全车系按住右键翻转改造（功能清单见 `VehicleOptics_RCC` 的相机部分）。
- 含准星门。
- **不含热成像**——配合 `VehicleThermal`。

### 5. `VehicleThermal` — 独立版：纯热成像

- 独立的完整 FLIR 路由系统（见上方热成像功能清单）。
- **不改任何相机**——可与任一相机模组搭配。

---

## 我该装哪个？

- 想一次下齐？→ `VehicleOptics_PUC`（C 键）或 `VehicleOptics_RCC`（右键翻转）。
- 偏好原来的独立模组？→ 相机独立版 + `VehicleThermal`。
- 五个模组始终同步维护、共用同一版本号。

---

## 安装步骤

1. 下载想要的模组的 Release zip（或本仓库对应分支的模组文件夹）。
2. 把**整个模组文件夹**（含 `mod.json` 和 `ext/` 的那个）复制到服务器
   `…\Battlefield 3\Server\Admin\Mods` 目录。
3. 重启服务器。客户端进服时自动接收脚本。
4. 看服务器日志验证——每个模组都会打印装载/注册行
   （例如 `[VehicleOptics_RCC] loaded`、`T90 FLIR Connect (observer preserved)`、`Modified Chase Camera for …`）。

---

## 本仓库的分支说明

```
main     ← 英文注释代码 + 英文文档
chinese  ← 中文注释代码 + 中文文档（蓝图改动与 main 完全一致）
```

- 两个分支的**蓝图改动完全一致**——按注释语言偏好切换分支即可。
- `screenshots/` —— 本 README 使用的游戏内截图。
- `LICENSE` —— MIT 许可。

### 代码结构：相机电路

- **`ReverseChaseCam`**：`ext/Shared/Config/*.lua` 是纯载具配置，`ext/Shared/Doucument/*Cam.lua` 是电路逻辑，`ext/Shared/VehicleConfigRunner.lua` 是共享的注册期循环。
- **`VehicleOptics_RCC` / `VehicleOptics_PUC`**：`ext/Shared/camera/config/*.lua` 是配置，`ext/Shared/camera/circuit/*.lua` 是电路，`ext/Shared/camera/VehicleConfigRunner.lua` 是共享循环，`ext/Shared/thermal.lua` 是热成像子系统。
- `VehicleConfigRunner.Run(configs, modifier)` 遍历配置表、查找每个载具分区、创建 `VehicleBlueprint`，再调用该车系的 `Modify…` 函数。它只去掉复制粘贴的循环，配置键、蓝图修改和运行顺序都不变。

---

## v1.1.0 更新内容

- T90 观测手热成像修复（Or 链：炮手+观测手+车组屏三者共存）
- 毒液 / KA-60 运输直升机热成像从零搭建（飞行员+双舱炮手、视角锁定、开镜变焦）
- F35B 飞行员热成像 + 全喷气机家族 FLIR
- 空域图/公共分区晚加载的图：相关段自动登记并在注册期补跑
- F35B 键位按流派统一：PUC 家族 = 仅 C 键；RCC 家族 = 仅右键翻转（准星门保留）
- 全部相机电路的 `SimpleCrosshair` 空值守卫（没有公共分区的图不再炸注册回调）
- 修复翻译批次引入的回归（`VehicleBlueprint` 查找恢复）、清理死代码
- 新增共享 `VehicleConfigRunner`，统一三套相机模组的注册期循环（ReverseChaseCam 7 段、VehicleOptics_RCC 7 段、VehicleOptics_PUC 6 段）；不改蓝图和行为
- 本版本 `ENABLE_LOGS` 为**开启**状态便于验收——每个脚本头部把 `local ENABLE_LOGS = false` 即可静默。

---

## 署名

- [Janssent](https://github.com/J4nssent) — 相机/热成像模组原作者
- [GLM](https://github.com/zai-org) — AI 协同开发（代码审计、EBX 蓝图逐项核验、缺陷修复）
- [DeepSeek](https://github.com/deepseek-ai) — AI 交叉复审与兼容性分析
- 仓库维护：[Augustusakit](https://github.com/Augustusakit)

---

## 许可

MIT — 见 [LICENSE](LICENSE)。
