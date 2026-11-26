unit GB004E64FC;
//sym TX.sub_004E64FC
//keep ["TC004305D0"]
interface
type
TO1 = class(TObject)
  function dep_004E6450(const S1: AnsiString): Integer;
end;
TR = record F0: TO1; end;
PItem = ^TItem;
TItem = record Pad: array[0..$B] of Byte; FC: Integer; F10: AnsiString; F14: AnsiString; end;
TC004305D0 = class(TObject) end;
TX = class(TObject)
  procedure sub_004E64FC(const S1, S2: AnsiString; N: Integer);
end;
var dep_00902EB0: ^TR;
function dep_00425C6C(var R: TR): PItem;
procedure dep_00435220(C: TClass; const S1, S2: AnsiString; N: Integer);
implementation
function TO1.dep_004E6450(const S1: AnsiString): Integer; begin Result := 0; end;
function dep_00425C6C(var R: TR): PItem; begin Result := nil; end;
procedure dep_00435220(C: TClass; const S1, S2: AnsiString; N: Integer); begin end;
procedure TX.sub_004E64FC(const S1, S2: AnsiString; N: Integer);
var P: PItem;
begin
  if dep_00902EB0^.F0.dep_004E6450(S1) = 0 then begin
    P := dep_00425C6C(dep_00902EB0^);
    P^.F10 := S1;
    P^.F14 := S2;
    P^.FC := N;
    dep_00435220(TC004305D0, S1, S2, N);
  end;
end;
end.
