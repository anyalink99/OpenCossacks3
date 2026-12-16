# Graphics Color and Charset Names

69 immutable Delphi AnsiStrings contribute 1,414 new bytes to the main build. These are entries from `Graphics.Colors` and `Graphics.FontCharsets`, including headers and null terminators. Value-and-pointer tables were accounted for earlier. One 15-byte entry crosses the boundary between two legacy NASM sections and remains open.

Fresh Delphi compilation confirms `TIdentMapEntry` order and values, both MAP symbols, and references from `ColorToIdent` and `CharsetToIdent`. Names are reconciled against source and full representations in both images. An isolated mixed build inverts all 1,414 bytes; enabling typed fields restores the image byte-for-byte.

Names are defined in `decomp/recovered/pascal-vcl-142/Graphics.pas`. Changing lengths requires re-checking boundaries and placement. Post-edit behavioral verification remains pending.
