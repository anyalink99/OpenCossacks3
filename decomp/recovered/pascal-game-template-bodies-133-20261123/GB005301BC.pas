unit GB005301BC;
interface
type
T10 = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
end;
T1C = class(TObject)
  Pad0: array[4..$0F] of Byte;
  F10: T10;
end;
T18 = class(TObject)
  function dep_0052E79C(X: Integer): T1C;
  function dep_0052E9EC: Integer;
  function dep_0052E9D8(I: Integer): T1C;
  function dep_0052E7BC: Boolean;
end;
T8 = class(TObject)
  Pad0: array[4..$0B] of Byte;
  FC: Integer;
end;
T588 = class(TObject)
  F4: Integer;
  F8: T8;
end;
TC00528F28 = class(TObject)
  constructor dep_005290E0;
end;
TC0052F114 = class(TObject)
  procedure dep_0052F2AC;
end;
TX = class(TObject)
  Pad0: array[4..$17] of Byte;
  F18: T18;
  F1C: T1C;
  F20: T1C;
  procedure V00(const S: string; A, B: Integer); virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  function dep_0052F550: Integer;
  function dep_0052F588: T588;
  function dep_0052F560: Integer;
  function dep_00534A04: Boolean;
  function dep_00534CB4: Boolean;
  function dep_0052FBAC(B: TC0052F114; C: T1C; A: TC00528F28; Z: Integer; var L: Integer): Boolean;
  function sub_005301BC: Boolean;
end;
implementation
procedure T10.V00; begin end; procedure T10.V04; begin end; procedure T10.V08; begin end; procedure T10.V0C; begin end;
procedure T10.V10; begin end; procedure T10.V14; begin end; procedure T10.V18; begin end; procedure T10.V1C; begin end;
procedure T10.V20; begin end; procedure T10.V24; begin end; procedure T10.V28; begin end; procedure T10.V2C; begin end;
procedure T10.V30; begin end; procedure T10.V34; begin end; procedure T10.V38; begin end; procedure T10.V3C; begin end;
procedure T10.V40; begin end; procedure T10.V44; begin end; procedure T10.V48; begin end; procedure T10.V4C; begin end;
function T18.dep_0052E79C(X: Integer): T1C; begin Result := nil; end;
function T18.dep_0052E9EC: Integer; begin Result := 0; end;
function T18.dep_0052E9D8(I: Integer): T1C; begin Result := nil; end;
function T18.dep_0052E7BC: Boolean; begin Result := False; end;
constructor TC00528F28.dep_005290E0; begin end;
procedure TC0052F114.dep_0052F2AC; begin end;
procedure TX.V00(const S: string; A, B: Integer); begin end;
procedure TX.V04; begin end; procedure TX.V08; begin end; procedure TX.V0C; begin end;
procedure TX.V10; begin end; procedure TX.V14; begin end; procedure TX.V18; begin end; procedure TX.V1C; begin end;
procedure TX.V20; begin end;
function TX.dep_0052F550: Integer; begin Result := 0; end;
function TX.dep_0052F588: T588; begin Result := nil; end;
function TX.dep_0052F560: Integer; begin Result := 0; end;
function TX.dep_00534A04: Boolean; begin Result := False; end;
function TX.dep_00534CB4: Boolean; begin Result := False; end;
function TX.dep_0052FBAC(B: TC0052F114; C: T1C; A: TC00528F28; Z: Integer; var L: Integer): Boolean; begin Result := False; end;
function TX.sub_005301BC: Boolean;
const SInt = 'Internal error: Line: %d, Column: %d: Unknown error category';
var L0, I: Integer; A: TC00528F28; B: TC0052F114; X: T1C;
begin
  Result := False;
  if dep_0052F550 = 0 then Exit;
  if dep_0052F588.F8.FC > 0 then
  begin
    V00(SInt, 0, 0);
    Exit;
  end;
  if dep_0052F560 <> 0 then
  begin
    if not dep_00534A04 then Exit;
    if not dep_00534CB4 then
    begin
      V00(SInt, 0, 0);
      Exit;
    end;
  end;
  F1C := F18.dep_0052E79C(dep_0052F550);
  F20 := F1C;
  if F1C <> nil then
  begin
    Result := True;
    Exit;
  end;
  V20;
  A := TC00528F28.dep_005290E0;
  B := TC0052F114.Create;
  Result := True;
  for I := 0 to F18.dep_0052E9EC - 1 do
  begin
    F1C := F18.dep_0052E9D8(I);
    L0 := 0;
    B.dep_0052F2AC;
    Result := dep_0052FBAC(B, F1C, A, 0, L0);
    F1C.F10.V4C;
    if not Result then Break;
  end;
  F1C := nil;
  B.Free;
  A.Free;
  if not Result then
  begin
    V00('Linking error: Post compilation error', 0, 0);
    Exit;
  end;
  if not F18.dep_0052E7BC then
  begin
    V00('Linking error: Linking error', 0, 0);
    Result := False;
  end
  else
    Result := True;
end;
end.
