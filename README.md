# ui_material.gd

A reusable Godot 4.7 `canvas_item` shader include library for procedural UI materials, providing helpers for UV transforms, gradients, time, SDF shapes, masks, patterns, and distortions.

The core concepts and shader design are inspired by Epic Games' [UI Material Lab](https://www.fab.com/listings/69680f34-e5d2-44e6-b023-f054bbf629eb).

## Installation

Place this repository at `addons/ui_material` in your Godot project using any Git workflow you prefer:

```bash
# Clone directly
git clone https://github.com/NeonPrint/ui_material.gd.git addons/ui_material

# Add as a submodule
git submodule add https://github.com/NeonPrint/ui_material.gd.git addons/ui_material

# Add as a subtree
git subtree add --prefix=addons/ui_material https://github.com/NeonPrint/ui_material.gd.git master --squash
```

> Keep the `.uid` files alongside their matching `.gdshaderinc` files.

## Usage

Include the umbrella header in a 2D shader:

```gdshader
shader_type canvas_item;

#include "res://addons/ui_material/ui_material.gdshaderinc"
```

## Examples

For an interactive Godot showcase demonstrating the shaders and utilities in this library, see [godot_material_lab_example](https://github.com/NeonPrint/godot_material_lab_example.git).

## License

This project is released under the MIT License. See [LICENSE](LICENSE).
