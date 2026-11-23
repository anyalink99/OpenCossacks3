unit GB006C9EE0;
interface
type
TW006C9EE0_0 = class;
TV006C9EE0 = class;
TW006C9EE0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006C9EE0 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  procedure sub_006C9EE0(A: TW006C9EE0_0; B: Integer);
end;
implementation
function TW006C9EE0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006C9EE0.sub_006C9EE0(A: TW006C9EE0_0; B: Integer);
begin
  if A.dep_0040BE30('AnimIndOnly') then begin
F54 := B;
end else begin
if A.dep_0040BE30('AnimStartFrame') then begin
F58 := B;
end else begin
if not A.dep_0040BE30('AnimEndFrame') then Exit;
F5C := B;
end;
end;
end;
end.
