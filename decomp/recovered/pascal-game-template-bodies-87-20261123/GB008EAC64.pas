unit GB008EAC64;
interface
type
TQ = class(TObject)
  function dep_008959F8(const S: AnsiString): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$368-5] of Byte;
  F368: Integer;
  Pad1: array[0..$370-$36C-1] of Byte;
  F370: Boolean;
  procedure dep_008EA7C0(A: Integer);
  procedure dep_008EA4C0;
  procedure M;
end;
function dep_008E9020(A: Integer): TQ;
implementation
function TQ.dep_008959F8(const S: AnsiString): Integer; begin Result := 0; end;
function dep_008E9020(A: Integer): TQ; begin Result := nil; end;
procedure TX.dep_008EA7C0(A: Integer); begin end;
procedure TX.dep_008EA4C0; begin end;
procedure TX.M;
begin
  dep_008EA7C0(dep_008E9020(F368).dep_008959F8('SpeedButtonMedium'));
  dep_008EA4C0;
  F370 := True;
end;
end.
