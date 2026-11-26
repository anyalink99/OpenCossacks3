unit GB00840FF4;
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TObject;
  F20: Integer;
  F24: TObject;
  F28: Integer;
  F2C: TObject;
  F30: TObject;
  F34: TObject;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  F1C.Free;
  F24.Free;
  if F2C <> nil then F2C.Free;
  if F30 <> nil then F30.Free;
  if F34 <> nil then F34.Free;
  inherited Destroy;
end;
end.
