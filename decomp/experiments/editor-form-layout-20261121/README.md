# AIX Editor and Delphi Web Script Debugger Form Layouts

`source-editor-layouts` exposes properties, child components, menus, handlers, and layout for two forms. The `Bitmap = {}` property serves as the boundary with the original image list. The game build installs two separate sections of each form while preserving the existing image list between them.

`verify.py` compiles the Delphi 7 converter, serializes both forms, locates the property boundary from the stream structure, and assembles four NASM sections. Any corruption of original bytes in these sections is fully reversed. Verification compares the reconstructed forms against the named PE resources. The serialized type, size, and payload of both bitmaps are excluded from credit. Launching the editors in-game remains pending.
