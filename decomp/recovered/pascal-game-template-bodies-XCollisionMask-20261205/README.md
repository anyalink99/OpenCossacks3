# Real unit XCollisionMask: the collision interface's constructor (source revision, no byte credit)

`XCollisionMask.pas` repeats the XWorld destructor revision's declarations of the real unit XCollisionMask (IDR
_Unit332; game-template-bodies-XWorldDestroy-20261204: six option enumerations, three sets, TXCollisionMask and
TXCollisionInterface with their complete field layouts from the unit's RTTI) with TXCollisionInterface's constructor
and one boundary declared, and implements one accepted body of round 81: GB0084A3E8 as TXCollisionInterface.Create
(0x84A3E8, 94 B; IDR name `_Unit332.TXCollisionInterface.Create`). The constructor clears World and Mask, creates the
path finder, gives it the interface (TXPath 0x08), sets ScaleFactor 1.0 and IsStanding False and calls 0x84A4F8, the
routine that clears the mask and resets the settings (name not evidenced: boundary dep_0084A4F8). Lab check (DCC32
7.0, layer flags): 34 instructions, 0 differences.

`XPath.pas` repeats the XPath revision's declarations of TXAStarList and TXPath (game-template-bodies-XPath-20261202)
with TXPath's constructor declared as the boundary of the native XPath.TXPath.Create (0x85BE1C) and its destructor
override (0x85BE98, that revision's installed body) declared for the class shape with an empty boundary body.
`OSWPersistentClasses.pas` is the XWorld destructor revision's copy (owner decision V1), unchanged.

Anonymous TypeInfo: XCollisionMask's TXCollisionMask `.1`, its grid `.2`/`.3`, TXCollisionInterface `.4` (as in the
XWorld destructor revision; this body links none of them); XPath's TXAStarList `.1`, TXPath `.2`, its cell array
`.3`, the element `.4` and the static array `.5` of its two list arrays, its path `.6`. The class reference
`TXPath.Create` links TXPath's VMT (no virtual methods of its own, the InitTable at the VMT as in the native
0x85BBF8), so the compile emits its InitTable and the records `.3`/`.4`/`.5`/`.6` (measured: native names, unit XPath,
`.5` tkArray size 8 with two elements `.4`); a compiled-typeinfo-tails batch with the InitTable witness (Q-ANONJ-2 /
Q-ANONL-1, COORDINATOR) then owns `.5`.

Boundaries (targets.json): XPath.TXPath.Create (0x85BE1C) and TXCollisionInterface.dep_0084A4F8 (0x84A4F8); the class
reference TXPath by d7-data-refs-v1 class_ref (real name and shape). Eliminated dependency: round 81's view of this
body (TX / TD0085BE1C, the class variable dep_0085BBAC and the gap fields). Remaining: the collision classes' other
routines (0x849FCC..0x84E2C0) stay in their template rounds; TXPath's constructor stays native. Behavior and
source-edit tests: pending.
