unit GB006AC378;
{$G+}
interface
uses GC006AC378;
type
TB = class(TObject)
  Pad0: array[0..$F0-5] of Byte;
  FF0: Boolean;
end;
TA = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TB;
end;
function dep_00705944: TA;
procedure sub_006AC378(const S: AnsiString); stdcall;
implementation
function dep_00705944: TA; begin Result := nil; end;
procedure sub_006AC378(const S: AnsiString); stdcall;
begin
  dep_008FA50C := True;
  dep_008FA510 := S;
  dep_00705944.F4C.FF0 := True;
end;
end.
