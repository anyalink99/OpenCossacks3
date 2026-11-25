# String literals from stock Delphi VCL units

This round installs 74 string records referenced by the stock Delphi VCL and its companion units. Most are dynamic API names in UxTheme or FlatSB or literals used by the standard picture dialogs. The installed records retain their Delphi `PAnsiChar` or `AnsiString` layout.

Each Pascal unit is matched in full to the archived Delphi 7 source. The verifier freshly compiles the consumers and checks their MAP entries, complete accepted body hashes, and direct or indirect relocations to the string records. It covers the exact terminators and the headers of managed strings.

The mixed builder restores all 1,341 selected bytes from source fields after those template bytes are inverted. Those bytes are credited once. Runtime and source-edit validation are pending.
