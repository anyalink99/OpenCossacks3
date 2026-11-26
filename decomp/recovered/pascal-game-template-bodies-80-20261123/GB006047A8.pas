//6047A8 171 OSWMovement.TOSWPathNode.Create TV006047A8.Create
//binds {"GB006047A8.TP006047A8.Create": 4348400}
unit GB006047A8;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TP006047A8 = class(TObject)
  constructor Create;
end;
TV006047A8 = class(TP006047A8)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TVec4;
  F1C: TVec4;
  F2C: TVec4;
  F3C: Integer;
  constructor Create;
end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
implementation
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
constructor TP006047A8.Create; begin end;
constructor TV006047A8.Create;
begin
  inherited Create;
  FC := dep_004A21E8(0, 0, 0, 1);
  F2C := dep_004A21E8(0, 0, 0, 1);
  F1C := dep_004A21E8(1, 1, 1, 1);
  F3C := 0;
end;
end.
