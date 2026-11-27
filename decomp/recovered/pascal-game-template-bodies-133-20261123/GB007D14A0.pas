unit GB007D14A0;
interface
{$G+}
uses GC007D14A0;
type
TIP = record A, B: Integer; end;
TVec2 = record X, Y: Single; end;
T44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TA4 = class(TObject)
  Pad0: array[0..$F8-5] of Byte;
  FF8: Single;
end;
T8B = class(TObject)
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
  procedure V41(P: Pointer); virtual;
end;
T8 = class(T8B)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  F48: Pointer;
  Pad1: array[0..$A4-$4C-1] of Byte;
  FA4: TA4;
  procedure V41(P: Pointer); override;
  function dep_007CC45C: TVec3;
  procedure dep_007C80D8(S: Single);
end;
TX = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..$20-$C-1] of Byte;
  F20: TVec3;
  Pad1: array[0..$F0-$2C-1] of Byte;
  FF0: Integer;
  Pad2: array[0..$FE-$F4-1] of Byte;
  FFE: Boolean;
  Pad3: array[0..$108-$FF-1] of Byte;
  F108: Boolean;
  function dep_007D0BE4(const A: TVec3; S, Y, X: Single): Boolean;
  procedure sub_007D14A0(var P: TVec2);
end;
function dep_004A2520(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_0050FD4C(const A, M: TVec3): Boolean;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A6E64(V, A, B: Single): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
function dep_004A2A60(const A, B: TVec3): TVec3;
implementation
function T44.dep_00890D28: TVec3; begin end;
procedure T8B.V0; begin end;
procedure T8B.V1; begin end;
procedure T8B.V2; begin end;
procedure T8B.V3; begin end;
procedure T8B.V4; begin end;
procedure T8B.V5; begin end;
procedure T8B.V6; begin end;
procedure T8B.V7; begin end;
procedure T8B.V8; begin end;
procedure T8B.V9; begin end;
procedure T8B.V10; begin end;
procedure T8B.V11; begin end;
procedure T8B.V12; begin end;
procedure T8B.V13; begin end;
procedure T8B.V14; begin end;
procedure T8B.V15; begin end;
procedure T8B.V16; begin end;
procedure T8B.V17; begin end;
procedure T8B.V18; begin end;
procedure T8B.V19; begin end;
procedure T8B.V20; begin end;
procedure T8B.V21; begin end;
procedure T8B.V22; begin end;
procedure T8B.V23; begin end;
procedure T8B.V24; begin end;
procedure T8B.V25; begin end;
procedure T8B.V26; begin end;
procedure T8B.V27; begin end;
procedure T8B.V28; begin end;
procedure T8B.V29; begin end;
procedure T8B.V30; begin end;
procedure T8B.V31; begin end;
procedure T8B.V32; begin end;
procedure T8B.V33; begin end;
procedure T8B.V34; begin end;
procedure T8B.V35; begin end;
procedure T8B.V36; begin end;
procedure T8B.V37; begin end;
procedure T8B.V38; begin end;
procedure T8B.V39; begin end;
procedure T8B.V40; begin end;
procedure T8B.V41(P: Pointer); begin end;
procedure T8.V41(P: Pointer); begin end;
function T8.dep_007CC45C: TVec3; begin end;
procedure T8.dep_007C80D8(S: Single); begin end;
function TX.dep_007D0BE4(const A: TVec3; S, Y, X: Single): Boolean; begin Result := False; end;
function dep_004A2520(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_0050FD4C(const A, M: TVec3): Boolean; begin Result := False; end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6E64(V, A, B: Single): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_007D14A0(var P: TVec2);
var D: Single; A, B: TVec3; R: Boolean;
begin
  A := dep_004A2520(F20, F8.F44.dep_00890D28);
  A.Y := 0;
  B := F8.dep_007CC45C;
  B.Y := 0;
  dep_004A328C(B);
  if dep_0050FD4C(A, dep_008F4A98) then
    A := B;
  D := dep_004A6520(dep_004A67B8(dep_004A6E64(dep_004A3528(A, B), -1, 1)));
  if dep_004A2A60(A, B).Y > 0 then
    R := dep_007D0BE4(A, 1, P.Y, P.X)
  else
    R := dep_007D0BE4(A, -1, P.Y, P.X);
  F8.V41(F8.F48);
  TIP(P).A := 0;
  TIP(P).B := TIP(P).A;
  if not R then begin
    FF0 := 0;
    FFE := False;
    F108 := True;
    F8.FA4.FF8 := 1;
    F8.dep_007C80D8(1);
  end else begin
    F108 := False;
    F8.FA4.FF8 := 1;
  end;
end;
end.
