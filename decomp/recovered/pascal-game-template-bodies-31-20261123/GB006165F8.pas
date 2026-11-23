unit GB006165F8;
interface
type
TW006165F8_0 = class;
TV006165F8 = class;
TW006165F8_2 = class;
TW006165F8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006165F8 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  Pad1: array[0..15] of Byte;
  F28: TW006165F8_2;
  function sub_006165F8(A: TW006165F8_0): Integer;
end;
TW006165F8_2 = class(TObject)
  function dep_00617930(P0: TObject): Integer;
end;
implementation
function TW006165F8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TW006165F8_2.dep_00617930(P0: TObject): Integer;
begin Result := 0; end;
function TV006165F8.sub_006165F8(A: TW006165F8_0): Integer;
begin
  if A.dep_0040BE30('StackInd') then begin
Result := F10;
Exit;
end;
  if A.dep_0040BE30('ValInt') then begin
Result := F14;
end else begin
Result := F28.dep_00617930(A);
end;
end;
end.
