# LightWave Material Import

`TLwoVectorFile.AddSurface` adds a surface material to the model's material library. It sets color components, shininess, and transparency, then attaches a reflection texture when a file reference is present. The handler preserves the stock handling for missing textures. The third LWO parameter is retained in the Delphi 7 signature and unused by the body.

The original structure matches `TGLLWOVectorFile.AddSurf` from [GLScene 0.9.1](https://github.com/svn2github/glscene/blob/dff14200aa4d761a9bffe068a6c0e464f471f9ef/branches/GLScene_0_9_1/Source/FileFormats/GLFileLWO.pas). The game version uses its own material classes, resource lookup, and texture-loading rules. Pascal types provide borrowed views of those objects. The input surface object is owned by the caller; the library owns created materials, and Delphi manages local `AnsiString` values.

`dep_` denotes stock operations that remain native at this boundary. The typed `except` table and trailing `finally` block fall within the verified range `0x00557918–0x00557D67`. `verify.py` recompiles the source fresh and checks boundaries, all branches and relocations, then verifies bytes, report, and installed layer.

To edit color, shininess, or reflection policy, modify `LwoSurfaceImport.pas`, refresh the proof, and run the full build route in `decomp/README.md`. Behavior is verified against an owned test asset set containing an LWO material with base color, reflection, and a missing texture reference. Source edits and in-game testing of this scenario remain pending.
