unit GB0072FE84;
interface
type
TL = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): Pointer;
end;
TQ = class(TObject)
  procedure dep_0072FD34(P: Pointer);
end;
TX = class(TObject)
  function dep_0072FE50: TQ;
  procedure sub_0072FE84(L: TL);
end;
implementation
function TL.dep_008959B0: Integer; begin Result := 0; end;
function TL.dep_00895D5C(I: Integer): Pointer; begin Result := nil; end;
procedure TQ.dep_0072FD34(P: Pointer); begin end;
function TX.dep_0072FE50: TQ; begin Result := nil; end;
procedure TX.sub_0072FE84(L: TL);
var P: Pointer; I: Integer;
begin
  if (L <> nil) and (L.dep_008959B0 > 0) then
    for I := 0 to L.dep_008959B0 - 1 do begin
      P := L.dep_00895D5C(I);
      dep_0072FE50.dep_0072FD34(P);
    end;
end;
end.
