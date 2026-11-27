unit GB00821BB8;
interface
uses GC00821BB8;
type
TV4 = array[0..3] of Single;
PV4 = ^TV4;
TObj = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  function dep_004CA804: Single;
  function dep_004CA480: PV4;
end;
TC007C3160 = class(TObj) end;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TObj;
end;
TLst = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TItem;
  function dep_0089DF38(O: TObject): Integer;
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  function dep_0082229C(X, Z: Single): TLst;
  function dep_00822048(S: Single): Integer;
  function dep_008220C4(S: Single): Integer;
  function dep_00821FE4: Single;
  function dep_00821FF4: Single;
  procedure sub_00821BB8(P1: TLst; V1, V2: TV3);
end;
function dep_004A2504(const A, B: TV3): TV3;
function dep_004A31FC(const V: TV3): Single;
procedure dep_004A328C(var V: TV3);
function dep_0043A2F4(const A, B: Extended; Eps: Extended): Boolean;
function dep_004A215C(const V: TV4): TV3;
function dep_004A5A20(const P, A, B: TV3): TV3;
function dep_004A3910(const A, B: TV3): Single;
function dep_004A368C(const V: TV3; S: Single): TV3;
procedure dep_004A23F8(var V: TV3; const D: TV3);
implementation
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_004A31FC(const V: TV3): Single; begin Result := 0; end;
procedure dep_004A328C(var V: TV3); begin end;
function dep_0043A2F4(const A, B: Extended; Eps: Extended): Boolean; begin Result := False; end;
function dep_004A215C(const V: TV4): TV3; begin end;
function dep_004A5A20(const P, A, B: TV3): TV3; begin end;
function dep_004A3910(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
procedure dep_004A23F8(var V: TV3; const D: TV3); begin end;
function TObj.dep_004CA804: Single; begin Result := 0; end;
function TObj.dep_004CA480: PV4; begin Result := nil; end;
function TLst.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
function TLst.dep_0089DF38(O: TObject): Integer; begin Result := 0; end;
procedure TLst.dep_0089DD90(O: TObject); begin end;
function TX.dep_0082229C(X, Z: Single): TLst; begin Result := nil; end;
function TX.dep_00822048(S: Single): Integer; begin Result := 0; end;
function TX.dep_008220C4(S: Single): Integer; begin Result := 0; end;
function TX.dep_00821FE4: Single; begin Result := 0; end;
function TX.dep_00821FF4: Single; begin Result := 0; end;
procedure TX.sub_00821BB8(P1: TLst; V1, V2: TV3);
var
  Step, D, R: Single;
  Nxt, Cur, Dir, P: TV3;
  L: TLst;
  I: Integer;
begin
  Dir := dep_004A2504(V2, V1);
  if dep_004A31FC(Dir) > 0 then
    dep_004A328C(Dir)
  else
    Dir := dep_008F4A68;
  Step := 0.1;
  Cur := V1;
  if dep_0043A2F4(V1[0], V2[0], 1E-5) and dep_0043A2F4(V1[2], V2[2], 1E-5) then
  begin
  L := dep_0082229C(Cur[0], Cur[2]);
  if L = nil then Exit;
  for I := L.FC - 1 downto 0 do
    if L.dep_0089DF30(I).FC.F64 and (L.dep_0089DF30(I).FC is TC007C3160) then
    begin
      R := L.dep_0089DF30(I).FC.dep_004CA804;
      P := dep_004A5A20(dep_004A215C(L.dep_0089DF30(I).FC.dep_004CA480^), V1, V2);
      D := dep_004A3910(dep_004A215C(L.dep_0089DF30(I).FC.dep_004CA480^), P);
      if R * 1.0 > D then
        if P1.dep_0089DF38(L.dep_0089DF30(I).FC) = -1 then
          P1.dep_0089DD90(L.dep_0089DF30(I).FC);
    end;
    Exit;
  end;
  while dep_004A3910(V1, Cur) < dep_004A3910(V1, V2) do
  begin
  L := dep_0082229C(Cur[0], Cur[2]);
  if L = nil then Exit;
  for I := L.FC - 1 downto 0 do
    if L.dep_0089DF30(I).FC.F64 and (L.dep_0089DF30(I).FC is TC007C3160) then
    begin
      R := L.dep_0089DF30(I).FC.dep_004CA804;
      P := dep_004A5A20(dep_004A215C(L.dep_0089DF30(I).FC.dep_004CA480^), V1, V2);
      D := dep_004A3910(dep_004A215C(L.dep_0089DF30(I).FC.dep_004CA480^), P);
      if R * 1.0 > D then
        if P1.dep_0089DF38(L.dep_0089DF30(I).FC) = -1 then
          P1.dep_0089DD90(L.dep_0089DF30(I).FC);
    end;
    Nxt := Cur;
    while (dep_00822048(Cur[0]) = dep_00822048(Nxt[0])) and (dep_008220C4(Cur[2]) = dep_008220C4(Nxt[2])) do
    begin
      dep_004A23F8(Nxt, dep_004A368C(Dir, Step));
      if dep_004A3910(V1, Cur) > dep_004A3910(V1, V2) then Break;
      if ((Nxt[0] * Dir[0] > 0) and (Abs(Nxt[0]) > dep_00821FE4 * 0.5)) or ((Nxt[2] * Dir[2] > 0) and (Abs(Nxt[2]) > dep_00821FF4 * 0.5)) then Break;
    end;
    Cur := Nxt;
  end;
end;
end.
