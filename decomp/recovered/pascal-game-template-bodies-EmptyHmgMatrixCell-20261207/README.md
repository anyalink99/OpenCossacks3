# Dynamic uniform constructor 0x858AF0 (source revision, no byte credit)

Round 82's `GB00858AF0.pas` read the import cell 0x8FCCEC as its own pointer variable (`dep_008FCCEC: PR64`,
`F8 := dep_008FCCEC^`). The revision declares the pointee where it lives, as GLScene's typed constant
`EmptyHmgMatrix: THomogeneousMatrix` (zero matrix; the owned object 0x8F4B84, compiled-data-values-20261130) in the
companion GC00858AF0, and copies it directly (`F8 := EmptyHmgMatrix`); the compiler reads it through the import cell.
The compiled cell then points to a public DATA object named like the owner record (IG25 rule, COORDINATOR Q-MAP2-1).
Eliminated dependency: `dep_008FCCEC` (in this unit). Behavior and source-edit tests: pending.
