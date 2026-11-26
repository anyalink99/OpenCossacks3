unit GB008C4924;
interface
type
TA = class(TObject)
  function dep_0047CF44: AnsiString;
end;
PA = ^TA;
TV = class(TObject)
  Pad0: array[0..$514-5] of Byte;
  F514: AnsiString;
  procedure dep_0048BB64(const S: AnsiString);
  procedure sub_008C4924;
end;
var dep_008FC6AC: PA;
function dep_00846810(const S: AnsiString): AnsiString;
function dep_00405A04(const Sub, S: AnsiString): Integer;
function dep_00405920(const S: AnsiString; I, N: Integer): AnsiString;
implementation
function TA.dep_0047CF44: AnsiString; begin end;
procedure TV.dep_0048BB64(const S: AnsiString); begin end;
function dep_00846810(const S: AnsiString): AnsiString; begin end;
function dep_00405A04(const Sub, S: AnsiString): Integer; begin Result := 0; end;
function dep_00405920(const S: AnsiString; I, N: Integer): AnsiString; begin end;
procedure TV.sub_008C4924;
var S: AnsiString;
begin
  S := dep_00846810(dep_008FC6AC^.dep_0047CF44);
  S := Copy(S, 1, Pos('.', S) - 1);
  if F514 <> '' then dep_0048BB64(S + ' - ' + F514)
  else dep_0048BB64(S);
end;
end.
