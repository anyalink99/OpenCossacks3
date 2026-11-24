unit GB006CA87C;
interface
type
TW006CA87C_0 = class;
TV006CA87C = class;
TW006CA87C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006CA87C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  Pad1: array[0..47] of Byte;
  F50: AnsiString;
  procedure sub_006CA87C(A: TW006CA87C_0; var B: AnsiString);
end;
implementation
function TW006CA87C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006CA87C.sub_006CA87C(A: TW006CA87C_0; var B: AnsiString);
begin
  if A.dep_0040BE30('OnInStartReachedState') then begin
B := F10;
end else begin
if A.dep_0040BE30('OnInEndReachedState') then begin
B := F14;
end else begin
if A.dep_0040BE30('OnOutStartReachedState') then begin
B := F18;
end else begin
if A.dep_0040BE30('OnOutEndReachedState') then begin
B := F1C;
end else begin
if A.dep_0040BE30('AnimNameOnly') then begin
B := F50;
end else begin
B := '';
end;
end;
end;
end;
end;
end;
end.
