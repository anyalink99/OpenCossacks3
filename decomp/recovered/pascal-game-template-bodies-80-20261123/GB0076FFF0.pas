unit GB0076FFF0;
{$G+}
interface
uses GC0076FFF0;
type
TA = class(TObject)
  procedure dep_00863FD0(const K, V: AnsiString);
  procedure dep_00863A38(P: Pointer);
end;
TP = class(TObject)
  function dep_00425A7C: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TA;
  Pad1: array[0..$31C-$2C4-1] of Byte;
  F31C: Pointer;
  procedure dep_0076C95C;
  function sub_0076FFF0(P: TP): Boolean;
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TA.dep_00863FD0(const K, V: AnsiString); begin end;
procedure TA.dep_00863A38(P: Pointer); begin end;
function TP.dep_00425A7C: Integer; begin Result := 0; end;
procedure TX.dep_0076C95C; begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function TX.sub_0076FFF0(P: TP): Boolean;
begin
  if (F31C <> nil) and (F2C0 <> nil) then begin
    dep_009044CC := 1;
    F2C0.dep_00863FD0('tag', dep_0040C758(P.dep_00425A7C));
    F2C0.dep_00863A38(F31C);
    dep_0076C95C;
    Result := dep_009044CC <> 0;
  end else
    Result := True;
end;
end.
