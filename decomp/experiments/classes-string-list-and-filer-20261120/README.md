# Delphi Classes String Lists, File Streams, and Properties

17 bodies are enabled in [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas), including `TStringList` operations, `TStrings` load/save, stream signature checks, and component serialization methods.

Verification compiles Pascal with MAP, closes full CFGs, and replays relocations to exact machine-byte equality. For `TStringItem`, the eight-byte size, `AnsiString` field, and full system finalizer call are verified. Overloads of `TStrings.Error`, `TFileStream.Create`, and `TWriter.WriteInteger` are bound by body and ABI. The `TPF0` signature, error dialogs, and `Strings` property name are reconciled against the source and original image.

Full build and edit verification instructions are in [CONTRIBUTING.md](../../../CONTRIBUTING.md). Existing data, RTTI, and external calls remain with their prior owners. Edit and behavior checks remain pending.
