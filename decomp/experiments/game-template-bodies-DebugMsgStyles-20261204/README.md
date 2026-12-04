# Source revision: the debug unit finalization with its nine message-style records as initialized typed constants

No byte credit. The accepted row 0x8D0030 (round 160, 334 B, `GB008D0030.Finalization`, IDR `debug.Finalization`)
moves into the revision layer
[pascal-game-template-bodies-DebugMsgStyles-20261204](../../recovered/pascal-game-template-bodies-DebugMsgStyles-20261204/README.md)
whose unit is debug (PACKAGEINFO/IDR). The round declared the nine TMsgStyle records (record name from its TypeInfo
0x8CDA30) 0x8FB83C..0x8FB8A7 as zero `dep_<VA>` typed constants; the revision gives them descriptive names
(MsgStyleNormal, ...Error, ...Info, ...Assert, ...Timer, ...Block, ...Log, ...Err, ...Tim) and their native values: two
colour integers and the tag string ('NORMAL', 'ERROR', 'INFO', 'ASSERT', 'TIMER', 'BLOCK', 'LOG', 'ERR', 'TIM')
(owner decision Q-DATA9-1: identifiers not evidenced - value, type and placement proved by the compile). The
finalization releases them through FinalizeRecord exactly as natively. The builder is round 315's with the names
changed; verify.py is the FastcodeVendor revision's verifier with COUNT/BYTES 1/334. Purpose: the records' unowned
fields (initialized-globals routes) and the tag literals (compiled-literal-pools-7). Behavior and source-edit tests: pending.
