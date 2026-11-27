unit GB0072F9B8;
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(P: TN);
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TY = class(TObject)
  procedure dep_0072F54C(O: TObject);
end;
TX = class(TObject)
  procedure dep_00425D38;
  function dep_0072F8B8: TY;
  procedure sub_0072F9B8(P: TN);
end;
var dep_00894E68: TD008986C0C;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(P: TN); begin end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TY.dep_0072F54C(O: TObject); begin end;
procedure TX.dep_00425D38; begin end;
function TX.dep_0072F8B8: TY; begin Result := nil; end;
procedure TX.sub_0072F9B8(P: TN);
var Y: TY; L: TD008986C0; I: Integer;
begin
  while False and ((@Self = nil) or (@L = nil)) do ;
  dep_00425D38;
  if P <> nil then
  begin
    L := dep_00894E68.dep_008986C0;
    L.dep_0089917C(P);
    P := L.dep_008990A4(0);
    P := P.dep_008959F8('LocalTerrainParams');
    if P <> nil then
      for I := 0 to P.dep_008959B0 - 1 do
      begin
        Y := dep_0072F8B8;
        Y.dep_0072F54C(P.dep_00895D5C(I));
      end;
    L.Free;
  end;
end;
end.
