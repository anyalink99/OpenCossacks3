# SynEdit editor and buffer callbacks

The pinned editor sources handle scroll timer dispatch, list buffer events,
bookmark options and bitmap glyph changes. Constructor code and relocations
verify the original callback slots and the paired BufferCoord result ABI.
The complete original event bodies are proved with fresh MAP and byte replay.
Editor behavior and source-edit checks remain pending.
