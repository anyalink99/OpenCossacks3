# zlib 1.0.4 compression and decompression core

The nine C translation units implement the deflate compressor and inflate decoder used by Delphi 7 ZLib.pas. They come from the upstream zlib v1.0.4 tag with the three Delphi adaptations documented in the zlib-104 experiment. The Pascal stream wrapper supplies allocation callbacks and the two memory bridges. The source input inventory pins the files installed in this directory.

Set COSSACKS_BC50_ROOT to the Borland C++ 5.0 installation whose BCC32.EXE SHA-256 is 30740914bef525244166b5920cb404f27b3f7ef875c091f1088d8b47ac491ee5. The c-zlib104-core-20261124 verifier compiles each C file in a separate process. It links all OMF symbols, verifies the native relocation set and checks the entire 35080-byte code block, 1740-byte initialized data and 6532-byte virtual zero-fill. The production build installs the code block. The initialized data stays on its existing storage route, and the virtual BSS contributes no file bytes.

After a supported source edit, use the source-edit full-EXE workflow in CONTRIBUTING.md. The previous zlib-104 exact-core experiment exercised an edited compression level and a 16-case stream harness. Runtime behavior of the edited full game remains pending.
