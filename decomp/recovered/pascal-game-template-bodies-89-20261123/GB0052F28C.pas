unit GB0052F28C;
//SYM TX.sub_0052F28C
interface
type
TV = record X, Y, Z: Single; end;
TVA = array[0..100000] of TV;
TX = class(TObject)
  F4: ^TVA;
  function sub_0052F28C(I: Integer): TV;
end;
implementation
function TX.sub_0052F28C(I: Integer): TV;
begin
  Result := F4^[I];
end;
end.
