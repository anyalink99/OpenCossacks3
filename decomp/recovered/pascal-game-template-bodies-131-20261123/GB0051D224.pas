//binds {"GB0051D224.TP0051D224.Create": 5371668}
unit GB0051D224;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, e15, e16, e17, e18, e19, e20, e21, e22, e23, e24, e25, e26, e27, e28, e29, e30, e31);
TSet = set of TE;
TSet2 = set of 0..31;
TPoint = record X, Y: Integer; end;
TP0051D224 = class(TObject)
  constructor Create(AOwner: TObject; Opts: TSet; P: Integer);
end;
TD0051CBE4 = class(TObject)
  constructor dep_0051CBE4(AOwner: TObject; B: TObject);
end; TD0051CBE4C = class of TD0051CBE4;
TCnt = class(TObject)
  procedure V0; virtual;
  function V1: Integer; virtual;
end;
TW3C = class(TObject)
  function dep_0051F2A8: Boolean;
  function dep_0051F32C: Boolean;
  function dep_0051F36C: Boolean;
end;
TV0051D224 = class(TP0051D224)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TW3C;
  Pad1: array[0..$64-$40-1] of Byte;
  F64: TD0051CBE4;
  F68: TD0051CBE4;
  F6C: TCnt;
  F70: Integer;
  F74: TObject;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  function V11(const Name: AnsiString; Flags: TSet; O: TObject; I: Integer; const P: TPoint): TObject; virtual;
  function dep_00520F9C(const Name: AnsiString; Flags: TSet; O: TObject; I: Integer; const P: TPoint): TObject;
  constructor Create(AOwner: TObject; Opts: TSet; P: Integer);
end;
var dep_0051C9F8: TD0051CBE4C;
function dep_00407E5C(X, Y: Integer): TPoint;
implementation
constructor TP0051D224.Create(AOwner: TObject; Opts: TSet; P: Integer); begin end;
constructor TD0051CBE4.dep_0051CBE4(AOwner: TObject; B: TObject); begin end;
procedure TCnt.V0; begin end;
function TCnt.V1: Integer; begin Result := 0; end;
function TW3C.dep_0051F2A8: Boolean; begin Result := False; end;
function TW3C.dep_0051F32C: Boolean; begin Result := False; end;
function TW3C.dep_0051F36C: Boolean; begin Result := False; end;
procedure TV0051D224.V0; begin end; procedure TV0051D224.V1; begin end; procedure TV0051D224.V2; begin end;
procedure TV0051D224.V3; begin end; procedure TV0051D224.V4; begin end; procedure TV0051D224.V5; begin end;
procedure TV0051D224.V6; begin end; procedure TV0051D224.V7; begin end; procedure TV0051D224.V8; begin end;
procedure TV0051D224.V9; begin end; procedure TV0051D224.V10; begin end;
function TV0051D224.V11(const Name: AnsiString; Flags: TSet; O: TObject; I: Integer; const P: TPoint): TObject; begin Result := nil; end;
function TV0051D224.dep_00520F9C(const Name: AnsiString; Flags: TSet; O: TObject; I: Integer; const P: TPoint): TObject; begin Result := nil; end;
function dep_00407E5C(X, Y: Integer): TPoint; begin end;
constructor TV0051D224.Create(AOwner: TObject; Opts: TSet; P: Integer);
const SResult = 'result';
begin
  F64 := dep_0051C9F8.dep_0051CBE4(Self, Self);
  F68 := F64;
  Opts := Opts - [e3, e4, e5, e9];
  inherited Create(AOwner, Opts, P);
  if F6C <> nil then F70 := F6C.V1 + 1 else F70 := 0;
  if F3C <> nil then
    if F3C.dep_0051F2A8 or F3C.dep_0051F32C or F3C.dep_0051F36C then
      F74 := dep_00520F9C(SResult, [e4, e5], F3C, 0, dep_00407E5C(0, 0))
    else
      F74 := V11(SResult, [], F3C, 0, dep_00407E5C(0, 0));
end;
end.
