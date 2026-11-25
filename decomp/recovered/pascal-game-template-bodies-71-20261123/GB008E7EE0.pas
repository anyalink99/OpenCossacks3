unit GB008E7EE0;
interface
type
TY = class(TObject)
  procedure dep_00898270(P: TObject; B: Boolean);
end;
TX = class(TObject)
  function dep_00895430(const S: AnsiString): TY;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_008990CC(const S: AnsiString): Boolean;
  procedure dep_00899DBC(A, B, C, D: Integer);
  function dep_008990A4(I: Integer): TX;
  procedure dep_0089940C(const S: AnsiString);
  procedure dep_00898698;
end;
TD008986C0C = class of TD008986C0;
TV008E7EE0 = class(TObject)
  procedure dep_008E84A4(var S: AnsiString);
  procedure dep_008E83C8(var S: AnsiString);
  function dep_008E906C: TObject;
  function dep_008E90B4: TObject;
  function sub_008E7EE0(A, B: AnsiString): Boolean;
end;
var dep_00894E68: TD008986C0C;
implementation
procedure TY.dep_00898270(P: TObject; B: Boolean); begin end;
function TX.dep_00895430(const S: AnsiString): TY; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_008990CC(const S: AnsiString): Boolean; begin Result := False; end;
procedure TD008986C0.dep_00899DBC(A, B, C, D: Integer); begin end;
function TD008986C0.dep_008990A4(I: Integer): TX; begin Result := nil; end;
procedure TD008986C0.dep_0089940C(const S: AnsiString); begin end;
procedure TD008986C0.dep_00898698; begin end;
procedure TV008E7EE0.dep_008E84A4(var S: AnsiString); begin end;
procedure TV008E7EE0.dep_008E83C8(var S: AnsiString); begin end;
function TV008E7EE0.dep_008E906C: TObject; begin Result := nil; end;
function TV008E7EE0.dep_008E90B4: TObject; begin Result := nil; end;
function TV008E7EE0.sub_008E7EE0(A, B: AnsiString): Boolean;
var L: TD008986C0;
begin
  if A = '' then dep_008E84A4(A);
  if B = '' then dep_008E83C8(B);
  L := dep_00894E68.dep_008986C0;
  if not L.dep_008990CC(A) then
    L.dep_00899DBC(0, 0, 0, 0);
  L.dep_008990A4(0).dep_00895430('Engine').dep_00898270(dep_008E906C, True);
  L.dep_0089940C(A);
  L.dep_00898698;
  if not L.dep_008990CC(B) then
    L.dep_00899DBC(0, 0, 0, 0);
  L.dep_008990A4(0).dep_00895430('Variables').dep_00898270(dep_008E90B4, True);
  L.dep_0089940C(B);
  L.Free;
  Result := True;
end;
end.
