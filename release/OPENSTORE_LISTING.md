# OpenStore Listing Copy — Cruel Fury 3D (`cruelfury.plm`)

- **App ID:** `cruelfury.plm`
- **Title:** `Cruel Fury 3D`
- **Category:** `Games`
- **License:** `MIT`
- **Tagline:** Neon cyberpunk boomer-shooter 3D FPS with touch controls, Mighty Boot kick, synth soundtrack & Lomiri haptics.

## Full Description (Copy-Paste into OpenStore)

Storm up the neon-drenched cyberpunk megatower **Heskel Plaza** in **Cruel Fury 3D** — a fast, arcade-style 3D boomer-shooter built natively for Ubuntu Touch (`OpenGL ES 2.0` + `Lomiri.Components` + `Haptics`), inspired by *Duke Nukem 3D*, *CRUEL*, and *Ion Fury*.

### Features
- **3 Game Modes:**
  - **CRUEL CLOCK:** High-adrenaline time-attack — kills, smashing Neon Soda Machines, barrel chain-reactions, and secrets add seconds to your ticking clock while building up to `x10` Overdrive combos.
  - **DUKE CLASSIC:** Untimed 4-floor campaign culminating in a rooftop boss battle against **Warlord Heskel-X**.
  - **ENDLESS WAVE:** Escalating procedural neon arenas.
- **Boomer-Shooter Arsenal + Mighty Boot:**
  - **Loverboy .44 Triple-Revolver** with `2x` Headshots and **FAN** 6-shot lock-on burst
  - **Disperser Riot Shotgun**
  - **Ripper Triple-Chaingun**
  - **Devastator Micro-RPG**
  - **Mighty Cyber-Boot (`BOOT`):** Kick explosive barrels into enemies like bowling bombs, smash soda vending machines for health + bonus time, and break open cracked secret walls!
- **Built for Ubuntu Touch & Convergence:**
  - Simultaneous multi-touch controls (floating left thumbstick, precision right freelook, drag-to-aim while holding `FIRE`)
  - Full **Mouse & Keyboard** support: `WASD`/Arrows move, smooth hover mouselook (no click-drag needed), `LMB` fire, `RMB` Fan burst, `F`/`MMB` Mighty Boot, `Space` Dash, `E` Interact, `1–4` / Mouse Wheel weapons, plus `Tab` / Settings **Touch HUD (`Auto / ON / OFF`)**
  - Edge-to-edge **Full-Screen** mode + instant **90° Widescreen Landscape** toggle (works even with portrait rotation-lock enabled)
  - Optional **Gyroscope Aim Assist** & **Lomiri Haptic Rumble**
  - Real-time procedural 140 BPM darksynth soundtrack & retro shooter SFX

## v1.1.1 Changelog (Copy-Paste into OpenStore)
- **True Edge-to-Edge Full-Screen Mode:** Uses `Window.FullScreen` + Lomiri/Mir Staged-mode flags cleanly hiding the top indicator bar (`F11` toggles windowed/fullscreen in desktop mode), plus deferred sensor startup for instant launch stability.
- **Full Mouse & Keyboard Support** for Ubuntu Touch convergence, tablets, and desktop mode:
  - **Movement:** `WASD` and Arrow keys (`Left`/`Right` turn cleanly or hold `Alt` to strafe).
  - **Mouselook:** Smooth free-aim on mouse hover/motion (no click-and-drag required), with auto-detected cursor warping plus smooth screen-edge turning fallback on Wayland/Mir.
  - **Actions:** `LMB` / `Ctrl` / `Enter` Fire, `RMB` / `R` Fan burst, `F` / `Q` / `MMB` Mighty Boot, `Space` / `Shift` Dash, `E` Interact, `1–4` / `[` `]` / Mouse Wheel weapon switch, `Esc` / `P` Pause.
  - **Touch HUD Toggle (`Auto / ON / OFF`):** Automatically hides virtual thumbstick/buttons during keyboard & mouse play (press `Tab` or use Settings to override, or touch the screen anytime to bring them right back).
