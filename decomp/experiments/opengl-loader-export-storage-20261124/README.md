# OpenGL and WGL entry point name storage

The mixed build assembles 1,140 PAnsiChar names from calls to `GLGetProcAddress` in [C3GLProcedures.pas](../../recovered/pascal-opengl/C3GLProcedures.pas). `ReadExtensions` and `ReadWGLExtensions` use these names at 1,142 sites. The two shared strings each have one physical owner. Character bytes and terminators account for 23,346 bytes.

The verifier reuses the [certified loader grammar, MAP and CFG](../opengl-loader-57/README.md). It checks the source hash, parses each method's ordered lookup statements, compares the compiled and native registries, verifies each installed relocation receipt against its frozen proof, and checks the literal, lookup call and destination operands. Direct driver calls and callback slot initialization remain external boundaries.

The new NASM producer preserves the previous producer's Pascal strings and splits its opaque reads at the GL fields. The verifier assembles the entire 64 KiB chunk with all 23,346 bytes poisoned in a private template. A one-character edit to `glBlendColor` changes exactly its expected byte.

From the repository root run `python decomp/experiments/opengl-loader-export-storage-20261124/verify.py` in the recovery environment. The ordinary mixed build uses the installed producer. An intentional fixed-length edit also requires consistent Pascal lookup text and a matching change to the emitted name in the producer before building with the project's allow-changes workflow. Source-edit validation in a complete EXE and real driver behavior remain pending for this storage change.
