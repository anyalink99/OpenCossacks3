# SynEdit selection primitives

The complete AnsiString and PChar selection setters and the caret-visibility
wrapper are compiled from the pinned SynEdit Pascal carrier. The clipboard
proof identifies their entry points. The verifier checks the string and
PChar ABIs, both cleanup frames, paired paint-lock and caret calls, and exact
replay of each installed method.

The nested text insertion and deletion routines and the full caret visibility
algorithm still use the native implementations through separately checked
calls. Source-edit and runtime behavior tests remain pending.
