# SAYA

A 3D atmospheric survival-horror game for Android, built with Godot 4.x.

## Project direction
- **Priority 1:** Visual quality, atmosphere, lighting, and environment art.
- **Priority 2:** Performance and compatibility on Android devices.
- **Engine:** Godot 4.x with GDScript.
- **Target:** Android.

## Story premise
Aditya travels to an isolated haveli to find his missing sister, a detective. The haveli hides the story of Saya (Savitri), a spirit tied to a buried injustice.

## Development rules
- Keep horror atmospheric and non-graphic.
- Build features in small, testable scenes.
- Use feature branches and pull requests for contributions from collaborators.
- Do not edit the same files simultaneously; review changes before merging into `main`.

## Current status
The first courtyard greybox is now committed as modular scenes: `courtyard_shell.tscn`, `courtyard_props.tscn`, and `courtyard_lighting.tscn`, assembled by `main.tscn`. This is an early blockout using primitive CSG geometry, not final art. Godot editor validation and Android device testing are still pending.
