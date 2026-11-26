unit GB0088F318;
interface
type
TX = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FC0: Integer;
  FC4: array[1..16] of TObject;
  function dep_0088F2B8: TObject;
  procedure sub_0088F318(P: TObject);
end;
procedure dep_004C1580(O: TObject);
procedure dep_004C1564(O: TObject);
implementation
function TX.dep_0088F2B8: TObject; begin Result := nil; end;
procedure dep_004C1580(O: TObject); begin end;
procedure dep_004C1564(O: TObject); begin end;
procedure TX.sub_0088F318(P: TObject);
begin
  if dep_0088F2B8 = P then begin
    dep_004C1580(FC4[FC0]);
    Dec(FC0);
  end;
  if FC0 > 0 then dep_004C1564(FC4[FC0]);
end;
end.
