unit GB00769CD4;
//binds {"GB00769CD4.TP.Destroy": 5935236}
//sym TX.Destroy
interface
type
TP = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP)
  Pad0: array[0..$280-5] of Byte;
  F280: TObject;
  procedure dep_00769FD0;
  destructor Destroy; override;
end;
implementation
destructor TP.Destroy; begin end;
procedure TX.dep_00769FD0; begin end;
destructor TX.Destroy;
begin
  dep_00769FD0;
  inherited Destroy;
  F280.Free;
end;
end.
