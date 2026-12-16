# Indy Service Lookups by Name and Port

Two methods from editable `IdStackWindows.pas` contribute 483 unique bytes of the original EXE, of which 349 lie outside the prior pinned index.

Fresh Delphi 7 compilation and MAP confirm boundaries for both methods. Indy's 112-export table, loader routine indices and branches, and variable addresses confirm the Winsock slots used. The custom `array of PChar` descriptor is verified via Pascal, two Delphi dynamic-array operations, RTTI content, and relocations. The string loader relies on a binding pinned earlier in `zlib-104`. Dependencies themselves receive no credit.

Full CFG, ABI, relocations, post-replay bytes, and ownership intervals are recorded in `proof.json`. Fresh verification runs via `verify.py`. Edit and behavior checks remain open.
