library VariantsSourceProbe;
uses VariantsRecovered in 'VariantsRecovered.pas';

function Lookup(Index: Integer): Pointer; stdcall;
begin
  case Index of
    0: Result := @_VarCast;
    1: Result := @_VarToInt64;
    2: Result := @_VarToReal;
    3: Result := @_VarToBool;
    4: Result := @_VarToCurrency;
    5: Result := @VarAsType;
    6: Result := @VarCompareValue;
    7: Result := @VarArrayCreate;
  else
    Result := nil;
  end;
end;

exports Lookup;
end.
