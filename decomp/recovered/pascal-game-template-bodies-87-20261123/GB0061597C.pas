unit GB0061597C;
interface
type
TXMiniMapPrimitiveBehaviour = class(TObject)
  procedure dep_00615218(var V: AnsiString);
  procedure sub_0061597C(const Name: AnsiString; var Value: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TXMiniMapPrimitiveBehaviour.dep_00615218(var V: AnsiString); begin end;
procedure TXMiniMapPrimitiveBehaviour.sub_0061597C(const Name: AnsiString; var Value: AnsiString);
begin
  if dep_0040BE30(Name, 'MMPrimitiveItemName') or dep_0040BE30(Name, 'Name') then dep_00615218(Value) else Value := '';
end;
end.