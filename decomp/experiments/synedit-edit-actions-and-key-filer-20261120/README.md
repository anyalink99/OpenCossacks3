# SynEdit Edit Commands and Keystroke Serialization

Eight bodies are installed from the upstream [SynEdit](../../recovered/pascal-ui-synedit-20261116c/upstream) units. They handle cut, paste, clear, and undo commands, action menus, double-click, and saving keystroke changes.

The batch verifies fresh Delphi MAP, full CFG, and byte-exact replay after relocations. Dynamic method tables and Delphi declarations confirm the message handlers. For word selection, passing both TBufferCoord fields is confirmed across two independent call sites. Reading and writing keystroke lists are bound to typed TReader and TWriter procedures.

The installed bodies are included in the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). Internal implementations of several commands continue to execute at their native addresses. Behavior and source-edit checks remain pending.
