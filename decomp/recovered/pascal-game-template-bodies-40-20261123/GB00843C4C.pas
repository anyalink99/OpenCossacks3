unit GB00843C4C;
interface
type
TV00843C4C = class;
TW00843C4C_1 = class;
TP00843C4C = class(TObject) destructor Destroy; override; end;
TV00843C4C = class(TP00843C4C)
  Pad0: array[0..7] of Byte;
  FC: TW00843C4C_1;
  procedure dep_00843E28;
  destructor Destroy; override;
end;
TW00843C4C_1 = class(TObject)

end;
implementation
procedure TV00843C4C.dep_00843E28;
begin end;
destructor TP00843C4C.Destroy;
begin end;
destructor TV00843C4C.Destroy;
begin
  dep_00843E28;
  FC.Destroy;
  inherited Destroy;
end;
end.
