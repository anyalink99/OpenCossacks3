# Source revision: ReadOSWStruct in its real unit OSWSerializer, with the lexeme record TLexeme

No byte credit. The accepted row 0x898D6C (object-graph-04, 362 B, `C3OSWCodecs.ReadOSWStruct`) moves into one
revision layer whose unit is the real OSWSerializer (see
[the unit README](../../recovered/pascal-game-template-bodies-OSWSerializer-20261204/README.md)). The builder is
round 315's (as in the OSWUtils revision) with the names changed; verify.py is that revision's verifier with
COUNT/BYTES 1/362. The other 20 rows of object-graph-04 stay in pascal-osw-codecs.

Purpose: the revision's compile emits the record TypeInfo of the reader's local lexeme under the native name TLexeme
(native 0x898754, cell 0x898750: size 0x14, four AnsiString fields at 0/4/8/C); the accepted layer declares the same
record as `TOSWToken`, so no compiled TypeInfo carries the native name. The body's InitializeRecord/FinalizeRecord
calls reference it. A compiled-typeinfo-tails batch then pairs TLexeme by its declared name and owns its unowned tail
(size, managed field count, the four field entries).

Bindings: the line classifier 0x898844 and the child lookup 0x898C28 (accepted in object-graph-04, unchanged) as
dep_<VA> routines (targets.json); SysUtils.SameText and the TStrings virtual calls are stock.

Owner decisions used: B1 / Q-META12-1 (unit from the segment's TypeInfo: TOSWParserStruct's class TypeInfo names
OSWSerializer), V1 (dep_<VA> boundaries, META4's OSWPersistentClasses copied unchanged). Behavior and source-edit
tests: pending.
