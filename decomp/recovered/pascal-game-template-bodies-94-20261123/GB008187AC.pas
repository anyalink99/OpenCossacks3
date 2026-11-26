unit GB008187AC;
interface
type
TF = class(TObject)
  procedure dep_0089E1B4;
end;
TX = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: TF;
  F20: TObject;
  destructor Destroy; override;
end;
implementation
procedure TF.dep_0089E1B4; begin end;
destructor TX.Destroy;
begin
  F1C.dep_0089E1B4;
  F20.Free;
  inherited;
end;
end.
