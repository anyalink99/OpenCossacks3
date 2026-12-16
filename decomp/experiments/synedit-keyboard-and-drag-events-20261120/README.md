# SynEdit Keyboard and Drag Events

Six bodies are installed from the upstream [SynEdit](../../recovered/pascal-ui-synedit-20261116c/upstream) units for keyboard handling, mouse button release, drag-and-drop, caret position, and display key names.

Fresh Delphi 7 compilation, MAP, and full CFG confirm the owners. Re-linking reproduces the native bytes. For event chains, two-pointer TMethod handlers and all dispatcher calls are confirmed. For MouseUp, enum ordinals and set values are verified. For key names, all 101 identifiers and strings as well as the numeric IntToStr overload are verified.

The bodies are wired into the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). The command table, global state, and external handlers retain their existing owners. Source-edit and behavior tests remain pending.
