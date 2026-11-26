unit GB005159BC;
//va=5159BC
//size=172
//sym=TX.sub_005159BC
//keep=@TX.sub_005159BC
interface
type
TR = class(TObject)
  Pad0: array[0..$46-5] of Byte;
  F46: Byte;
end;
TS = class(TObject)
  function dep_005151E8: TR;
end;
TOo = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TS;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  procedure dep_0089E0C8(N: Integer);
  function dep_0051706C(I: Integer): TOo;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TL;
  F24: TL;
  procedure dep_0051610C(O: TOo; A: Boolean; B: Integer);
  procedure sub_005159BC(B: Byte);
end;
implementation
function TS.dep_005151E8: TR; begin Result := nil; end;
procedure TL.dep_0089E0C8(N: Integer); begin end;
function TL.dep_0051706C(I: Integer): TOo; begin Result := nil; end;
procedure TX.dep_0051610C(O: TOo; A: Boolean; B: Integer); begin end;
procedure TX.sub_005159BC(B: Byte);
var I: Integer; O: TOo;
begin
  if F24.FC + F20.FC > F24.F10 then
    F24.dep_0089E0C8(F24.FC + F20.FC + 1);
  for I := F24.FC - 1 downto 0 do
  begin
    O := F24.dep_0051706C(I);
    if (O.F18.dep_005151E8 <> nil) and (O.F18.dep_005151E8.F46 = B) then
      dep_0051610C(O, True, 1);
  end;
  for I := F20.FC - 1 downto 0 do
  begin
    O := F20.dep_0051706C(I);
    if (O.F18.dep_005151E8 <> nil) and (O.F18.dep_005151E8.F46 = B) then
      dep_0051610C(O, True, 1);
  end;
end;
end.
