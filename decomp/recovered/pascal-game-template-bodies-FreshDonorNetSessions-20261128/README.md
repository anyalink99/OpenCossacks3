# Network session error and termination callbacks

These two network session callbacks follow the control flow of the proved DoLanOnLoaded routine at 007365B0. Each calls its own preliminary native callback. An object in state 2 invokes the distinct GUI notification for that event. The exception branch reports DoLanError or DoLanTerminated and calls the existing recovery method.

The receiver, associated network state, GUI object, and opaque callback argument are borrowed. The routine owns the temporary AnsiString for logging. The borrowed views describe only the fields used by these bodies.

The accepted OnLoaded implementation supplies the source body. The independent native entries, their distinct direct-call targets and the NUL-terminated text in their Delphi string records identify the two siblings. Fresh verification checks each MAP body, its reachable multi-frame exception CFG, typed relocation fields, interval ownership and exact replay.

Use the source-edit workflow in CONTRIBUTING.md to build edits to the callback conditions or messages. Edited-image and game runtime checks are pending.
