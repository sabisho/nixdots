<div align="center">

<br />

# `nixdots`

*Declarative NixOS & Home Manager configuration for **Athena**.*

<br />

![NixOS](https://img.shields.io/badge/NixOS-unstable-282828?style=flat-square&logo=nixos&logoColor=83a598)
![Flakes](https://img.shields.io/badge/Nix-Flakes-282828?style=flat-square&logo=nixos&logoColor=8ec07c)
![Home Manager](https://img.shields.io/badge/Home%20Manager-integrated-282828?style=flat-square&logo=homeassistant&logoColor=d3869b)
![Wayland](https://img.shields.io/badge/Wayland-Umbriel-282828?style=flat-square&logo=wayland&logoColor=fabd2f)

<br />

[Showcase](#showcase) &nbsp;&middot;&nbsp; [System](#system) &nbsp;&middot;&nbsp; [Structure](#structure) &nbsp;&middot;&nbsp; [Usage](#usage) &nbsp;&middot;&nbsp; [Inputs](#inputs)

<br />

</div>

---

## Showcase

<div align="center">

*Screenshots coming soon — desktop, Noctalia shell, terminal, and editor.*

<!--
<img src="assets/desktop.png" alt="Desktop" width="100%" />

<br /><br />

<table>
  <tr>
    <td width="50%"><img src="assets/terminal.png" alt="Terminal" /></td>
    <td width="50%"><img src="assets/editor.png" alt="Editor" /></td>
  </tr>
</table>
-->

</div>

---

## System

> **Host:** `Athena` &nbsp;&bull;&nbsp; **Architecture:** `x86_64-linux` &nbsp;&bull;&nbsp; **GPU:** `nvidia-prime` &nbsp;&bull;&nbsp; **State:** `26.05`

<br />

| Component | Stack |
| :--- | :--- |
| **Compositor** | [Umbriel](https://github.com/noctalia-dev/umbriel) (Wayland) |
| **Shell & Greeter** | Noctalia &middot; `noctalia-greeter` |
| **Boot & Splash** | Limine (Secure Boot) &middot; Plymouth (`bgrt`) |
| **Terminal & Shell** | Kitty &middot; Fish &middot; Starship &middot; Atuin &middot; Zoxide |
| **Editors** | Nixvim &middot; Mitos (`ms`) &middot; Zed |
| **File Manager** | [Luciole](https://github.com/noctalia-dev/luciole) |
| **Browsers** | Zen Browser &middot; Brave Origin |
| **Audio & Media** | PipeWire &middot; MPD &middot; `rmpc` &middot; `mpv` &middot; Jellyfin |
| **Gaming** | Steam &middot; Gamemode &middot; ProtonPlus &middot; MangoHud |
| **Theming** | `adw-gtk3-dark` &middot; `Papirus-Dark` &middot; `qt5ct` / `qt6ct` |

---

## Structure

```text
nixdots
├── flake.nix                  # Inputs & NixOS system definitions
├── flake.lock                 # Pinned revisions
├── hosts/
│   └── laptop/Athena/         # Host configuration, hardware & power
├── modules/
│   ├── core/                  # System-wide NixOS modules
│   ├── drivers/               # GPU & peripheral profiles
│   └── home/
│       ├── programs/          # User applications, shell & editors
│       └── theming/           # GTK, Qt, cursor & fontconfig
├── nix_develop_templates/     # devenv templates (C, Python, Rust)
└── Wallpapers/                # Limine & Noctalia wallpapers
```

---

## Usage

```bash
nh os switch --ask          # Rebuild and switch generation
nh os boot --ask            # Build for next boot
nh os boot --update --ask   # Update flake inputs and build
nh clean all --optimise     # Garbage-collect and optimise store
```

---

## Inputs

<details>
<summary>Flake dependencies</summary>

<br />

- `nixpkgs` (`nixos-unstable`)
- `home-manager`
- `nixvim` &middot; `nvf`
- `umbriel` &middot; `luciole`
- `zen-browser-flake`
- `antigravity-nix`
- `yomu`

</details>

<div align="center">

<br />

---

*Built with NixOS Flakes*

</div>
