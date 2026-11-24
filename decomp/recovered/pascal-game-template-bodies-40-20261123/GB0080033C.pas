unit GB0080033C;
interface
type
TV0080033C = class;
TW0080033C_1 = class;
TP0080033C = class(TObject) destructor Destroy; override; end;
TV0080033C = class(TP0080033C)
  Pad0: array[0..15] of Byte;
  F14: TW0080033C_1;
  procedure dep_00800278(P0: Integer);
  destructor Destroy; override;
end;
TW0080033C_1 = class(TObject)

end;
implementation
procedure TV0080033C.dep_00800278(P0: Integer);
begin end;
destructor TP0080033C.Destroy;
begin end;
destructor TV0080033C.Destroy;
begin
  dep_00800278(0);
  F14.Free;
  inherited Destroy;
end;
end.
