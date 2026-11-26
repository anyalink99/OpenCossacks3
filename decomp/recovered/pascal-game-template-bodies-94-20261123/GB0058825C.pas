unit GB0058825C;
interface
type
TX = class(TObject)
  F4: array[0..11] of TObject;
  F34: Integer;
  F38: TObject;
  destructor Destroy; override;
end;
implementation
destructor TX.Destroy;
var I: Integer;
begin
  for I := 0 to 11 do F4[I].Free;
  F38.Free;
  inherited Destroy;
end;
end.
