unit GB005E1B04f;
interface
type
TL = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TL;
end;
TT = class(TObject)
  procedure dep_005E0CCC(O: TObject);
end;
TX = class(TObject)
  procedure dep_005E19B8;
  function dep_005E184C: TT;
  procedure sub_005E1B04(N: TN);
end;
implementation
function TL.dep_008959B0: Integer; begin Result := 0; end;
function TL.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
function TN.dep_008959F8(const S: AnsiString): TL; begin Result := nil; end;
procedure TT.dep_005E0CCC(O: TObject); begin end;
procedure TX.dep_005E19B8; begin end;
function TX.dep_005E184C: TT; begin Result := nil; end;
procedure TX.sub_005E1B04(N: TN);
var I: Integer; L: TL; T: TObject;
begin
  if N <> nil then begin
    dep_005E19B8;
    L := N.dep_008959F8('results');
    if L <> nil then
      for I := 0 to L.dep_008959B0 - 1 do begin
        T := L.dep_00895D5C(I);
        dep_005E184C.dep_005E0CCC(T);
      end;
  end;
end;
end.
