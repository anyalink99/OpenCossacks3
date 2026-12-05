# Real unit OSWSerializer for one accepted body (source revision, no byte credit)

`OSWSerializer.pas` declares the recursive struct reader ReadOSWStruct (0x898D6C, 362 B, accepted in object-graph-04
as `C3OSWCodecs.ReadOSWStruct`) in its real unit OSWSerializer, with its local lexeme under the native record name
TLexeme. Unit evidence: IDR puts the reader, the line classifier 0x898844, the child lookup 0x898C28, the parser
constructor/destructor 0x8986C0/0x898714 and TOSWParserStruct's VMT method 0x8957C4 in one unit segment (_Unit93),
and TOSWParserStruct's class TypeInfo (VMT 0x894E08) names the unit OSWSerializer (owner decisions B1/Q-META12-1;
detached-class-type-headers-20261128 records the same unit).

TLexeme: native record TypeInfo 0x898754 (size 0x14, four AnsiString fields at 0/4/8/C), placed between
TOSWParserEx.Destroy and the routine 0x898788, so the record is declared in the implementation. It is the accepted
C3OSWCodecs.TOSWToken (object-graph-04 checks both descriptors); its field names and the Byte kind at 0x10 are kept
(record field names do not reach the image).

Types: TOSWParserStruct (size 0x1C) and TOSWParserEx (size 0x10) with the layouts of the accepted C3 views
(C3CastleImport, C3OSWCodecs), F-prefixed; the names of fields without RTTI are invented and do not reach the image
(the evidence for each field is in the unit's header comment). OSWPersistentClasses is META4's declaration, copied
unchanged. The class methods are outside this description.

Boundaries: the line classifier 0x898844 and the child lookup 0x898C28 as dep_<VA> routines (targets.json).
Eliminated dependency: the C3OSWCodecs/C3CastleImport views for this body. Remaining: the other OSWSerializer
routines in their layers (object-graph-04 and others); the parser classes' methods. Behavior and source-edit tests:
pending.
