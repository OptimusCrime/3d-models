# 3D prints

A collection of 3D-printable objects, modelled in [OpenSCAD](https://openscad.org).

Each object has its own folder, with:

- the OpenSCAD model (`.scad`), where all measurements are parameters at the top of the file
- `export.sh`, which creates the STL files from the model
- `print/`, holding ready-to-print STL files and print instructions

## Objects

| Folder | What it is |
|---|---|
| [`bathroom-ramp`](bathroom-ramp/) | Threshold ramp that lets a robot vacuum climb into the bathroom |

## Working with the models

1. Install OpenSCAD (on macOS: `brew install --cask openscad`, or download it from openscad.org).
2. Open the `.scad` file in OpenSCAD.
3. Change the parameters in the Customizer panel (Window → Customizer) or at the top of the file.
4. Press F5 for a quick preview, or F6 for an accurate render.
5. Run `./export.sh` in the object's folder to update the STL files in `print/`.
