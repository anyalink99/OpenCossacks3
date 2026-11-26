unit GB00736AD8;
interface
type
TP00736AD8 = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP00736AD8)
  Pad0: array[0..$EC-5] of Byte;
  FEC: TObject;
  destructor Destroy; override;
end;
//BINDS {"GB00736AD8.TP00736AD8.Destroy": 5984708}
implementation
destructor TP00736AD8.Destroy; begin end;
destructor TX.Destroy;
begin
  inherited Destroy;
  FEC.Free;
end;
end.
