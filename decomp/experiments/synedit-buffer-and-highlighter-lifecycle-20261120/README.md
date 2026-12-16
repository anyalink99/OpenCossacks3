# SynEdit Buffers, Highlighting, and Lifecycle

Wired sixteen bodies from [SynEdit](../../recovered/pascal-ui-synedit-20261116c/upstream) source modules covering line storage, file loading, undo-buffer clearing, highlighter changes, window parameters, and object teardown.

Every body passed fresh Delphi 7 compilation, MAP and full CFG comparison, ownership checks, and byte-exact replay after relocations. Line storage confirmed a 20-byte Delphi record containing an `AnsiString` field. The inherited destructor is bound via `TPersistent`'s VMT. The window-style flag was traced to `GetVersion`. Previously confirmed native bodies were re-checked by hash and instruction structure.

Bodies are wired into the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). Windows settings, RTTI data, and native handlers retain their existing owners. Edit and behavior tests remain pending.
