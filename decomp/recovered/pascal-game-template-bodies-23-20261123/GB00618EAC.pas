unit GB00618EAC;
interface
type
TW00618EAC_0 = class;
TV00618EAC = class;
TW00618EAC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00618EAC = class(TObject)
  Pad0: array[0..24] of Byte;
  F1D: Byte;
  procedure dep_00618CC8(P0: Byte);
  procedure sub_00618EAC(A: TW00618EAC_0; B: Byte);
end;
implementation
function TW00618EAC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00618EAC.dep_00618CC8(P0: Byte);
begin end;
procedure TV00618EAC.sub_00618EAC(A: TW00618EAC_0; B: Byte);
begin
  if A.dep_0040BE30('Enabled') then begin
F1D := B;
end else begin
if not A.dep_0040BE30('Static') then Exit;
dep_00618CC8(B);
end;
end;
end.
