unit GB006C82F0;
//SYM sub_006C82F0
interface
type
TQ = class(TObject)
  function dep_00737D78(B: Integer): AnsiString;
  procedure dep_00738834(const S: AnsiString; A: Integer);
end;
TR = class(TObject) Pad0: array[0..$190-5] of Byte; F190: TQ; end;
TM = class(TObject) Pad0: array[0..$4C-5] of Byte; F4C: TR; end;
function dep_00705944: TM;
procedure sub_006C82F0(A, B: Integer); stdcall;
implementation
function TQ.dep_00737D78(B: Integer): AnsiString; begin end;
procedure TQ.dep_00738834(const S: AnsiString; A: Integer); begin end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_006C82F0(A, B: Integer); stdcall;
begin
  dep_00705944.F4C.F190.dep_00738834(dep_00705944.F4C.F190.dep_00737D78(B), A);
end;
end.
