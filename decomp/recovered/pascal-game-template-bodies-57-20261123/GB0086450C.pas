unit GB0086450C;
interface
type
TV0086450C = class;
TW0086450C_1 = class;
TV0086450C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0086450C_1;
  function sub_0086450C(A: Integer): Boolean;
end;
TW0086450C_1 = class(TObject)
  function dep_00865338(P0: Integer): Integer;
end;
implementation
function TW0086450C_1.dep_00865338(P0: Integer): Integer;
begin Result := 0; end;
function TV0086450C.sub_0086450C(A: Integer): Boolean;
begin
  Result := (F18.dep_00865338(A) >= 0);
end;
end.
