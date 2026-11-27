unit GB007CBA68;
interface
type
PVec4 = ^TVec4;
TVec4 = record X, Y, Z, W: Single; end;
THeightFunc = function(X, Y, Z, W: Single): Single of object;
T38 = class(TObject)
  Pad0: array[4..$2F] of Byte;
  F30: TVec4;
end;
T44 = class(TObject)
  Pad0: array[4..$1B] of Byte;
  F1C: TVec4;
end;
T4C = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: Single;
end;
TC8 = class(TObject)
  Pad0: array[4..$4B] of Byte;
  F4C: T4C;
end;
TCC = class(TObject)
  procedure dep_007D6348(const A, B: TVec4; var O1, O2: TVec4);
end;
TX = class(TObject)
  Pad0: array[4..$37] of Byte;
  F38: T38;
  Pad1: array[$3C..$43] of Byte;
  F44: T44;
  Pad2: array[$48..$C7] of Byte;
  FC8: TC8;
  FCC: TCC;
  Pad3: array[$D0..$DB] of Byte;
  FDC: TVec4;
  Pad4: array[$EC..$153] of Byte;
  F154: Integer;
  F158: Integer;
  F15C: Boolean;
  Pad5: array[$15D..$1AF] of Byte;
  FOnHeight: THeightFunc;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  function dep_007CD0D0: Boolean;
  function dep_007CD104: Single;
  function dep_007CD6E8(const A, B: TVec4; S: Single; var P, Q, R: TVec4): Boolean;
  function dep_007CB194(A, B: TVec4; var O1, O2: TVec4): Boolean;
  procedure dep_007CB778(P: PSingle);
  procedure sub_007CBA68(Flag: Boolean);
end;
procedure dep_004A227C(var V: TVec4; const P: TVec4; W: Single);
function dep_004A36CC(const V: TVec4; S: Single): TVec4;
function dep_004A238C(const A, B: TVec4): TVec4;
implementation
procedure TCC.dep_007D6348(const A, B: TVec4; var O1, O2: TVec4); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V19; begin end;
procedure TX.V20; begin end;
procedure TX.V21; begin end;
procedure TX.V22; begin end;
procedure TX.V23; begin end;
procedure TX.V24; begin end;
procedure TX.V25; begin end;
procedure TX.V26; begin end;
procedure TX.V27; begin end;
procedure TX.V28; begin end;
procedure TX.V29; begin end;
procedure TX.V30; begin end;
procedure TX.V31; begin end;
procedure TX.V32; begin end;
procedure TX.V33; begin end;
procedure TX.V34; begin end;
procedure TX.V35; begin end;
procedure TX.V36; begin end;
procedure TX.V37; begin end;
procedure TX.V38; begin end;
procedure TX.V39; begin end;
procedure TX.V40; begin end;
procedure TX.V41; begin end;
procedure TX.V42; begin end;
function TX.dep_007CD0D0: Boolean; begin Result := False; end;
function TX.dep_007CD104: Single; begin Result := 0; end;
function TX.dep_007CD6E8(const A, B: TVec4; S: Single; var P, Q, R: TVec4): Boolean; begin Result := False; end;
function TX.dep_007CB194(A, B: TVec4; var O1, O2: TVec4): Boolean; begin Result := False; end;
procedure TX.dep_007CB778(P: PSingle); begin end;
procedure dep_004A227C(var V: TVec4; const P: TVec4; W: Single); begin end;
function dep_004A36CC(const V: TVec4; S: Single): TVec4; begin end;
function dep_004A238C(const A, B: TVec4): TVec4; begin end;
procedure TX.sub_007CBA68(Flag: Boolean);
var
  H, L: Single;
  VA, VB, T, O2, O1, P, Q, R: TVec4;
  R1, R2: Boolean;
begin
  if F15C then Exit;
  if dep_007CD0D0 and (F158 > 0) then
  begin
    VA := F38.F30;
    VB := F44.F1C;
    VB.Y := VA.Y;
    R1 := dep_007CB194(VA, VB, O1, O2);
    if R1 then
      FCC.dep_007D6348(PVec4(@VA)^, PVec4(@VB)^, O1, O2);
    dep_004A227C(T, FDC, 0);
    L := dep_007CD104;
    VA := dep_004A238C(O1, dep_004A36CC(T, L));
    VA.W := 1;
    O1.Y := FOnHeight(O1.X, O1.Y, O1.Z, FC8.F4C.F10);
    O1.X := 0.001 + O1.X;
    O1 := dep_004A238C(O1, dep_004A36CC(T, L));
    O1.W := 1;
    R2 := dep_007CD6E8(VA, O1, L, P, Q, R);
    if R2 then
      O1 := P
    else
      O1 := VA;
    if not R1 and not R2 then
      F44.F1C.Y := FOnHeight(F44.F1C.X, F44.F1C.Y, F44.F1C.Z, FC8.F4C.F10)
    else
    begin
      O1 := dep_004A238C(O1, dep_004A36CC(T, -L));
      O1.W := 1;
      F44.F1C := O1;
    end;
    if Flag then V42;
  end
  else
  begin
    H := FOnHeight(F44.F1C.X, F44.F1C.Y, F44.F1C.Z, FC8.F4C.F10);
    if F154 > 0 then
      dep_007CB778(@H);
    if H <> F44.F1C.Y then
    begin
      F44.F1C.Y := H;
      if Flag then V42;
    end;
  end;
  F15C := True;
end;

end.
