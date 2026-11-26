unit GB0088F2D0;
interface
type
TX = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FC0: Integer;
  FArr: array[1..16] of TObject;
  function dep_0088F2B8: TObject;
  procedure sub_0088F2D0(P: TObject);
end;
procedure dep_004C1580(O: TObject);
procedure dep_004C1564(O: TObject);
implementation
function TX.dep_0088F2B8: TObject; begin Result := nil; end;
procedure dep_004C1580(O: TObject); begin end;
procedure dep_004C1564(O: TObject); begin end;
procedure TX.sub_0088F2D0(P: TObject);
begin
  if dep_0088F2B8 <> P then begin
    if dep_0088F2B8 <> nil then dep_004C1580(dep_0088F2B8);
    Inc(FC0);
    FArr[FC0] := P;
    dep_004C1564(P);
  end;
end;
end.
