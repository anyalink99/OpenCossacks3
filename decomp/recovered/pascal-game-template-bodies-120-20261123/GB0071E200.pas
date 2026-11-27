unit GB0071E200;
interface
type
TE8 = class(TObject)
  Pad0: array[4..$117] of Byte;
  F118: Single;
end;
TG = class(TObject)
  Pad0: array[4..$D3] of Byte;
  FD4, FD8: Integer;
  Pad1: array[$DC..$E7] of Byte;
  FE8: TE8;
end;
TF4 = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: Integer;
  Pad1: array[$20..$5B] of Byte;
  F5C, F60: Integer;
end;
TX = class(TObject)
  F4: TF4;
  Pad0: array[8..$2B] of Byte;
  F2C: Boolean;
  function dep_0071D89C: TG;
  procedure sub_0071E200(X, Y: Integer; var OX, OY);
end;
function dep_00439FEC(X: Extended): Integer;
function dep_004A6E54(V, A, B: Integer): Integer;
implementation
function TX.dep_0071D89C: TG; begin Result := nil; end;
function dep_00439FEC(X: Extended): Integer; begin Result := 0; end;
function dep_004A6E54(V, A, B: Integer): Integer; begin Result := 0; end;
procedure TX.sub_0071E200(X, Y: Integer; var OX, OY);
var W, H, B: Integer;
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  B := dep_00439FEC(dep_0071D89C.FE8.F118);
  if not F2C then
  begin
    Integer(OX) := F4.F5C + dep_00439FEC(X / (W / F4.F1C));
    Integer(OY) := F4.F5C + dep_00439FEC(Y / (H / F4.F1C));
    Integer(OX) := dep_004A6E54(Integer(OX), F4.F5C, F4.F60);
    Integer(OY) := dep_004A6E54(Integer(OY), F4.F5C, F4.F60);
  end
  else
  begin
    if X <= B then
      Integer(OX) := dep_00439FEC(X / (B / F4.F1C))
    else if W + B < X then
      Integer(OX) := dep_00439FEC((X - B - W) / (B / F4.F1C)) + F4.F1C * 2
    else
      Integer(OX) := dep_00439FEC((X - B) / (W / F4.F1C)) + F4.F1C;
    if Y <= B then
      Integer(OY) := dep_00439FEC(Y / (B / F4.F1C))
    else if H + B < Y then
      Integer(OY) := dep_00439FEC((Y - B - H) / (B / F4.F1C)) + F4.F1C * 2
    else
      Integer(OY) := dep_00439FEC((Y - B) / (H / F4.F1C)) + F4.F1C;
    Integer(OX) := dep_004A6E54(Integer(OX), F4.F5C, F4.F60);
    Integer(OY) := dep_004A6E54(Integer(OY), F4.F5C, F4.F60);
  end;
end;
end.
