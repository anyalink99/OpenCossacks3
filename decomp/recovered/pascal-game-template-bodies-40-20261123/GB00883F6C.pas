unit GB00883F6C;
interface
type
TV00883F6C = class;
TW00883F6C_1 = class;
TP00883F6C = class(TObject) destructor Destroy; override; end;
TV00883F6C = class(TP00883F6C)
  Pad0: array[0..155] of Byte;
  FA0: TW00883F6C_1;
  procedure dep_00884404;
  destructor Destroy; override;
end;
TW00883F6C_1 = class(TObject)

end;
implementation
procedure TV00883F6C.dep_00884404;
begin end;
destructor TP00883F6C.Destroy;
begin end;
destructor TV00883F6C.Destroy;
begin
  dep_00884404;
  FA0.Free;
  inherited Destroy;
end;
end.
