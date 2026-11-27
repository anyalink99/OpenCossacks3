unit GB005DBE14;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR48 = array[0..3] of TVec3;
TVec4 = record X, Y, Z, W: Single; end;
TMat = array[0..15] of Single;
T140 = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: TR48;
  F98: TR48;
  procedure dep_0082AC38(const A, B: TMat);
  function dep_0082B75C: Single;
  procedure dep_0082B518(var R: TR48; A, B: Single);
  procedure dep_0082B594(var R: TR48; A, B, C: Single);
  procedure dep_0082B65C(var R: TR48; A, B, C, D: Single);
end;
TB4 = class(TObject)
  procedure dep_0081096C(var A, B: Single; var R: TR48);
end;
TB0 = class(TObject)
  Pad0: array[0..$1D4-5] of Byte;
  F1D4: Single;
end;
TX = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TB0;
  FB4: TB4;
  Pad1: array[0..$140-$B8-1] of Byte;
  F140: T140;
  procedure Outer;
end;
function dep_0050FBB4(A, B, C: Single): Boolean;
function dep_004A6B30(A, B, C: Single): Boolean;
implementation
procedure T140.dep_0082AC38(const A, B: TMat); begin end;
function T140.dep_0082B75C: Single; begin Result := 0; end;
procedure T140.dep_0082B518(var R: TR48; A, B: Single); begin end;
procedure T140.dep_0082B594(var R: TR48; A, B, C: Single); begin end;
procedure T140.dep_0082B65C(var R: TR48; A, B, C, D: Single); begin end;
procedure TB4.dep_0081096C(var A, B: Single; var R: TR48); begin end;
function dep_0050FBB4(A, B, C: Single): Boolean; begin Result := False; end;
function dep_004A6B30(A, B, C: Single): Boolean; begin Result := False; end;
procedure TX.Outer;
var A30: TR48; S34, S38: Single; A68: TR48; MAC, MEC: TMat; F0, F4, F8, FC, L100: Single;
  procedure sub_005DBE14;
  var I: Integer;
  begin
    F140.dep_0082AC38(MAC, MEC);
    F0 := 3.4E38;
    F4 := -3.4E38;
    for I := 0 to 1 do
    begin
      if F0 > F140.F98[I].X then F0 := F140.F98[I].X;
      if F0 > F140.F68[I].X then F0 := F140.F68[I].X;
      if F4 < F140.F98[I].X then F4 := F140.F98[I].X;
      if F4 < F140.F68[I].X then F4 := F140.F68[I].X;
    end;
    F8 := F140.dep_0082B75C;
    for I := 0 to 1 do
    begin
      FC := F140.F98[I].X;
      if (FC <> F8) and (FC <> F0) and (FC <> F4) then L100 := FC;
      FC := F140.F68[I].X;
      if (FC <> F8) and (FC <> F0) and (FC <> F4) then L100 := FC;
    end;
    F140.dep_0082B518(A30, L100 - 0.01, F8 - 0.01);
    FB4.dep_0081096C(S34, S38, A30);
    S38 := S38 + FB0.F1D4;
    if S34 < F0 then S34 := 0.01 + F0;
    if dep_0050FBB4(F8, S34, S38) and dep_004A6B30(L100, S34, S38) then
      F140.dep_0082B65C(A68, S34, F8 - 0.01, 0.01 + L100, S38)
    else if dep_0050FBB4(F8, S34, S38) and not dep_004A6B30(L100, S34, S38) then
      F140.dep_0082B594(A68, S34, F8 - 0.01, S38)
    else if not dep_0050FBB4(F8, S34, S38) and dep_004A6B30(L100, S34, S38) then
      F140.dep_0082B594(A68, S34, L100 - 0.01, S38)
    else
      F140.dep_0082B518(A68, S34, S38);
  end;
begin
  sub_005DBE14;
end;
end.
