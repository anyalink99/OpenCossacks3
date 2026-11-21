# Delphi startup and teardown slots

Five complete Delphi bodies enter the mixed build. The Classes initializer
and finalizer account for 319 bytes. SynEditKeyCmds, SynHighlighterPas, and
FlatSB contribute another 70 bytes.

The verifier pairs each entry with its Delphi startup table slot and explicit
Pascal source statements. It checks the unit counter shared by each
initialization/finalization pair, synchronized Classes objects and thread
storage, the narrow unload callback overloads, and SynEdit's command RTTI
and registration callbacks. The linked code retains the existing objects
and native entry addresses for dependencies.

The exact postfix replay is reproducible through verify.py. To exercise an
edit, use the mixed project build entry and test module startup/teardown,
class registration, synchronized callbacks and Pascal highlighter setup.
Source-edit and in-game tests are pending.
