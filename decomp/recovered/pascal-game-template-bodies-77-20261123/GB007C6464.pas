//keep_classes ["TC0081EC58"]
unit GB007C6464;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TPR = record
  Pad0: array[0..$C-1] of Byte;
  FC: Boolean;
  FD: Boolean;
  Pad1: array[0..$14-$E-1] of Byte;
  F14: Byte;
  F15: Byte;
  F16: Byte;
  Pad2: Byte;
  F18: TVec4;
  Pad3: array[0..$30-$28-1] of Byte;
  F30: Single;
  Pad4: array[0..$3C-$34-1] of Byte;
  F3C: Byte;
  F3D: Byte;
  F3E: Byte;
  F3F: Byte;
  F40: Integer;
  F44: Boolean;
  Pad5: array[0..$4C-$45-1] of Byte;
  F4C: Boolean;
  F4D: Boolean;
  Pad6: array[0..$50-$4E-1] of Byte;
  F50: array[0..11] of Integer;
  F80: Integer;
end;
TP = ^TPR;
TW98 = class(TObject)
end;
TC0081EC58 = class(TW98)
  Pad0: array[0..$50-5] of Byte;
  F50: Integer;
  procedure dep_0081FE6C(B: Byte);
  procedure dep_0081FE94(B: Byte);
  procedure dep_0081FEBC(B: Byte);
  procedure dep_0081FEE4(const V: TVec4);
  procedure dep_0081FF38(S: Single);
  procedure dep_0081FDCC(B: Boolean);
  procedure dep_0081FFCC(B: Byte);
  procedure dep_0081FFE8(B: Byte);
  procedure dep_00820030(B: Byte);
  procedure dep_0081FF74(B: Byte);
end;
TW198 = class(TObject)
  F4: Integer;
  F8: Boolean;
  Pad0: array[0..$C-9-1] of Byte;
  FC: array[0..11] of Integer;
  F3C: Integer;
  F40: Integer;
end;
TEv = procedure of object;
TV007C6464 = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TW98;
  Pad1: array[0..$110-$9C-1] of Byte;
  F110: TEv;
  Pad2: array[0..$198-$118-1] of Byte;
  F198: TW198;
  procedure dep_007CFA24(B: Boolean);
  procedure dep_007CF4F4;
  procedure sub_007C6464(const P: TPR);
end;
implementation
procedure TC0081EC58.dep_0081FE6C(B: Byte); begin end;
procedure TC0081EC58.dep_0081FE94(B: Byte); begin end;
procedure TC0081EC58.dep_0081FEBC(B: Byte); begin end;
procedure TC0081EC58.dep_0081FEE4(const V: TVec4); begin end;
procedure TC0081EC58.dep_0081FF38(S: Single); begin end;
procedure TC0081EC58.dep_0081FDCC(B: Boolean); begin end;
procedure TC0081EC58.dep_0081FFCC(B: Byte); begin end;
procedure TC0081EC58.dep_0081FFE8(B: Byte); begin end;
procedure TC0081EC58.dep_00820030(B: Byte); begin end;
procedure TC0081EC58.dep_0081FF74(B: Byte); begin end;
procedure TV007C6464.dep_007CFA24(B: Boolean); begin end;
procedure TV007C6464.dep_007CF4F4; begin end;
procedure TV007C6464.sub_007C6464(const P: TPR);
var
  Q: TW198;
  X: TC0081EC58;
begin Self := Self; Self := Self;
  X := TC0081EC58(F98);
  if TObject(X) is TC0081EC58 then begin
    X.dep_0081FE6C(P.F14);
    X.dep_0081FE94(P.F15);
    X.dep_0081FEBC(P.F16);
    X.dep_0081FEE4(P.F18);
    X.dep_0081FF38(P.F30);
    X.dep_0081FDCC(P.FC);
    X.F50 := P.F40;
    X.dep_0081FFCC(P.F3D);
    X.dep_0081FFE8(P.F3E);
    X.dep_00820030(P.F3F);
    X.dep_0081FF74(P.F3C);
    if P.FC and P.F4C then begin
      dep_007CFA24(True);
      Q := F198;
      Q.F8 := P.F4D;
      Q.FC[0] := P.F50[0]; Q.FC[1] := P.F50[1]; Q.FC[2] := P.F50[2]; Q.FC[3] := P.F50[3];
      Q.FC[4] := P.F50[4]; Q.FC[5] := P.F50[5]; Q.FC[6] := P.F50[6]; Q.FC[7] := P.F50[7];
      Q.FC[8] := P.F50[8]; Q.FC[9] := P.F50[9]; Q.FC[10] := P.F50[10]; Q.FC[11] := P.F50[11];
      Q.F40 := P.F80;
    end else
      dep_007CFA24(False);
  end;
  if P.FC and P.FD and P.F44 then
    F110 := dep_007CF4F4
  else
    F110 := nil;
end;
end.
