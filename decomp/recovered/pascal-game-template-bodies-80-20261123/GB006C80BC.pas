unit GB006C80BC;
interface
type
T190 = class(TObject)
  function dep_00737498: AnsiString;
  function dep_007384AC(A: Integer): AnsiString;
end;
T4C = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: T190;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: T4C;
end;
function dep_00705944: TG;
procedure sub_006C80BC(var R: AnsiString; A: Integer); stdcall;
implementation
function T190.dep_00737498: AnsiString; begin end;
function T190.dep_007384AC(A: Integer): AnsiString; begin end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006C80BC(var R: AnsiString; A: Integer); stdcall;
begin
  R := dep_00705944.F4C.F190.dep_00737498 + dep_00705944.F4C.F190.dep_007384AC(A) + '\' + 'profile.cfg';
end;
end.
