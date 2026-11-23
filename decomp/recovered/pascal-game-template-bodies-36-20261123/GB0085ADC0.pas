unit GB0085ADC0;
interface
type
TV0085ADC0 = class;
TV0085ADC0 = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: Integer;
  function dep_0085AC30: Integer;
  function sub_0085ADC0(A: Integer): Boolean;
end;
implementation
function TV0085ADC0.dep_0085AC30: Integer;
begin Result := 0; end;
function TV0085ADC0.sub_0085ADC0(A: Integer): Boolean;
begin
  if (Pointer(Self) <> Pointer(A)) or (dep_0085AC30 <> F90) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
