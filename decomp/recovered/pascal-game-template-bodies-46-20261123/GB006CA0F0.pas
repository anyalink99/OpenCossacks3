unit GB006CA0F0;
interface
type
TW006CA0F0_0 = class;
TV006CA0F0 = class;
TW006CA0F0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006CA0F0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  Pad1: array[0..47] of Byte;
  F50: AnsiString;
  procedure sub_006CA0F0(A: TW006CA0F0_0; B: AnsiString);
end;
implementation
function TW006CA0F0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006CA0F0.sub_006CA0F0(A: TW006CA0F0_0; B: AnsiString);
begin
  if A.dep_0040BE30('OnInStartReachedState') then begin
F10 := B;
end else begin
if A.dep_0040BE30('OnInEndReachedState') then begin
F14 := B;
end else begin
if A.dep_0040BE30('OnOutStartReachedState') then begin
F18 := B;
end else begin
if A.dep_0040BE30('OnOutEndReachedState') then begin
F1C := B;
end else begin
if not A.dep_0040BE30('AnimNameOnly') then Exit;
F50 := B;
end;
end;
end;
end;
end;
end.
