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
The courtyard greybox has a south floor and closed gate, movement/interact Input Map actions, desktop mouse look, and a basic Android touch joystick/look/interact HUD. A first Saya peek-reveal prototype is wired to five courtyard markers: camera-look detection, per-marker dissolve fades, an opaque depth-drawn dissolve shader, and a generated soft payal chime. Upper gallery and gatehouse landing floors support the peek marker heights. Saya's current visual is a temporary low-poly shadow placeholder, not final character art.

The courtyard lighting pass now adds subtle depth fog and a warm practical lantern light against the cool moonlight. These are atmosphere blockout improvements, not final environment art.

## Validation
A GitHub Actions smoke-test workflow runs Godot 4.3 headless import and a short main-scene startup check on pushes and pull requests. A green workflow is a useful engine-level smoke test, but it does not replace visual review or physical Android device testing.

Android export presets, final texture compression settings, final character/environment art, and physical Android testing are still pending.
