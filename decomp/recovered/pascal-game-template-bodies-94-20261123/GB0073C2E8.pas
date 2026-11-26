unit GB0073C2E8;
interface
type
TF = class(TObject)
  procedure dep_0089E1B4;
end;
TX = class(TObject)
  Pad0: array[0..$164-5] of Byte;
  F164: TObject;
  Pad1: array[0..$2EC-$168-1] of Byte;
  F2EC: TF;
  destructor Destroy; override;
end;
implementation
procedure TF.dep_0089E1B4; begin end;
destructor TX.Destroy;
begin
  F164.Destroy;
  F2EC.dep_0089E1B4;
  inherited;
end;
end.
