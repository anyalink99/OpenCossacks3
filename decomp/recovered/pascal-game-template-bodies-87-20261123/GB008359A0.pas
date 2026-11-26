unit GB008359A0;
interface
type
TX = class;
TQ = class(TObject)
  F4: Integer;
  F8: Boolean;
  Pad0: array[0..$C-9-1] of Byte;
  FC: TObject;
end;
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  F4: Integer;
  F8: TObject;
  FC: TObject;
  Pad0: array[0..$2C-$10-1] of Byte;
  F2C: TQ;
  destructor Destroy; override;
end;
procedure dep_0089E038(O: TObject; X: TX);
implementation
procedure dep_0089E038(O: TObject; X: TX); begin end;
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  if FC <> nil then FC.Free;
  if F8 <> nil then F8.Free;
  if (F2C <> nil) and not F2C.F8 then dep_0089E038(F2C.FC, Self);
  inherited Destroy;
end;
end.
