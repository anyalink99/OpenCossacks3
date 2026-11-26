unit GB00760FDC;
//keep ["TC007C3160"]
interface
type
TY = class;
TW = class(TObject)
  F4: TY;
end;
TY = class(TObject)
  F4: TW;
  Pad0: array[0..$20-9] of Byte;
  F20: Integer;
  function dep_007C330C: Boolean;
  procedure dep_007CA360(P: Integer);
end;
TC007C3160 = class(TY)
end;
TP = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TY;
end;
TX = class(TObject)
  procedure sub_00760FDC(P: TP);
end;
implementation
function TY.dep_007C330C: Boolean; begin Result := False; end;
procedure TY.dep_007CA360(P: Integer); begin end;
procedure TX.sub_00760FDC(P: TP);
var Y: TY;
begin
  Y := P.F98;
  if Y.F20 <> 0 then begin
    Y := Y.F4.F4;
    if (Y is TC007C3160) and Y.dep_007C330C then
      Y.dep_007CA360(P.F98.F20);
  end;
end;
end.
