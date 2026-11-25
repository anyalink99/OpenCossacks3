unit GB005F81FC;
{$G+}
interface
uses GC005F81FC;
type
TVec4 = record X, Y, Z, W: Single; end;
TRect = record Left, Top, Right, Bottom: Integer; end;
TGL = class(TObject)
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
end;
TA = class(TObject)
  Pad0: array[0..$5F] of Byte;
  F64: TGL;
end;
TM = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TVec4;
end;
TM2 = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: TM;
end;
TM3 = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TM2;
end;
TM4 = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TM3;
end;
TT = class(TObject)
  Pad0: array[0..$1E] of Byte;
  F23: Boolean;
end;
TP = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TM2;
  Pad1: array[0..$27] of Byte;
  F44: TM4;
  function dep_004EFD50: TT;
  function dep_004EFD68: Integer;
  function dep_004EFDA4: Integer;
end;
TV = class(TObject)
  Pad0: array[0..$D3] of Byte;
  FD8: Single;
  Pad1: array[0..3] of Byte;
  FE0: Boolean;
  Pad2: array[0..2] of Byte;
  FE4: TVec4;
  procedure sub_005F81FC(A: TA; R: TRect; P: TP; S1, S2: Single);
end;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFDFC(S, T: Single); stdcall;
procedure dep_004AFE7C(X, Y: Single); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
procedure TGL.dep_0088F0F0(B: Byte); begin end;
procedure TGL.dep_0088FB78(A, B: Byte); begin end;
procedure TGL.dep_0088FC8C(A, B: Integer); begin end;
function TP.dep_004EFD50: TT; begin Result := nil; end;
function TP.dep_004EFD68: Integer; begin Result := 0; end;
function TP.dep_004EFDA4: Integer; begin Result := 0; end;
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFDFC(S, T: Single); stdcall; begin end;
procedure dep_004AFE7C(X, Y: Single); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure TV.sub_005F81FC(A: TA; R: TRect; P: TP; S1, S2: Single);
var T: TT; W, H: Integer; C: TVec4;
begin
  if (R.Right <> R.Left) and (R.Bottom <> R.Top) then begin
    T := P.dep_004EFD50;
    if (T = nil) or T.F23 then begin
      W := R.Right - R.Left;
      H := R.Bottom - R.Top;
    end else begin
      W := P.dep_004EFD68;
      H := P.dep_004EFDA4;
    end;
    if W < 1 then
      W := 1;
    if H < 1 then
      H := 1;
    if 1 - dep_008F4BD4 > FD8 then begin
      A.F64.dep_0088F0F0(2);
      A.F64.dep_0088F0F0(0);
      A.F64.dep_0088FB78(6, 7);
      A.F64.dep_0088FC8C($408, $1602);
      if FE0 then
        C := FE4
      else if P.F44 <> nil then
        C := P.F44.F18.F18.F1C.F18
      else
        C := P.F18.F1C.F18;
      C.W := C.W * FD8;
      dep_004AFCA4(@C);
    end;
    dep_004AFC6C(7);
    dep_004AFDFC(S1, S2);
    dep_004AFE7C(R.Left, -R.Top);
    dep_004AFDFC(S1, S2 - (R.Bottom - R.Top) / H);
    dep_004AFE7C(R.Left, -R.Bottom);
    dep_004AFDFC(S1 + (R.Right - R.Left) / W, S2 - (R.Bottom - R.Top) / H);
    dep_004AFE7C(R.Right, -R.Bottom);
    dep_004AFDFC(S1 + (R.Right - R.Left) / W, S2);
    dep_004AFE7C(R.Right, -R.Top);
    dep_004AFCD4;
  end;
end;
end.
