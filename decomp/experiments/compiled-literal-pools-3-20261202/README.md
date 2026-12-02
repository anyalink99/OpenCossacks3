# Literal pools from a fresh compile of the installed reader layers, batch 3

Method, discover.py, physical.py and verify.py of [compiled-literal-pools-20261201](../compiled-literal-pools-20261201/README.md),
unchanged except for the chunk prefix `compiled_literal_pools_3_31/` and the module name (as batch 2), applied to the
pools whose reading bodies were installed after batch 2 ran (rounds 339-347, wave 10).

**14 pieces, 530 B, read by 4 layers** (base b9b849314, inventory of the route-16 validation
`coverage30p16/physical`):

| VA | bytes | reader | layer |
| --- | ---: | --- | --- |
| 005355CA, 00535713, 00535730 | 47 | Compile (00534F30) | pascal-game-template-bodies-345 |
| 00535B11, 00535B5C | 127 | ParseStatement | pascal-game-template-bodies-339 |
| 00607E0B, 00607E18 | 37 | GetProcessDpiAwareness | pascal-game-template-bodies-344 |
| 008F1C69..008F1DA8 (7 pieces) | 319 | cossacks main block (008F1A08, d7-program-block-v1) | pascal-game-template-bodies-347 |

The 319 B are the whole post-body literal tail of the program block up to the end of CODE: the 3 B fill after the
terminal `call @Halt0`, the PChar texts 'UnicornStartup', 'Warning', the DEP message and 'Can not be run twice', the
AnsiString objects '-restart', 'Cossacks III' and ' ', their zero tails and the 2 B behind ' ' up to the CODE
virtual end. The program carrier (`cossacks.dpr`, output `cossacks.exe`) is a compilable layer of
compiled-typeinfo-tails-20261130's plan (origin recovered_pascal, profile
d7-save-closure-no-carrier-assert-literals-v1), and the main block's pinned width-less image_immediate patches
anchor the pieces at the compiled distance, exactly as for a library layer.

Every value is the reader layer's fresh DCC32 compile at the link-proof distance; native bytes only compared.
Not selected: 5 pieces / 50 B whose compiled bytes differ (0x407430, 0x537BAA, 0x5413AE, 0x848566, 0x85106C).
excluded-reservations.json is empty (no other actor's active claim; no other uninstalled proposal known at the run).
