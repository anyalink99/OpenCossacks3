unit GB004CD22C;
//M TX.Create
//B TP.Create=4C96F4
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TP = class(TObject)
  constructor Create;
end;
T48 = class(TObject)
  procedure dep_00890910(const V: TVec4);
end;
TX = class(TP)
  Pad0: array[0..$48-$4-1] of Byte;
  F48: T48;
  Pad1: array[0..$A0-$4C-1] of Byte;
  FA0: Single;
  FA4: Single;
  FA8: Single;
  FAC: Single;
  Pad2: array[0..$C8-$B0-1] of Byte;
  FC8: Boolean;
  FCC: Single;
  FD0: Single;
  constructor Create;
end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
implementation
constructor TP.Create; begin end;
procedure T48.dep_00890910(const V: TVec4); begin end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
constructor TX.Create;
begin
  inherited Create;
  FA0 := 50;
  FA4 := 100;
  FAC := 1;
  F48.dep_00890910(dep_004A21E8(0, 0, -1, 0));
  FC8 := False;
  FCC := 1;
  FD0 := 1;
end;
end.
