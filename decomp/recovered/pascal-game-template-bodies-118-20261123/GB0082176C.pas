unit GB0082176C;
interface
uses GC0082176C;
type
TV4 = array[0..3] of Single;
PV4 = ^TV4;
TR128 = record A: array[0..127] of Byte; end;
TF1C = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Byte;
end;
TFC8 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TF1C;
end;
TObj = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$AC-$65-1] of Byte;
  FAC: TObject;
  Pad2: array[0..$C8-$B0-1] of Byte;
  FC8: TFC8;
  function dep_004CA7DC: Single;
  function dep_004CA480: PV4;
  function dep_007C7EAC: Boolean;
end;
TC007C3160 = class(TObj) end;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TObj;
  function dep_0081F95C: TR128;
end;
TLst = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
  function dep_0089DF38(O: TObject): Integer;
  procedure dep_0089DD90(O: TObject);
  procedure dep_0089DE54(I: Integer);
end;
TX = class(TObject)
  function dep_0082229C(X, Z: Single): TLst;
  function dep_00822048(S: Single): Integer;
  function dep_008220C4(S: Single): Integer;
  function dep_00821FE4: Single;
  function dep_00821FF4: Single;
  procedure sub_0082176C(P1: TLst; V1, V2: TV3);
end;
function dep_004A2504(const A, B: TV3): TV3;
function dep_004A31FC(const V: TV3): Single;
procedure dep_004A328C(var V: TV3);
function dep_004A215C(const V: TV4): TV3;
function dep_004A5A20(const P, A, B: TV3): TV3;
function dep_004A3910(const A, B: TV3): Single;
function dep_004A368C(const V: TV3; S: Single): TV3;
procedure dep_004A23F8(var V: TV3; const D: TV3);
function dep_004C5798(const R: TR128; const A, B: TV3): Boolean;
implementation
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_004A31FC(const V: TV3): Single; begin Result := 0; end;
procedure dep_004A328C(var V: TV3); begin end;
function dep_004A215C(const V: TV4): TV3; begin end;
function dep_004A5A20(const P, A, B: TV3): TV3; begin end;
function dep_004A3910(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
procedure dep_004A23F8(var V: TV3; const D: TV3); begin end;
function dep_004C5798(const R: TR128; const A, B: TV3): Boolean; begin Result := False; end;
function TObj.dep_004CA7DC: Single; begin Result := 0; end;
function TObj.dep_004CA480: PV4; begin Result := nil; end;
function TObj.dep_007C7EAC: Boolean; begin Result := False; end;
function TItem.dep_0081F95C: TR128; begin end;
function TLst.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TLst.dep_0089DF38(O: TObject): Integer; begin Result := 0; end;
procedure TLst.dep_0089DD90(O: TObject); begin end;
procedure TLst.dep_0089DE54(I: Integer); begin end;
function TX.dep_0082229C(X, Z: Single): TLst; begin Result := nil; end;
function TX.dep_00822048(S: Single): Integer; begin Result := 0; end;
function TX.dep_008220C4(S: Single): Integer; begin Result := 0; end;
function TX.dep_00821FE4: Single; begin Result := 0; end;
function TX.dep_00821FF4: Single; begin Result := 0; end;
procedure TX.sub_0082176C(P1: TLst; V1, V2: TV3);
var
  L: TLst;
  Step, D, R, D2: Single;
  Cnt: record V: Integer; end;
  Own: TObject;
  Nxt, Cur, Dir, P: TV3;
  Rec: TR128;
  I, J: Integer;
  O: TObj;
  Hit: Boolean;
begin
  Dir := dep_004A2504(V2, V1);
  if dep_004A31FC(Dir) > 0 then
    dep_004A328C(Dir)
  else
    Dir := dep_008F4A68;
  Step := 0.1;
  Cur := V1;
  while dep_004A3910(V1, Cur) < dep_004A3910(V1, V2) do
  begin
    L := dep_0082229C(Cur[0], Cur[2]);
    if L = nil then Break;
    for I := L.FC - 1 downto 0 do
      if TItem(L.dep_0089DF30(I)).FC is TC007C3160 then
      begin
        O := TItem(L.dep_0089DF30(I)).FC;
        if O.F64 and O.dep_007C7EAC then
        begin
          if O.FC8.F1C.F14 = 1 then
          begin
            R := O.dep_004CA7DC;
            P := dep_004A5A20(dep_004A215C(TItem(L.dep_0089DF30(I)).FC.dep_004CA480^), V1, V2);
            D := dep_004A3910(dep_004A215C(TItem(L.dep_0089DF30(I)).FC.dep_004CA480^), P);
            Hit := R * 1.0 > D;
          end
          else
          begin
            Rec := TItem(L.dep_0089DF30(I)).dep_0081F95C;
            Hit := dep_004C5798(Rec, V1, V2);
          end;
          if Hit then
            if P1.dep_0089DF38(TItem(L.dep_0089DF30(I)).FC) = -1 then
              P1.dep_0089DD90(TItem(L.dep_0089DF30(I)).FC);
        end;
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
  for I := P1.FC - 1 downto 0 do
  begin
    O := TObj(P1.dep_0089DF30(I));
    R := O.dep_004CA7DC;
    P := dep_004A5A20(dep_004A215C(O.dep_004CA480^), V1, V2);
    D := dep_004A3910(dep_004A215C(O.dep_004CA480^), P);
    D2 := dep_004A3910(P, V1);
    if D2 < 10 then
      R := R * D2 / 10;
    if D > R then
    begin
      Own := O.FAC;
      Cnt.V := 0;
      if Own <> nil then
        for J := 0 to P1.FC - 1 do
          if TObj(P1.dep_0089DF30(J)).FAC = Own then
          begin
            Inc(Cnt.V);
            if Cnt.V >= 3 then Break;
          end;
      if Cnt.V < 3 then
        P1.dep_0089DE54(I);
    end;
  end;
end;
end.
