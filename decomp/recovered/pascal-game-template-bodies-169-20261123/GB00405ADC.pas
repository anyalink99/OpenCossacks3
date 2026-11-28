unit GB00405ADC;
interface
function dep_00405AF8(var t: TTextRec; const s: AnsiString; width: Longint): Pointer;
function _Write0LString(var t: TTextRec; const s: AnsiString): Pointer;
implementation
function dep_00405AF8(var t: TTextRec; const s: AnsiString; width: Longint): Pointer; begin Result := nil; end;
function _Write0LString(var t: TTextRec; const s: AnsiString): Pointer;
begin
  while False and (@Result = nil) do ;
  Result := dep_00405AF8(t, s, 0);
end;
end.
