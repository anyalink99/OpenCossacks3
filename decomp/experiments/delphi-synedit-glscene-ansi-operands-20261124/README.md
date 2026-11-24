# SynEdit and GLScene string operands

Six complete immutable `AnsiString` records are regenerated from accepted SynEdit and GLScene Pascal sources. Fresh Delphi output, MAP entries, accepted full-body proof hashes and relocation operands independently establish which record each caller uses. The claimed 153 bytes include the signed reference counts, lengths and terminators.

The mixed builder restores each record from source fields with all 153 corresponding bytes in `opaque.bin` inverted.
