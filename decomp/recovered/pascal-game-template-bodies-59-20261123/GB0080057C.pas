unit GB0080057C;
interface
type
TW0080057C_0 = class;
TW0080057C_1 = class;
TV0080057C = class;
TW0080057C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW0080057C_1 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: Single;
  procedure dep_007FF9E8(P0: Single);
  procedure dep_007FFA28(P0: Single);
  procedure dep_007FEE5C(P0: Single);
  procedure dep_007FEE94(P0: Single);
end;
TV0080057C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0080057C_1;
  procedure sub_0080057C(A: TW0080057C_0; B: Integer; S0: Single);
end;
implementation
function TW0080057C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW0080057C_1.dep_007FF9E8(P0: Single);
begin end;
procedure TW0080057C_1.dep_007FFA28(P0: Single);
begin end;
procedure TW0080057C_1.dep_007FEE5C(P0: Single);
begin end;
procedure TW0080057C_1.dep_007FEE94(P0: Single);
begin end;
procedure TV0080057C.sub_0080057C(A: TW0080057C_0; B: Integer; S0: Single);
begin
  if A.dep_0040BE30('Opacity') then begin
F14.FC0 := S0;
end else begin
if A.dep_0040BE30('AtmosphereRadius') then begin
F14.dep_007FF9E8(S0);
end else begin
if A.dep_0040BE30('PlanetRadius') then begin
F14.dep_007FFA28(S0);
end else begin
if A.dep_0040BE30('OptimalAtmosphere') then begin
F14.dep_007FEE5C(S0);
end else begin
if not A.dep_0040BE30('OptimalAtmosphere2') then Exit;
F14.dep_007FEE94(S0);
end;
end;
end;
end;
end;
end.
