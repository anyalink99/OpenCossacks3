unit GB0051CF08;

{ _Unit186 (DScript program blocks): TDSProgramBlock.NewProgram (0051CF08) creates a routine of the block's program:
  unless the block is closed (flag 2), the name is already declared in the block, the kind is 3 or 4, or a function
  (kind 1) has no result type, it creates a TDSProgram with the flags [7], the block as its owner and the block's
  program object, and adds it to the block's functions. Round 142's body with the class layouts of the accepted
  dsBase revision (XDMScript, TDSBaseObject .. TDSTypeCompileBase) and of the accepted DsBlockScope (the block's
  children list at 60 and its program object at 64) instead of the round's field view, and the flags written as the
  set literal [7] (the routine's literal pool 0x51CF84) instead of the round's dep_<VA> constant. }

interface

type
  TDSFunctionFlags = set of 0..31;

  { dsBase.TDSBaseObject (VMT 0x51EC38, size 0x18); the flags at 10 are a 4-byte set (bit 2 tested here) }
  TDSBaseObject = class(TObject)
  private
    FName: string;                                      { 04 }
    FOwner: TDSBaseObject;                              { 08 }
    FTag: Integer;                                      { 0C }
    FFlags: TDSFunctionFlags;                           { 10 }
    FAddress: Pointer;                                  { 14 }
  public
    function dep_0051FC68(P: TObject): TObject;         { find a declared name }
  end;

  { dsBase.TDSTypeBase (VMT 0x51ED7C, size 0x34) }
  TDSTypeBase = class(TDSBaseObject)
  private
    FFunctions: TObject;                                { 18 }
    FMethods: TObject;                                  { 1C }
    FConstants: TObject;                                { 20 }
    FTypes: TObject;                                    { 24 }
    FValue28: Integer;                                  { 28 }
    FKind: Byte;                                        { 2C }
    FSigned: Boolean;                                   { 2D }
    FSize: Integer;                                     { 30 }
  public
    procedure dep_005203B8(O: TObject);                 { add a function }
  end;

  { dsBase.TDSLabel (VMT 0x51EF40, size 0x38) }
  TDSLabel = class(TDSTypeBase)
  private
    FMarked: Boolean;                                   { 34 }
  end;

  { dsBase.TDSFunction (VMT 0x51EFE8, size 0x44) }
  TDSFunction = class(TDSLabel)
  private
    FArguments: TObject;                                { 38 }
    FResult: TDSBaseObject;                             { 3C }
    FFunctionKind: Byte;                                { 40 }
  end;

  { dsBase.TDSTypeCompileBase (VMT 0x51F094, size 0x60) }
  TDSTypeCompileBase = class(TDSFunction)
  private
    FText: string;                                      { 44 }
    FTextOwner: Pointer;                                { 48 }
    FDataBlock: Pointer;                                { 4C }
    FMembers: TObject;                                  { 50 }
    FCopy: Pointer;                                     { 54 }
    FCopied: Boolean;                                   { 58 }
    FDataSize: Integer;                                 { 5C }
  end;

  { _Unit186.TDSProgram (VMT 0x51CAFC, size 0x80; the TC<VMT-76 slot> name binds its class reference) }
  TC0051CAB0 = class(TDSTypeCompileBase)
  public
    constructor dep_0051D350(P: TObject; Flags: TDSFunctionFlags; O: TObject; A: TObject; B: Byte;
      Proc: TDSTypeCompileBase);
  end;
  TDSProgram = TC0051CAB0;

  { _Unit186.TDSProgramBlock (VMT 0x51CA44, size 0x68) }
  TDSProgramBlock = class(TDSTypeCompileBase)
  private
    FChildren: TObject;                                 { 60 }
    FProgram: TDSTypeCompileBase;                       { 64 }
  public
    function NewProgram(P: TObject; A: TObject; B: Byte): TObject;
  end;

implementation

function TDSBaseObject.dep_0051FC68(P: TObject): TObject; begin Result := nil; end;
procedure TDSTypeBase.dep_005203B8(O: TObject); begin end;
constructor TC0051CAB0.dep_0051D350(P: TObject; Flags: TDSFunctionFlags; O: TObject; A: TObject; B: Byte;
  Proc: TDSTypeCompileBase); begin end;

function TDSProgramBlock.NewProgram(P: TObject; A: TObject; B: Byte): TObject;
var AA: Pointer absolute A; R: TObject; RA: Pointer absolute R;
begin
  R := nil;
  if not (2 in FFlags) and (dep_0051FC68(P) = nil) and not (B in [3, 4]) then
    if (B <> 1) or (A <> nil) then begin
      P := TDSProgram.dep_0051D350(P, [7], Self, A, B, FProgram);
      if P <> nil then
        dep_005203B8(P);
      R := P;
    end;
  Result := R;
end;

end.
