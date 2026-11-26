unit GB00760F94;
interface
type
TB = class;
TO4 = class(TObject)
  F4: TB;
end;
TB = class(TObject)
  F4: TO4;
  Pad0: array[0..$1C-9] of Byte;
  F1C: TObject;
  function dep_007C330C: Boolean;
  procedure dep_007CA360(A: TObject);
end;
TC007C3160 = class(TB) end;
TP = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TB;
end;
TX = class(TObject)
  procedure sub_00760F94(P: TP);
end;
implementation
function TB.dep_007C330C: Boolean; begin Result := False; end;
procedure TB.dep_007CA360(A: TObject); begin end;
procedure TX.sub_00760F94(P: TP);
var O: TB;
begin
  O := P.F98;
  if O.F1C <> nil then begin
    O := O.F4.F4;
    if (O is TC007C3160) and O.dep_007C330C then
      O.dep_007CA360(P.F98.F1C);
  end;
end;
end.
