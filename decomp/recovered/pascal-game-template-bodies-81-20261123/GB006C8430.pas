unit GB006C8430;
interface
type
TQ = class(TObject)
  function dep_00737EF4(A: Integer): AnsiString;
  procedure dep_00738908(const S: AnsiString; B: Integer);
end;
TJ = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TQ;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TJ;
end;
function dep_00705944: TG;
procedure sub_006C8430(X, Y: Integer); stdcall;
implementation
function TQ.dep_00737EF4(A: Integer): AnsiString; begin end;
procedure TQ.dep_00738908(const S: AnsiString; B: Integer); begin end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006C8430(X, Y: Integer); stdcall;
begin
  dep_00705944.F4C.F190.dep_00738908(dep_00705944.F4C.F190.dep_00737EF4(Y), X);
end;
end.
