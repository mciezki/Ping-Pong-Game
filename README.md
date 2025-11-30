# 🏓 Pong Clone (Godot 4.5)

A classic 2D arcade Pong-style game built with **Godot Engine 4.5**. This project was created to explore GDScript, 2D physics interactions, and game state management.

<p align="center">
  <img src="screenshots/menu.png" alt="Menu Screenshot" width="33%">
  <img src="screenshots/gameplay.png" alt="Gameplay Screenshot" width="33%">
  <img src="screenshots/loose.png" alt="Gameplay Screenshot" width="33%">
</p>

## 🎮 Features

- **Single Player Mode:** Play against an automated CPU opponent.
- **Physics-based Gameplay:** Utilizes Godot's physics engine for movement and collisions.
- **Dynamic Difficulty:** The ball speed and interactions are handled dynamically.
- **Game Loop:** Includes Start Menu, Gameplay, and Game Over states.
- **Audio:** Seamless looping background music.

## ⚙️ Technical Highlights

This project implements several advanced handling techniques for 2D physics:

- **Custom Physics Integration:** The ball logic uses `_integrate_forces` to directly manipulate the physics state, ensuring sharp and responsive bounces without "sticking" to paddles.
- **Frictionless Materials:** Usage of custom `PhysicsMaterial` with **Friction = 0** and **Bounce = 1** to prevent momentum loss.
- **Continuous Collision Detection (CCD):** Enabled on the ball (`Cast Shape`) to prevent "tunneling" effects at high speeds.
- **Smart Enemy AI:** The CPU opponent uses a `CharacterBody2D` with reaction deadzones and speed clamping to simulate natural movement (instead of impossible instant tracking).
- **Collision Layers:** Distinct logic for walls, paddles, and the ball using Godot's layer/mask system.

## 🛠️ Built With

- **Engine:** Godot 4.5
- **Language:** GDScript
- **Version Control:** Git

## 🕹️ Controls

- **Left / Right Arrow (or A / D):** Move Paddle
- **Enter / Space:** Start Game / Confirm

## 🚀 How to Run

1.  Clone this repository.
2.  Import the project folder into **Godot Engine 4.5** (or newer).
3.  Run the project (`F5`).

---

_Created as a learning project to master Godot 4.x nodes and physics interactions._
