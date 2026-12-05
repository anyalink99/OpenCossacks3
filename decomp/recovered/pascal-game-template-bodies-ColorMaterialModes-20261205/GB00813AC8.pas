unit GB00813AC8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TEv = procedure of object;
TBox = object
  Pad: array[0..15] of Byte;
  procedure dep_00828E3C(var A, B: TVec3);
end;
TGL = class(TObject)
  Pad0: array[4..$8B] of Byte;
  F8C: set of 0..7;
  Pad1: array[$8D..$AF] of Byte;
  FB0: Cardinal;
  FB4: Cardinal;
  Pad2: array[$B8..$14F] of Byte;
  F150: Integer;
  F154: Integer;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088F35C(A: Integer; B: Cardinal);
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
  procedure dep_0088F7BC;
  procedure dep_0088F0E0(A: Byte; B: Boolean);
end;
TP = packed record
  Pad0: array[0..$63] of Byte;
  F64: TGL;
  Pad1: array[$68..$101] of Byte;
  F102: Boolean;
end;
TLst = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Integer;
  procedure dep_0089DD90(T: TObject);
  function dep_0089DF30(I: Integer): TObject;
end;
TMgr = class(TObject)
  Pad0: array[4..$37] of Byte;
  F38: TLst;
  Pad1: array[$3C..$3F] of Byte;
  F40: TEv;
  F48: TEv;
  procedure dep_0081ADF8(A: Integer; B, C: Single);
  procedure dep_0081AE94(I: Integer; A, B: Single);
  procedure dep_0081AEAC(J: Integer; A, B: Single);
end;
TTile = class(TObject)
  Pad0: array[4..$23] of Byte;
  F24: Boolean;
  Pad1: array[$25..$2B] of Byte;
  F2C: Integer;
  procedure dep_00818920(M: TMgr; B: Byte);
  function dep_0081A85C: Integer;
  procedure dep_00819E58(M: TMgr);
end;
TPt = packed record X, Y: Integer; end;
TArr = array[0..0] of TTile; PArr = ^TArr;
TRows = array[0..0] of PArr; PRows = ^TRows;
TDim = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TF16C = class(TObject)
  procedure dep_004EF810(const P: TP);
  procedure dep_004EFAFC(const P: TP);
end;
{$A1}
TX = class(TObject)
  Pad0: array[4..$9F] of Byte;
  FA0: TDim;
  Pad1: array[$A4..$AB] of Byte;
  FAC: Pointer;
  FB0: TEv;
  FB8: TEv;
  FC0: TEv;
  FC8: Byte;
  FC9: Byte;
  Pad2: array[$CA..$CB] of Byte;
  FCC: TBox;
  Pad3: array[$DC..$12B] of Byte;
  F12C: TMgr;
  F130: PRows;
  Pad4: array[$134..$13B] of Byte;
  F13C: Integer;
  Pad5: array[$140..$147] of Byte;
  F148: set of 0..31;
  F14C: Integer;
  F150: Byte;
  Pad6: array[$151..$153] of Byte;
  F154: Single;
  F158: Single;
  Pad7: array[$15C..$167] of Byte;
  F168: Byte;
  Pad8: array[$169..$16B] of Byte;
  F16C: TF16C;
  procedure dep_008185C0;
  procedure dep_00818554;
  procedure dep_00812E34;
  procedure dep_0081805C;
  function dep_0081827C(S: Single): Integer;
  function dep_008182CC(S: Single): Integer;
  procedure sub_00813AC8(const P: TP);
end;
{$A8}
const
  { glColorMaterial modes by colour-material mode 1..4 (0 = none): GL_EMISSION, GL_AMBIENT, GL_DIFFUSE,
    GL_AMBIENT_AND_DIFFUSE (identifier not evidenced; value, type and placement proved by the compile, owner
    decision Q-DATA9-1). }
  ColorMaterialModes: array[1..4] of Integer = ($1600, $1200, $1201, $1602);
var
  dep_008FC1E8: PInteger;
  dep_008FBB2C: PInteger;
procedure dep_004AFC7C(L: Integer); stdcall;
implementation
procedure dep_004AFC7C(L: Integer); stdcall; begin end;
procedure TBox.dep_00828E3C(var A, B: TVec3); begin end;
procedure TGL.dep_0088EFE8(B: Byte); begin end;
procedure TGL.dep_0088F35C(A: Integer; B: Cardinal); begin end;
procedure TGL.dep_0088EF90(B: Byte); begin end;
procedure TGL.dep_0088FC8C(A, B: Integer); begin end;
procedure TGL.dep_0088F7BC; begin end;
procedure TGL.dep_0088F0E0(A: Byte; B: Boolean); begin end;
procedure TLst.dep_0089DD90(T: TObject); begin end;
function TLst.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TMgr.dep_0081ADF8(A: Integer; B, C: Single); begin end;
procedure TMgr.dep_0081AE94(I: Integer; A, B: Single); begin end;
procedure TMgr.dep_0081AEAC(J: Integer; A, B: Single); begin end;
procedure TTile.dep_00818920(M: TMgr; B: Byte); begin end;
function TTile.dep_0081A85C: Integer; begin Result := 0; end;
procedure TTile.dep_00819E58(M: TMgr); begin end;
procedure TF16C.dep_004EF810(const P: TP); begin end;
procedure TF16C.dep_004EFAFC(const P: TP); begin end;
procedure TX.dep_008185C0; begin end;
procedure TX.dep_00818554; begin end;
procedure TX.dep_00812E34; begin end;
procedure TX.dep_0081805C; begin end;
function TX.dep_0081827C(S: Single): Integer; begin Result := 0; end;
function TX.dep_008182CC(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_00813AC8(const P: TP);
var
  A, B: TPt;
  I: Integer;
  B18, B19: Boolean;
  D1C, D20: Cardinal;
  D24, D28: Integer;
  J: Integer;
  T: TTile;
  V30, V3C: TVec3;
begin
  if (FA0 = nil) or (FA0.F4 = 0) or (FA0.F8 = 0) or (FAC = nil) then Exit;
  if Assigned(FB8) then F12C.F48 := FB8
  else if Assigned(FC0) then F12C.F48 := dep_008185C0
  else F12C.F48 := dep_00818554;
  if Assigned(FB0) then F12C.F40 := FB0
  else F12C.F40 := dep_00812E34;
  if 0 in F148 then dep_0081805C;
  FCC.dep_00828E3C(V30, V3C);
  A.X := dep_0081827C(V30.X);
  A.Y := dep_008182CC(V30.Z);
  B.X := dep_0081827C(V3C.X);
  B.Y := dep_008182CC(V3C.Z);
  F12C.dep_0081ADF8(F13C, F154, F158);
  for I := A.X to B.X do begin
    F12C.dep_0081AE94(I, I * F13C - FA0.F4 div 2, (I + 1) * F13C - FA0.F4 div 2);
    for J := A.Y to B.Y do begin
      T := F130[I][J];
      if T.F24 then begin
        F12C.dep_0081AEAC(J, -(J + 1) * F13C + FA0.F8 div 2, -J * F13C + FA0.F8 div 2);
        T.dep_00818920(F12C, F168);
      end else if T.dep_0081A85C = 0 then begin
        F12C.dep_0081AEAC(J, -(J + 1) * F13C + FA0.F8 div 2, -J * F13C + FA0.F8 div 2);
        T.dep_00819E58(F12C);
      end;
      F12C.F38.dep_0089DD90(T);
      Inc(F14C, T.F2C);
    end;
  end;
  if not P.F102 and ((9 in F148) or (F150 <> 0)) then begin
    if 9 in F148 then begin
      B19 := 4 in P.F64.F8C;
      D1C := P.F64.FB0;
      D20 := P.F64.FB4;
      P.F64.dep_0088EFE8(4);
      P.F64.dep_0088F35C($408, $1B02);
    end;
    if F150 <> 0 then begin
      B18 := 3 in P.F64.F8C;
      D24 := P.F64.F150;
      D28 := P.F64.F154;
      P.F64.dep_0088EF90(3);
      P.F64.dep_0088FC8C($408, ColorMaterialModes[F150]);
      P.F64.dep_0088F7BC;
    end;
  end;
  if (FC9 <> 2) and (F12C.F38.FC > 0) then begin
    if not P.F102 then F16C.dep_004EF810(P);
    for J := 0 to F12C.F38.FC - 1 do begin
      T := TTile(F12C.F38.dep_0089DF30(J));
      dep_004AFC7C(T.dep_0081A85C);
      Inc(dep_008FC1E8^);
      Inc(dep_008FBB2C^, T.F2C);
    end;
    if not P.F102 then F16C.dep_004EFAFC(P);
  end;
  if not P.F102 and ((9 in F148) or (F150 <> 0)) then begin
    if 9 in F148 then begin
      P.F64.dep_0088F0E0(4, B19);
      if D1C > 0 then P.F64.dep_0088F35C($404, D1C);
      if D20 > 0 then P.F64.dep_0088F35C($405, D20);
    end;
    if F150 <> 0 then begin
      P.F64.dep_0088F0E0(3, B18);
      P.F64.dep_0088FC8C(D24, D28);
    end;
  end;
end;
end.
