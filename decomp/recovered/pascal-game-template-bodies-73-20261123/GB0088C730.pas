unit GB0088C730;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
PSingle = ^Single;
TC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec4;
end;
TItem = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC, F10: TC;
  F14, F18, F1C: Single;
end;
TArr = array[0..1023] of TItem;
TLst = class(TObject)
  F4: ^TArr;
end;
TCnt = class(TObject)
  function dep_00425DDC: Integer;
end;
TV = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: TCnt;
  F8C: TLst;
  Pad1: array[0..3] of Byte;
  F94, F98: TC;
  Pad2: array[0..$A0-$9C-1] of Byte;
  FA0: Boolean;
  Pad3: array[0..2] of Byte;
  FA4, FA8, FAC, FB0: Single;
  procedure sub_0088C730(var T: Single; var A: TVec4; var B: TVec4);
end;
procedure dep_004A2DF4(const X, Y: TVec4; var R: TVec4; T: Single);
implementation
procedure dep_004A2DF4(const X, Y: TVec4; var R: TVec4; T: Single); begin end;
function TCnt.dep_00425DDC: Integer; begin Result := 0; end;
procedure TV.sub_0088C730(var T: Single; var A: TVec4; var B: TVec4);
var J, K: Integer; F: Single; It, Prev: TItem; L: TCnt; N: Integer; PF: PSingle;
begin
  L := F88;
  N := L.dep_00425DDC - 1;
  if N < 0 then begin
    A := F94.F18;
    B := F98.F18;
  end else begin
    if N > 0 then begin
      K := -1;
      for J := 0 to N do
        if F8C.F4^[J].F14 < T then K := J;
      if N > K then Inc(K);
    end else K := 0;
    case K of
      0: begin
        It := F8C.F4^[K];
        F := T * It.F18;
        dep_004A2DF4(F94.F18, It.FC.F18, A, F);
        dep_004A2DF4(F98.F18, It.F10.F18, B, F);
      end;
    else
      It := F8C.F4^[K];
      Prev := F8C.F4^[K - 1];
      F := (T - Prev.F14) * Prev.F1C;
      dep_004A2DF4(Prev.FC.F18, It.FC.F18, A, F);
      dep_004A2DF4(Prev.F10.F18, It.F10.F18, B, F);
    end;
  end;
  if FA0 then begin
    PF := @FA4;
    A.X := (FA8 - A.X) * PF^ + A.X;
    A.Y := (FAC - A.Y) * PF^ + A.Y;
    A.Z := (FB0 - A.Z) * PF^ + A.Z;
    B.X := (FA8 - B.X) * PF^ + B.X;
    B.Y := (FAC - B.Y) * PF^ + B.Y;
    B.Z := (FB0 - B.Z) * PF^ + B.Z;
  end;
end;
end.
