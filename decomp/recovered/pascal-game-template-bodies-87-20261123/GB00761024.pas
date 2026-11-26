unit GB00761024;
//keep ["TC007C3160"]
interface
type
TA = class(TObject)
  F4: TObject;
end;
TL = class(TObject)
  F4: TA;
  Pad0: array[0..$24-9] of Byte;
  F24: TObject;
end;
TC007C3160 = class(TL)
  function dep_007C330C: Boolean;
  procedure dep_007CA360(P: TObject);
end;
TP = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TL;
end;
TX = class(TObject)
  procedure sub_00761024(P: TP);
end;
implementation
function TC007C3160.dep_007C330C: Boolean; begin Result := False; end;
procedure TC007C3160.dep_007CA360(P: TObject); begin end;
procedure TX.sub_00761024(P: TP);
var L: TL;
begin
  L := P.F98;
  if L.F24 <> nil then begin
    L := TL(L.F4.F4);
    if (L is TC007C3160) and TC007C3160(L).dep_007C330C then
      TC007C3160(L).dep_007CA360(P.F98.F24);
  end;
end;
end.