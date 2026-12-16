# LightWave Material Import

`TLwoVectorFile.AddSurface` adds a surface material to the model's library. It sets the color components, shininess, and transparency, then attaches a reflection texture if a file reference is present. The handler preserves the stock decision for missing textures. The third LWO parameter is retained in the Delphi 7 signature and unused by the body.

The source pattern matches `TGLLWOVectorFile.AddSurf` from [GLScene 0.9.1](https://github.com/svn2github/glscene/blob/dff14200aa4d761a9bffe068a6c0e464f471f9ef/branches/GLScene_0_9_1/Source/FileFormats/GLFileLWO.pas). The game version uses its own material classes, resource lookup, and texture loading rules. The Pascal types provide borrowed views of these objects. The input surface object belongs to the caller. The library owns the created materials, and Delphi manages the local `AnsiString`s.

`dep_` denotes stock operations that remain native at this boundary. The typed `except` table and final `finally` block fall within the verified range `0x00557918–0x00557D67`. `verify.py` recompiles the source from scratch and checks boundaries, all jumps and relocations, then verifies the bytes, report, and installed layer.

To modify color, shininess, or reflection policy, edit `LwoSurfaceImport.pas`, update the proof, and run the full build workflow from `decomp/README.md`. Behavior is verified against a test-owned asset set containing an LWO material with a base color, reflection, and a reference to a missing texture. Source editing and verifying this scenario in-game are expected.
