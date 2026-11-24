unit GB00613F10;
interface
type
TW00613F10_0 = class;
TV00613F10 = class;
TW00613F10_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00613F10 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  procedure sub_00613F10(A: TW00613F10_0; var B: AnsiString);
end;
implementation
function TW00613F10_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00613F10.sub_00613F10(A: TW00613F10_0; var B: AnsiString);
begin
  if A.dep_0040BE30('PlayerRace') then begin
B := F10;
end else begin
if A.dep_0040BE30('PlayerName') then begin
B := F14;
end else begin
B := '';
end;
end;
end;
end.
