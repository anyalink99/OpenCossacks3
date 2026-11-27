unit GB007AF3B0;
interface
type
TV4 = record
  X, Y, Z, W: Single;
end;
TV3 = record
  X, Y, Z: Single;
end;
TM = class(TObject)
  function dep_00569C0C: TV3;
end;
TN = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TM;
  function dep_004CA218: TV4;
  function dep_004CA428: TV4;
  function dep_007CD1E0(var A: TV4; var G: TV4; var B: TV4; var C: TV4): Boolean;
end;
TIt = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TN;
  function dep_0081FFE0: Boolean;
end;
TC0089D1DC = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  constructor dep_0089DD0C;
  function dep_0089DF30(I: Integer): TIt;
end;
TR = class(TObject)
  procedure dep_008238CC(L: TC0089D1DC);
end;
TF = class(TObject)
  function dep_00710238(A, B, C: Single): TR;
end;
TE = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: TF;
end;
TX = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TE;
  function M(var D: Single; var V: TV4; PA, PB: Single): Boolean;
end;
var dep_008FA5A4: TV4;
procedure dep_004A21A0(var A: TV3; const Q: TV4);
function dep_004A21E8(A, B, C, D: Single): TV4;
function dep_004A3724(const A, B: TV3): TV3;
function dep_004A6D94(const A: TV3): Single;
implementation
procedure dep_004A21A0(var A: TV3; const Q: TV4); begin end;
function TM.dep_00569C0C: TV3; begin end;
function TN.dep_004CA218: TV4; begin end;
function TN.dep_004CA428: TV4; begin end;
function TN.dep_007CD1E0(var A: TV4; var G: TV4; var B: TV4; var C: TV4): Boolean; begin Result := False; end;
function TIt.dep_0081FFE0: Boolean; begin Result := False; end;
constructor TC0089D1DC.dep_0089DD0C; begin end;
function TC0089D1DC.dep_0089DF30(I: Integer): TIt; begin Result := nil; end;
procedure TR.dep_008238CC(L: TC0089D1DC); begin end;
function TF.dep_00710238(A, B, C: Single): TR; begin Result := nil; end;
function dep_004A21E8(A, B, C, D: Single): TV4; begin end;
function dep_004A3724(const A, B: TV3): TV3; begin end;
function dep_004A6D94(const A: TV3): Single; begin Result := 0; end;
function TX.M(var D: Single; var V: TV4; PA, PB: Single): Boolean;
var
  L: TC0089D1DC;
  I: Integer;
  It: TIt;
  R, P: TV4;
  A: TV3;
  procedure dep_007AF270(Node: TN);
  begin
    if PA + PB > D then begin V.X := 0; Result := True; end;
  end;
begin
  Result := False;
  D := -3.4e38;
  while False and (@L = nil) do ;
  L := TC0089D1DC.dep_0089DD0C;
  FE8.F10C.dep_00710238(PA, PB, 0.5).dep_008238CC(L);
  for I := 0 to L.FC - 1 do
  begin
    It := L.dep_0089DF30(I);
    if It.dep_0081FFE0 then
    begin
      P := dep_004A21E8(PA, 1, PB, 1);
      dep_004A21A0(A, It.FC.dep_004CA218);
      P.Y := It.FC.dep_004CA428.Y + P.Y + dep_004A6D94(dep_004A3724(It.FC.FA4.dep_00569C0C, A));
      if It.FC.dep_007CD1E0(P, dep_008FA5A4, R, P) then
      begin
        if R.Y > D then
        begin
          D := R.Y;
          V := P;
        end;
        Result := True;
      end;
      dep_007AF270(It.FC);
    end;
  end;
  L.Free;
end;
end.
