# Threedgpt/elm-mesh-budget

Zero-dependency Elm package for estimating **WebGL PBR texture GPU VRAM** budgets, validating **binary STL** byte lengths, and calculating **FDM/SLA 3D printing** wall thickness and optimal resin tilt angles.

Maintained by [3D GPT](https://3dgpt.net/) — an online AI image-to-3D and text-to-3D model generator exporting PBR-textured GLB, OBJ, and binary STL meshes.

## Installation

```bash
elm install Threedgpt/elm-mesh-budget
```

## Example

```elm
import MeshBudget

vram =
    MeshBudget.estimateVramMb 2048 3 4.0 True
-- Ok { perMapMb = 21.33, totalMb = 64 }
```

## Links

- Official Web App: [https://3dgpt.net/](https://3dgpt.net/)
- Asset Pipeline Docs: [https://3d-gpt.readthedocs.io/en/latest/](https://3d-gpt.readthedocs.io/en/latest/)

## License

MIT
