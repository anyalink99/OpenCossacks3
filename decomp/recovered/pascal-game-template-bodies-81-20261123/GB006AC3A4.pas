unit GB006AC3A4;
{$G+}
interface
uses GC006AC3A4;
type
TO3 = class(TObject)
end;
TO2 = class(TObject)
  Pad0: array[0..$7C-5] of Byte;
  F7C: TO3;
end;
TO1 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TO2;
end;
function dep_00705944: TO1;
procedure dep_00846868(const S: AnsiString; O: TO3; A: Integer);
procedure sub_006AC3A4(A: Integer); stdcall;
implementation
function dep_00705944: TO1; begin Result := nil; end;
procedure dep_00846868(const S: AnsiString; O: TO3; A: Integer); begin end;
procedure sub_006AC3A4(A: Integer); stdcall;
begin
  dep_00846868(dep_00900034.dep_0047CF44, dep_00705944.F4C.F7C, A);
end;
end.
