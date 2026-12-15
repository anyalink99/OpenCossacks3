unit x64_Prefixes;

interface

type
  TX64_Prefix = (
    x64pref_OperSize, x64pref_AddrSize, x64pref_CS, x64pref_DS, x64pref_ES,
    x64pref_FS, x64pref_GS, x64pref_SS, x64pref_Lock, x64pref_Rep, x64pref_RepEq,
    x64pref_RepNEq, x64Pref_RexW, x64Pref_RexR, x64Pref_RexX, x64Pref_RexB); // @size $01
  TX64_Prefixes = set of TX64_Prefix; // @size $02

function x64_ToString(Prefix: TX64_Prefix): AnsiString; overload; // @unbound
function x64_ToString(Prefixes: TX64_Prefixes): AnsiString; overload; // @unbound

implementation

function x64_ToString(Prefix: TX64_Prefix): AnsiString;
begin
  case Prefix of
    x64pref_OperSize: Result := 'OPER';
    x64pref_AddrSize: Result := 'ADDR';
    x64pref_CS: Result := 'CS';
    x64pref_DS: Result := 'DS';
    x64pref_ES: Result := 'ES';
    x64pref_FS: Result := 'FS';
    x64pref_GS: Result := 'GS';
    x64pref_SS: Result := 'SS';
    x64pref_Lock: Result := 'LOCK';
    x64pref_Rep: Result := 'REP';
    x64pref_RepEq: Result := 'REPE';
    x64pref_RepNEq: Result := 'REPNE';
    x64Pref_RexW: Result := 'W';
    x64Pref_RexR: Result := 'R';
    x64Pref_RexX: Result := 'X';
    x64Pref_RexB: Result := 'B';
  else
    Result := '';
  end;
end;

function x64_ToString(Prefixes: TX64_Prefixes): AnsiString;
var
  Prefix: TX64_Prefix;
begin
  Result := '';
  for Prefix := Low(TX64_Prefix) to High(TX64_Prefix) do
    if Prefix in Prefixes then Result := Result + x64_ToString(Prefix);
end;

// @unit-initialization $521408
// @unit-finalization $5213D8
initialization
finalization
end.
