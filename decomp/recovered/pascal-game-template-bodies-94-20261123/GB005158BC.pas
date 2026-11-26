unit GB005158BC;
interface
type
TQ = class(TObject)
  Pad0: array[0..$46-5] of Byte;
  F46: Byte;
end;
TP = class(TObject)
  function dep_005151E8: TQ;
end;
TOb = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TP;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  procedure dep_0089E0C8(N: Integer);
  function dep_0051706C(I: Integer): TOb;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TL;
  F24: TL;
  procedure dep_00516054(O: TOb; B: Boolean; N: Integer);
  procedure sub_005158BC(B: Byte);
end;
implementation
function TP.dep_005151E8: TQ; begin Result := nil; end;
procedure TL.dep_0089E0C8(N: Integer); begin end;
function TL.dep_0051706C(I: Integer): TOb; begin Result := nil; end;
procedure TX.dep_00516054(O: TOb; B: Boolean; N: Integer); begin end;
procedure TX.sub_005158BC(B: Byte);
var I: Integer; O: TOb;
begin
  if F24.FC + F20.FC > F24.F10 then F24.dep_0089E0C8(F24.FC + F20.FC + 1);
  for I := F24.FC - 1 downto 0 do begin
    O := F24.dep_0051706C(I);
    if (O.F18.dep_005151E8 <> nil) and (O.F18.dep_005151E8.F46 = B) then dep_00516054(O, True, 1);
  end;
  for I := F20.FC - 1 downto 0 do begin
    O := F20.dep_0051706C(I);
    if (O.F18.dep_005151E8 <> nil) and (O.F18.dep_005151E8.F46 = B) then dep_00516054(O, True, 1);
  end;
end;
end.
