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

## Haveli asset integration
- The main scene now includes an optional `HaveliAsset` loader. It looks for `res://assets/environment/house17.fbx` and leaves the courtyard blockout in place when the file is absent or cannot be imported.
- Copy the downloaded `house17.fbx` into `assets/environment/` in the Godot project, then open the project in Godot 4.3 so the editor can import the FBX.
- The loader exposes position, rotation, scale, and optional mesh-collision generation in the Inspector. Keep collision generation disabled until the imported mesh has been checked for performance and correct scale.
- The supplied `Textures.zip` contains maps named `AddWater_*`; these appear to be a water material set, not a land/terrain texture set. They should only be assigned to a water surface if one is added.
- The FBX and ZIP are currently supplied as chat uploads and have not been committed into the Git repository. The model's final scale, material links, and Android performance still need an editor/device check.

## Validation
A GitHub Actions smoke-test workflow runs Godot 4.3 headless import and a short main-scene startup check on pushes and pull requests. A green workflow is a useful engine-level smoke test, but it does not replace visual review or physical Android device testing.

Android export presets, final texture compression settings, final character/environment art, and physical Android testing are still pending.
