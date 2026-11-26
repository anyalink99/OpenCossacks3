unit GB00865418;
interface
type
TEn = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TEn;
TRec = record F0: Integer; S: AnsiString; F8: TS; end;
TArr = array[0..0] of TRec;
PArr = ^TArr;
TX = class(TObject)
  F4: PArr;
  function dep_00865328: Integer;
  procedure sub_00865418(I: Integer; const S: AnsiString);
end;
implementation
function TX.dep_00865328: Integer; begin Result := 0; end;
procedure TX.sub_00865418(I: Integer; const S: AnsiString);
begin
  if (I >= 0) and (I < dep_00865328) then begin
    F4^[I].S := S;
    F4^[I].F8 := [e0, e1];
  end;
end;
end.
