unit GB00863D4C;
interface
type
TIt = class(TObject)
  F4: Integer;
  F8: AnsiString;
end;
TV00863D4C = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: AnsiString;
  F24: Integer;
  function dep_00863AA0(I: Integer): TIt;
  function dep_00863B54: Integer;
  function sub_00863D4C(const S: AnsiString): TIt;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_008CEC54(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_008CEC54(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
function TV00863D4C.dep_00863AA0(I: Integer): TIt; begin Result := nil; end;
function TV00863D4C.dep_00863B54: Integer; begin Result := 0; end;
function TV00863D4C.sub_00863D4C(const S: AnsiString): TIt;
var I: Integer;
begin
  Result := dep_00863AA0(F24);
  if (Result = nil) or not dep_0040BE30(Result.F8, S) then
  begin
    F24 := -1;
    Result := nil;
    for I := 0 to dep_00863B54 - 1 do
      if dep_0040BE30(dep_00863AA0(I).F8, S) then
      begin
        F24 := I;
        Result := dep_00863AA0(I);
        Break;
      end;
    if (Result = nil) and (S <> '') then
      dep_008CEC54('error (%s): TXStateMachine.StateByName(%s)', [F20, S]);
  end;
end;
end.
