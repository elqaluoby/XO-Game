# 🎮 XO Game — Make Your Move

A polished, modern, and minimal **Tic-Tac-Toe (XO)** game built with **Flutter**, **Material 3**, and strict null safety. Designed for smooth, responsive two-player local pass-and-play on mobile, tablet, desktop, and web.

[![Flutter](https://img.shields.io/badge/Flutter-3.24+-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.5+-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Material 3](https://img.shields.io/badge/UI-Material%203-blueviolet)](https://m3.material.io)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Zero Dependencies](https://img.shields.io/badge/Dependencies-Zero%20External-brightgreen)](pubspec.yaml)

---

## 📱 Screenshots

<div align="center">
  <table>
    <tr>
      <td align="center" width="33%">
        <b>🎯 Active Gameplay</b><br/>
        <sub style="color: #64748B">Turn indicator & live match</sub><br/><br/>
        <img src="screenshots/gameplay.png" alt="XO Game - Active Gameplay" width="260"/>
      </td>
      <td align="center" width="33%">
        <b>🏆 Player X Victory</b><br/>
        <sub style="color: #64748B">Winning line highlight & trophy banner</sub><br/><br/>
        <img src="screenshots/player_x_win.png" alt="XO Game - Player X Win" width="260"/>
      </td>
      <td align="center" width="33%">
        <b>🎉 Player O Victory</b><br/>
        <sub style="color: #64748B">Vertical win detection & rematch prompt</sub><br/><br/>
        <img src="screenshots/player_o_win.png" alt="XO Game - Player O Win" width="260"/>
      </td>
    </tr>
  </table>
</div>

---

## ✨ Features

- **⚡ Instant Single-Screen Launch**: Zero splash screens, complex menus, or deep navigation. The game board is ready the instant the app opens.
- **🎨 Simple Colored Design**: Modern Material 3 palette featuring Royal Blue for Player X, Crimson Red for Player O, and Soft Violet for Draws.
- **👥 Two-Player Pass & Play**: Smooth local turns on the same device with interactive indicators showing whose move it is.
- **🏅 Intelligent Win & Draw Detection**: Instantly detects rows, columns, and diagonal lines. Winning cells glow with an animated accent border and tinted background.
- **📊 Session Scoreboard**: Tracks Player X wins, Player O wins, and Draws across multiple rounds.
- **🔄 In-Screen Controls**: Quick **"Play Again" / "Restart Round"** actions and a **"Reset Scores"** button to start a fresh tournament without leaving the board.
- **📱 Responsive & Safe Layout**: Works seamlessly across mobile phones, tablets, foldable devices, and desktop viewports without layout overflows.
- **📦 Zero External Dependencies**: Built exclusively with the Flutter SDK (`flutter/material.dart`).

---

## 🏗️ Project Architecture & Structure

The codebase is organized cleanly following Flutter engineering best practices, separating constants, domain models, screens, and reusable UI components:

```
xo_game/
├── assets/
│   └── screenshots/               # High-res screen mockups & SVGs
│       ├── gameplay.png
│       ├── gameplay.svg
│       ├── player_x_win.png
│       ├── player_x_win.svg
│       ├── player_o_win.png
│       └── player_o_win.svg
├── lib/
│   ├── main.dart                  # Minimal application entry point
│   └── src/
│       ├── app.dart               # MaterialApp, theme configuration, and root routing
│       ├── constants/
│       │   └── app_colors.dart    # Centralized Material 3 color palette
│       ├── models/
│       │   └── player.dart        # Player enum (X & O, symbols, colors, opponent logic)
│       ├── screens/
│       │   └── game_screen.dart   # Game state management, win patterns, and layout
│       └── widgets/
│           ├── board_cell.dart    # Interactive tile with pop animations & win highlights
│           ├── board_grid.dart    # 3x3 AspectRatio responsive grid
│           ├── game_controls.dart # "Play Again" and "Reset Scores" action buttons
│           ├── game_header.dart   # "XO Game • Make your move" branded header
│           ├── score_board.dart   # Player X, Draws, and Player O statistics cards
│           └── turn_indicator.dart# Dynamic turn & outcome pill banner
├── screenshots/                   # Root repository screenshot assets for documentation
├── test/
│   └── widget_test.dart           # Automated smoke, gameplay, win, and draw tests
└── pubspec.yaml                   # Project configuration and assets declaration
```

---

## 🚀 Getting Started

### Prerequisites

Ensure you have the Flutter SDK installed on your machine:
```bash
flutter --version
```
*(Recommended: Flutter 3.24+ / Dart 3.5+)*

### Installation & Run

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/xo_game.git
   cd xo_game
   ```

2. **Fetch packages:**
   ```bash
   flutter pub get
   ```

3. **Run the game:**
   ```bash
   # Run on connected device or emulator
   flutter run

   # Or launch in Google Chrome (Web)
   flutter run -d chrome
   ```

---

## 🧪 Testing & Code Quality

The repository includes a comprehensive widget test suite verifying win conditions, draw handling, turn alternations, and score increments.

### Run Automated Tests
```bash
flutter test
```

### Static Analysis
```bash
flutter analyze
```

---

## 🎨 Color Palette Reference

| Element | Color Hex | Preview | Role |
| :--- | :--- | :---: | :--- |
| **Player X Primary** | `#2563EB` | 🟦 | Player X mark, active badge border, button |
| **Player X Soft Tint** | `#DBEAFE` | 🩵 | Player X winning tile background & chip |
| **Player O Primary** | `#DC2626` | 🟥 | Player O mark, active badge border |
| **Player O Soft Tint** | `#FEE2E2` | 🩷 | Player O winning tile background & chip |
| **Draw / Tied Color** | `#8B5CF6` | 🟪 | Draws card & tie status pill |
| **Surface Background**| `#F1F5F9` | ⬜ | Soft cool slate canvas |
| **Card / Cell Surface**| `#FFFFFF` | ⚪ | Elevated cards and 3x3 board container |

---

## 📄 License

This project is licensed under the MIT License - feel free to use and adapt it for your own projects!
