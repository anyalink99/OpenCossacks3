unit GB006C81B0;
interface
type
TG = class(TObject)
  function dep_00737FB8(B: Integer): AnsiString;
  procedure dep_00738764(const S: AnsiString; A: Integer);
end;
TB = class(TObject) public
  FPad: array[0..$18B] of Byte; F190: TG;
end;
TM = class(TObject) public
  FPad: array[0..$47] of Byte; F4C: TB;
end;
function dep_00705944: TM;
procedure sub_006C81B0(A, B: Integer); stdcall;
implementation
function TG.dep_00737FB8(B: Integer): AnsiString; begin Result := ''; end;
procedure TG.dep_00738764(const S: AnsiString; A: Integer); begin end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_006C81B0(A, B: Integer); stdcall;
begin
  dep_00705944.F4C.F190.dep_00738764(dep_00705944.F4C.F190.dep_00737FB8(B), A);
end;
end.
