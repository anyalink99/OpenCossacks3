unit GB007420D8;
interface
type
TVec3 = record
  X, Y, Z: Single;
end;
TQ = record
  A: array[0..3] of Single;
end;
TBox = record
  A: array[0..5] of Single;
end;
TD0089DD0C = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  constructor dep_0089DD0C;
  function dep_0089DF30(I: Integer): TObject;
end;
TD0089DD0CC = class of TD0089DD0C;
TX = class(TObject)
  procedure dep_0082176C(L: TD0089DD0C; const A, B: TVec3);
  procedure dep_008216CC(L: TD0089DD0C; const A: TVec3);
end;
TW = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: Single;
  FC8: Single;
  FCC: Single;
  function dep_00717620: TQ;
  function dep_00710280: TObject;
  function dep_00710238: TX;
  function dep_00716420(B, C: Integer): TVec3;
end;
TCV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  class function CV8: Boolean; virtual; abstract;
end;
TBB = class(TObject)
  procedure dep_00890D00(const B: TBox);
end;
TP = class(TObject)
  F4: TW;
  Pad0: array[0..$94-9] of Byte;
  F94: Integer;
  F98: Integer;
  Pad1: array[0..$A4-$9C-1] of Byte;
  FA4: TVec3;
  Pad2: array[0..$BC-$B0-1] of Byte;
  FBC: TBox;
  Pad3: array[0..$100-$D4-1] of Byte;
  F100: TBB;
  Pad4: array[0..$11B-$104-1] of Byte;
  F11B: Boolean;
  Pad5: array[0..$120-$11C-1] of Byte;
  F120: TCV;
  Pad6: array[0..$150-$124-1] of Byte;
  F150: Integer;
  F154: Integer;
  Pad7: array[0..$18C-$158-1] of Byte;
  F18C: Integer;
  procedure dep_0073FA38(K: Integer; const A, B: TVec3; var P, Q: Integer);
  procedure sub_007420D8(A, B, C: Integer);
end;
var dep_0089D1DC: TD0089DD0CC;
dep_007C3160: TClass;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
function TD0089DD0C.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TX.dep_0082176C(L: TD0089DD0C; const A, B: TVec3); begin end;
procedure TX.dep_008216CC(L: TD0089DD0C; const A: TVec3); begin end;
function TW.dep_00717620: TQ; begin end;
function TW.dep_00710280: TObject; begin Result := nil; end;
function TW.dep_00710238: TX; begin Result := nil; end;
function TW.dep_00716420(B, C: Integer): TVec3; begin end;
procedure TBB.dep_00890D00(const B: TBox); begin end;
procedure TP.dep_0073FA38(K: Integer; const A, B: TVec3; var P, Q: Integer); begin end;
function dep_004A215C(const A: TQ): TVec3; begin end;
function dep_004CA428(O: TObject): TQ; begin end;
procedure dep_004A2188(var B: TBox; X, Y, Z: Single); begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TP.sub_007420D8(A, B, C: Integer);
var L: TD0089DD0C; V14: TQ; V20: TVec3;
begin
  L := dep_0089D1DC.dep_0089DD0C;
  V14 := F4.dep_00717620;
  F4.dep_00710238.dep_0082176C(L, dep_004A215C(dep_004CA428(F4.dep_00710280)), dep_004A215C(V14));
  F4.dep_00710238.dep_008216CC(L, dep_004A215C(dep_004CA428(F4.dep_00710280)));
  if not F120.CV8 or (L.FC = 0) then
    dep_004A2188(FBC, V14.A[0], 0, V14.A[2])
  else
  begin
    if L.dep_0089DF30(0) is dep_007C3160 then
      V20 := dep_004A215C(dep_004CA428(L.dep_0089DF30(0)))
    else
      V20 := dep_004A215C(V14);
    dep_004A2188(FBC, V20.X, 0, V20.Z);
  end;
  dep_0073FA38(F18C, dep_004A215C(dep_004CA428(F4.dep_00710280)), dep_004A2144(F4.FC4, F4.FCC, -F4.FC8), F150, F154);
  F100.dep_00890D00(FBC);
  F94 := B;
  F98 := C;
  if not F11B then
    FA4 := F4.dep_00716420(B, C);
  L.Destroy;
end;
end.
