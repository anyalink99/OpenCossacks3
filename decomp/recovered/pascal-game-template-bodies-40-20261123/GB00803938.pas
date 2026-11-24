unit GB00803938;
interface
type
TV00803938 = class;
TW00803938_1 = class;
TP00803938 = class(TObject) destructor Destroy; override; end;
TV00803938 = class(TP00803938)
  Pad0: array[0..15] of Byte;
  F14: TW00803938_1;
  procedure dep_008038A8(P0: Integer);
  destructor Destroy; override;
end;
TW00803938_1 = class(TObject)

end;
implementation
procedure TV00803938.dep_008038A8(P0: Integer);
begin end;
destructor TP00803938.Destroy;
begin end;
destructor TV00803938.Destroy;
begin
  dep_008038A8(0);
  F14.Free;
  inherited Destroy;
end;
end.
