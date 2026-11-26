unit GB00875664;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TI = class(TObject)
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
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  function V50: TVec4; virtual;
end;
TX = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TI;
  function dep_004CA428: TVec4;
  function sub_00875664: TVec4;
end;
function dep_004A238C(const A, B: TVec4): TVec4;
procedure dep_004A35F4(var V: TVec4; S: Single);
implementation
procedure TI.V0; begin end;
procedure TI.V1; begin end;
procedure TI.V2; begin end;
procedure TI.V3; begin end;
procedure TI.V4; begin end;
procedure TI.V5; begin end;
procedure TI.V6; begin end;
procedure TI.V7; begin end;
procedure TI.V8; begin end;
procedure TI.V9; begin end;
procedure TI.V10; begin end;
procedure TI.V11; begin end;
procedure TI.V12; begin end;
procedure TI.V13; begin end;
procedure TI.V14; begin end;
procedure TI.V15; begin end;
procedure TI.V16; begin end;
procedure TI.V17; begin end;
procedure TI.V18; begin end;
procedure TI.V19; begin end;
function TI.V50: TVec4; begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TI; begin Result := nil; end;
function TX.dep_004CA428: TVec4; begin end;
function dep_004A238C(const A, B: TVec4): TVec4; begin end;
procedure dep_004A35F4(var V: TVec4; S: Single); begin end;
function TX.sub_00875664: TVec4;
var I: Integer;
begin
  if dep_004C9D90 > 0 then begin
    Result := dep_004C9D70(0).V50;
    for I := 1 to dep_004C9D90 - 1 do
      Result := dep_004A238C(Result, dep_004C9D70(I).V50);
    dep_004A35F4(Result, 1 / dep_004C9D90);
  end else
    Result := dep_004CA428;
end;
end.
