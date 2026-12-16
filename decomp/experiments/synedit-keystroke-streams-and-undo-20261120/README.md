# SynEdit Keystroke Streams and Undo

Five bodies from [SynEdit.pas](../../recovered/pascal-ui-synedit-20261116c/upstream/SynEdit.pas) read and write added and removed keystrokes and perform grouped undo.

Fresh Pascal and MAP confirm these bodies, while previously verified call sites establish their native owners. For WriteAddedKeystrokes, two finally scopes are verified with both normal cleanup paths and both `@HandleFinally` transitions. The full CFG and relocations of each body reproduce the original image byte-for-byte. Keystroke collections and the undo stack are bound to typed native methods.

The bodies are wired into the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). The internal UndoItem and remaining storage owners remain native. Source-edit and behavior tests remain pending.
