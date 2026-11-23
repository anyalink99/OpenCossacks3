unit GB00740754;
interface
type
TW00740754_0 = class;
TV00740754 = class;
TW00740754_0 = class(TObject)
  Pad0: array[0..183] of Byte;
  FBC: Integer;
end;
TV00740754 = class(TObject)
  function dep_00740748: TW00740754_0;
  function sub_00740754: Integer;
end;
implementation
function TV00740754.dep_00740748: TW00740754_0;
begin Result := nil; end;
function TV00740754.sub_00740754: Integer;
begin
  Result := dep_00740748.FBC;
end;
end.
