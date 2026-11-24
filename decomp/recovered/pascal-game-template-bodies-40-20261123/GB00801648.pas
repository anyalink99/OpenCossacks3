unit GB00801648;
interface
type
TV00801648 = class;
TW00801648_1 = class;
TP00801648 = class(TObject) destructor Destroy; override; end;
TV00801648 = class(TP00801648)
  Pad0: array[0..155] of Byte;
  FA0: TW00801648_1;
  procedure dep_008015C4;
  destructor Destroy; override;
end;
TW00801648_1 = class(TObject)

end;
implementation
procedure TV00801648.dep_008015C4;
begin end;
destructor TP00801648.Destroy;
begin end;
destructor TV00801648.Destroy;
begin
  dep_008015C4;
  FA0.Free;
  inherited Destroy;
end;
end.
