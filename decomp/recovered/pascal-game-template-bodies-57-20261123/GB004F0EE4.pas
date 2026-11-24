unit GB004F0EE4;
interface
type
TV004F0EE4 = class;
TW004F0EE4_1 = class;
TV004F0EE4 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW004F0EE4_1;
  function sub_004F0EE4: Boolean;
end;
TW004F0EE4_1 = class(TObject)
  function dep_00425DDC: Integer;
end;
implementation
function TW004F0EE4_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TV004F0EE4.sub_004F0EE4: Boolean;
begin
  Result := (F34.dep_00425DDC > 0);
end;
end.
