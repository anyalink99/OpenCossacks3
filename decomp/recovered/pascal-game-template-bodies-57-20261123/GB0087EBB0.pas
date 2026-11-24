unit GB0087EBB0;
interface
type
TW0087EBB0_0 = class;
TV0087EBB0 = class;
TW0087EBB0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0087EBB0 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: Boolean;
  F3D: Boolean;
  F3E: Boolean;
  F3F: Boolean;
  procedure sub_0087EBB0(A: TW0087EBB0_0; B: Byte);
end;
implementation
function TW0087EBB0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0087EBB0.sub_0087EBB0(A: TW0087EBB0_0; B: Byte);
begin
  if A.dep_0040BE30('Core') then begin
F3C := Boolean(B);
end else begin
if A.dep_0040BE30('Glow') then begin
F3D := Boolean(B);
end else begin
if A.dep_0040BE30('ZWrite') then begin
F3E := Boolean(B);
end else begin
if not A.dep_0040BE30('ZTest') then Exit;
F3F := Boolean(B);
end;
end;
end;
end;
end.
