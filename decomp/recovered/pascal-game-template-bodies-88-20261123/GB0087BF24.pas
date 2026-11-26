unit GB0087BF24;
//sym TX.sub_0087BF24
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TX = class(TObject)
  Pad: array[0..$68-5] of Byte;
  F68: TVec4;
  F78: TVec4;
  Pad2: array[0..$C4-$88-1] of Byte;
  FC4: TVec4;
  FD4: TVec4;
  procedure sub_0087BF24(const Name: AnsiString; A, B, C, D: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_004A21E8(A, B, C, D: Single): TVec4;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_004A21E8(A, B, C, D: Single): TVec4; begin end;
procedure TX.sub_0087BF24(const Name: AnsiString; A, B, C, D: Single);
begin
  if dep_0040BE30(Name, 'ColorStart') then
    FC4 := dep_004A21E8(A, B, C, D)
  else if dep_0040BE30(Name, 'ColorEnd') then
    FD4 := dep_004A21E8(A, B, C, D)
  else if dep_0040BE30(Name, 'Direction') then
    F68 := dep_004A21E8(A, B, C, D)
  else if dep_0040BE30(Name, 'Up') then
    F78 := dep_004A21E8(A, B, C, D);
end;
end.
