unit GB00530D0C;
interface
type
TSet = set of 0..31;
TPoint = record X, Y: Integer; end;
TF68 = class(TObject)
  function dep_0051F980: Pointer;
end;
TQ = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TF68;
end;
TV = class(TObject)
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
end;
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TObject;
  function dep_0052F560: TQ;
  function dep_0052F550: TV;
  function sub_00530D0C(P: TObject; B: LongBool): Boolean;
end;
function dep_00407E5C(X, Y: Integer): TPoint;
function dep_0040C758(P: Pointer): AnsiString;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
function TV.V11(const Name: AnsiString; Flags: TSet; O: TObject; I: Integer; const P: TPoint): TObject; begin Result := nil; end;
function TF68.dep_0051F980: Pointer; begin Result := nil; end;
function TX.dep_0052F560: TQ; begin Result := nil; end;
function TX.dep_0052F550: TV; begin Result := nil; end;
function dep_00407E5C(X, Y: Integer): TPoint; begin end;
function dep_0040C758(P: Pointer): AnsiString; begin end;
function TX.sub_00530D0C(P: TObject; B: LongBool): Boolean;
var F: TSet;
begin
  F28 := nil;
  if (P <> nil) and (dep_0052F560 <> nil) then begin
    F := [7, 9];
    if B then Include(F, 4);
    F28 := dep_0052F550.V11('@tmp' + dep_0040C758(dep_0052F560.F68) + dep_0040C758(dep_0052F560.F68.dep_0051F980), F, P, 0, dep_00407E5C(-1, -1));
  end;
  Result := F28 <> nil;
end;
end.
