# VehicleOptics — Camera & Thermal Imaging Suite for Battlefield 3

A suite of five Venice Unleashed (VU) mods that overhaul vehicle optics in Battlefield 3:
**third-person camera overhauls** (two control philosophies) and a **full thermal-imaging (FLIR) routing system**.

Every mod in this suite is **Version 1.1.0**, battle-tested across multiple sessions on dedicated servers, with all blueprint changes verified index-by-index against the vanilla game data (Venice-EBX dump).

---

## ⚠️ INSTALLATION MATRIX — pick EXACTLY ONE per row

| You want | Install **ONE** of these |
|---|---|
| **C-key rear view** + full thermal | `VehicleOptics_PUC` **or** `PlaneUniqueCamera` + `VehicleThermal` |
| **Hold-RMB flip** + full thermal | `VehicleOptics_RCC` **or** `ReverseChaseCam` + `VehicleThermal` |

**NEVER install together:**
- `VehicleOptics_PUC` + `VehicleOptics_RCC` (both erase the same F35B blueprint connection — the second pass kills a signal)
- A merged mod (`VehicleOptics_*`) + the standalone mods it replaces (e.g. `VehicleOptics_RCC` + `ReverseChaseCam` + `VehicleThermal`)

---

## Screenshots

### Reverse view (camera mods)

![Reverse view 1](screenshots/1.png)
![Reverse view 2](screenshots/2.jpg)
![Reverse view 3](screenshots/3.jpg)
![Reverse view 4](screenshots/4.jpg)

### Thermal imaging (FLIR)

![Thermal 1](screenshots/5.png)
![Thermal 2](screenshots/6.png)
![Thermal 3](screenshots/7.png)
![Thermal 4](screenshots/8.png)
![Thermal 5](screenshots/9.png)
![Thermal 6](screenshots/10.png)
![Thermal 7](screenshots/11.png)
![Thermal 8](screenshots/12.png)

---

## The two camera philosophies

| | **C-key lineage** (PlaneUniqueCamera family) | **RMB lineage** (ReverseChaseCam family) |
|---|---|---|
| How to look backwards | Press **C** to cycle to a dedicated rear-view camera (toggles, stays there) | **Hold RMB** to flip the chase camera live (release to snap back) |
| Mechanism | Extra rear-facing camera added to each seat; the engine's built-in camera cycle handles the rest | Shell-wrapped chase camera + `alternateView` + `TransformSelector` flip matrix wired per vehicle |
| Crosshair | Direct wiring to the vanilla crosshair proxy | Not/And gate: crosshair auto-hides while flipped |
| Feels like | A second camera position | A live "rear-view mirror" |

Vehicle families covered by both lineages:
- **Transports / light vehicles** — VDV buggy, RHIB boats, DPV, Growler ITV, quad bike, KLR650, PHOENIX, BARSUK
- **Helicopters** — AH-6 Little Bird, Z-11w, AH-1Z Viper, Mi-28 Havoc, UH-1Y Venom, KA-60 Kasatka
- **Main battle tanks** — T-90, M1A2 Abrams
- **IFVs** — LAV-25, BMP-2, BTR-90 (+ XP5 paradrop variants)
- **Artillery** — HIMARS, BM-23
- **AA / mobile gun** — LAV-AD, Tunguska, M1128 Stryker, SPRUT-SD, RHINO
- **Special** — AAV-7A1, Humvee (armored / TOW / ASRAD), GAZ-3937 Vodnik, Vodnik Phoenix
- **Jets** — F35B, F/A-18, SU-35, A-10 Thunderbolt, SU-25 (+ XP5 spawn-in-air variants)

---

## The five mods in full detail

### 1. `VehicleOptics_PUC` — merged: C-key camera suite + full thermal ⭐ all-in-one

**Camera features** (PlaneUniqueCamera lineage):
- A rear-view camera (180° flipped placement, FOV 45) added to **every seat's camera pool** of every vehicle in the families listed above — press **C** to cycle into it, press again to cycle out.
- Per-family crosshair wiring: Or4-pool clone gates on ground vehicles, dual-proxy wiring on jets — the crosshair stays correct in every seat and camera position.
- F35B special path: chase-camera tuning (FOV 45, roll with target), `SimpleCrosshair` direct edge, rear camera — the F35B behaves like every other jet.

**Thermal features** (full VehicleThermal system):
- **T-90**: gunner + observer + crew-screen FLIR via an Or-chain — the original mod's bug that silenced the observer is fixed; all three coexist.
- **M1A2**: gunner FLIR via a free Or4 input (no clobbering).
- **IFVs** (LAV-25, BMP-2, BTR-90 + XP5 paradrops): FLIR trigger rewiring from camera activation to RMB-trigger.
- **Attack helicopters** (AH-1Z, Mi-28): pilot RMB-trigger FLIR via the pool's free inputs.
- **Venom (UH-1Y)**: full pilot + left/right door-gunner FLIR built from scratch, view lock and zoom-while-firing — same experience as attack helicopters.
- **KA-60 Kasatka**: full Venom-style FLIR suite (pilot + 2 gunners).
- **Some Vehicles group**: AH-6 / Z-11w pilot + copilot gates (copilot thermal **restored**), Humvee armored, GAZ-3937, M142 HIMARS / BM-23 (3 weapon-screen FLIR), RHINO.
- **Jets** (F35B, F18, SU-35, A-10, SU-25 + spawn-in-air variants): FLIR pools built per jet.
- **Gadgets**: EOD bot, SOFLAM FLIR.
- **Zoom pools**: AC-130 (×2), C-RAM, Centurion, Pantsir — zoom signal rewired to FLIR.
- **Experience sets**: NoZoom ×15, StaticCamera view locks, PilotAlternateView zoom configs.
- **Robustness**: nil-guards + pcall on the jet loop; if a map loads the shared FLIR prefab (Tank1pFX) late, affected segments **defer to the registration phase and retry automatically** (air-superiority maps covered).

### 2. `VehicleOptics_RCC` — merged: RMB-flip camera suite + full thermal ⭐ all-in-one

**Camera features** (ReverseChaseCam lineage):
- Shell-wrapped chase camera + `alternateView` + `TransformSelector` flip matrix on **every vehicle family** listed above — **hold RMB** to flip the view live, release to snap back.
- Crosshair Not/And gate on every family: the crosshair **auto-hides while flipped** and returns on release.
- F35B special path: the full flip circuit (shell + selector + gate, +5 components), rear-view camera channel rewired, `erase(112)` verified against EBX.

**Thermal features**: identical to `VehicleOptics_PUC` (see the list above) — same files, same fixes.

### 3. `PlaneUniqueCamera` — standalone: camera only

- C-key rear-camera overhaul for all vehicle families (see the camera feature list of `VehicleOptics_PUC`).
- Crosshair direct wiring, F35B special path.
- **No thermal** — pair with `VehicleThermal`.

### 4. `ReverseChaseCam` — standalone: camera only

- Hold-RMB flip overhaul for all vehicle families (see the camera feature list of `VehicleOptics_RCC`).
- Crosshair gates included.
- **No thermal** — pair with `VehicleThermal`.

### 5. `VehicleThermal` — standalone: thermal only

- The complete FLIR routing system on its own (see the thermal feature list above).
- **No camera changes** — pair with either camera mod.

---

## Which one should I install?

- Want everything in one download? → `VehicleOptics_PUC` (C-key) or `VehicleOptics_RCC` (RMB flip).
- Prefer the original separate mods? → camera standalone + `VehicleThermal`.
- All five are maintained in lock-step and share the same version number.

---

## Installation

1. Download the release zip for the mod you picked (or the mod folder from this repository).
2. Copy the **whole mod folder** (the one containing `mod.json` and `ext/`) into your server's
   `…\Battlefield 3\Server\Admin\Mods` directory.
3. Restart the server. Clients receive the scripts automatically on join.
4. Verify in the server log — each mod prints its load/register lines
   (e.g. `[VehicleOptics_RCC] loaded`, `T90 FLIR Connect (observer preserved)`, `Modified Chase Camera for …`).

---

## Repository layout

```
main     ← code with English comments + this README
chinese  ← code with Chinese comments + 中文文档（蓝图改动与 main 完全一致）
```

- The two branches contain **identical blueprint changes** — switch branches to pick your comment language.
- `screenshots/` — in-game pictures used by this README.
- `LICENSE` — MIT.

### Code structure: camera circuits

- **`ReverseChaseCam`** — `ext/Shared/Config/*.lua` holds the pure per-vehicle data; `ext/Shared/Doucument/*Cam.lua` holds the circuit logic; `ext/Shared/VehicleConfigRunner.lua` is the shared registration-phase loop.
- **`VehicleOptics_RCC` / `VehicleOptics_PUC`** — `ext/Shared/camera/config/*.lua` holds the data, `ext/Shared/camera/circuit/*.lua` holds the circuit logic, `ext/Shared/camera/VehicleConfigRunner.lua` is the shared loop, and `ext/Shared/thermal.lua` is the thermal subsystem.
- `VehicleConfigRunner.Run(configs, modifier)` walks a config table, finds each vehicle partition, creates its `VehicleBlueprint`, and calls the family `Modify…` function. It removes copied loops only; configuration keys, blueprint edits, and runtime ordering are unchanged.

---

## What's new in v1.1.0

- T90 observer thermal fix (Or-chain: gunner + observer + crew-screen all coexist)
- Venom / KA-60 transport-helicopter thermal built from scratch (pilot + 2 door gunners, view lock, zoom-while-firing)
- F35B thermal (pilot) + jet FLIR for the whole jet family
- Air-superiority / late-loading maps: segments that miss the shared FLIR prefab at load phase **defer and retry at registration phase**
- F35B controls unified per lineage: PUC family = C-key only; RCC family = RMB flip only (crosshair gate kept)
- `SimpleCrosshair` nil-guards on every camera circuit (maps without the shared partition no longer break registration)
- Translation-batch regressions fixed (`VehicleBlueprint` lookups restored), dead code removed
- Shared `VehicleConfigRunner` removes repeated registration-phase loops in the three camera mods (ReverseChaseCam 7, VehicleOptics_RCC 7, VehicleOptics_PUC 6), with no behavioral or blueprint change
- `ENABLE_LOGS` is **ON** in this release for easy verification — silence it by setting `local ENABLE_LOGS = false` in each script header.

---

## Credits

- [Janssent](https://github.com/J4nssent) — original author of the camera / thermal mods
- [GLM](https://github.com/zai-org) — AI pair-development (code audit, EBX blueprint verification, bug fixes)
- [DeepSeek](https://github.com/deepseek-ai) — AI cross-review and compatibility analysis
- Repository maintained by [Augustusakit](https://github.com/Augustusakit)

---

## License

MIT — see [LICENSE](LICENSE).
