unit GB0051D3BC;
//binds {"GB0051D3BC.TP.Destroy": 5371848}
//sym TX.Destroy
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$64-5] of Byte;
  F64: TObject;
  F68: Integer;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
destructor TX.Destroy;
begin
  inherited Destroy;
  if F64 <> nil then F64.Free;
  F68 := 0;
  F64 := nil;
end;
end.
