# GB0051CF08 program-block routine factory (source revision, no byte credit)

`GB0051CF08.pas` holds round 142's routine 0x51CF08 as `TDSProgramBlock.NewProgram` (VMT 0x51CA44, size 0x68) with
complete field layouts instead of the round's field view (`Pad0` array): TDSBaseObject .. TDSTypeCompileBase as in the
accepted dsBase of the XDMScript revision (flags at 10 as a 4-byte set: the routine tests bit 2), the block's children
list at 60 and its program object at 64 as in the accepted DsBlockScope (pascal-ds-block-scope: CreateBlock stores the
program, NewChild passes it on). The routine flags are the set literal `[7]` (the routine's literal pool 0x51CF84)
instead of the `dep_0051CF84` constant. The body's statements are the round's. Eliminated dependencies: the view TX and
the constant stand-in. Remaining boundaries (V1): dsBase's 0x51FC68/0x5203B8 and TDSProgram.Create 0x51D350.
Behavior and source-edit tests: pending.
