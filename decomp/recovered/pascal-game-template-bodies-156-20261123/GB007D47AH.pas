unit GB007D47AH;
interface
type
TVec3 = array[0..2] of Single;
PVec3 = ^TVec3;
PSingle = ^Single;
TO44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TOA4 = class(TObject)
  Pad0: array[0..$F8-5] of Byte;
  FF8: Single;
end;
TF8B = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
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
  procedure VA4(P: Pointer); virtual;
end;
TF8 = class(TF8B)
  Pad0: array[0..$44-5] of Byte;
  F44: TO44;
  F48: Pointer;
  Pad1: array[0..$A4-$4C-1] of Byte;
  FA4: TOA4;
  
  procedure VA4(P: Pointer); override;
function dep_007CC45C: TVec3;
end;
TO78 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TO44;
end;
TV007D47A8 = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: TF8;
  Pad1: array[0..$38-$C-1] of Byte;
  F38: Single;
  Pad2: array[0..$4C-$3C-1] of Byte;
  F4C: Pointer;
  Pad3: array[0..$78-$50-1] of Byte;
  F78: TO78;
  F7C: Byte;
  Pad4: array[0..$80-$7D-1] of Byte;
  F80: TVec3;
  F8C: TVec3;
  Pad5: array[0..$108-$98-1] of Byte;
  F108: Boolean;
  function dep_007D0BE4(const V: TVec3; S, A, B: Single): Boolean;
  procedure dep_007D2788(B: Boolean);
  procedure dep_007D243C(Sender: TObject);
  procedure sub_007D47A8(A, B: Single);
end;
var dep_008FC308: PVec3;
var dep_008FC428: PSingle;
function dep_004A2520(const V1, V2: TVec3): TVec3;
function dep_0050FD4C(var V1; const V2): Boolean;
function dep_004A3528(const V1, V2: TVec3): Single;
function dep_004A6E64(X, Lo, Hi: Single): Single;
function dep_004A2A60(const V1, V2: TVec3): TVec3;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
implementation
function TO44.dep_00890D28: TVec3; begin end;
procedure TF8B.V00; begin end;
procedure TF8B.V01; begin end;
procedure TF8B.V02; begin end;
procedure TF8B.V03; begin end;
procedure TF8B.V04; begin end;
procedure TF8B.V05; begin end;
procedure TF8B.V06; begin end;
procedure TF8B.V07; begin end;
procedure TF8B.V08; begin end;
procedure TF8B.V09; begin end;
procedure TF8B.V10; begin end;
procedure TF8B.V11; begin end;
procedure TF8B.V12; begin end;
procedure TF8B.V13; begin end;
procedure TF8B.V14; begin end;
procedure TF8B.V15; begin end;
procedure TF8B.V16; begin end;
procedure TF8B.V17; begin end;
procedure TF8B.V18; begin end;
procedure TF8B.V19; begin end;
procedure TF8B.V20; begin end;
procedure TF8B.V21; begin end;
procedure TF8B.V22; begin end;
procedure TF8B.V23; begin end;
procedure TF8B.V24; begin end;
procedure TF8B.V25; begin end;
procedure TF8B.V26; begin end;
procedure TF8B.V27; begin end;
procedure TF8B.V28; begin end;
procedure TF8B.V29; begin end;
procedure TF8B.V30; begin end;
procedure TF8B.V31; begin end;
procedure TF8B.V32; begin end;
procedure TF8B.V33; begin end;
procedure TF8B.V34; begin end;
procedure TF8B.V35; begin end;
procedure TF8B.V36; begin end;
procedure TF8B.V37; begin end;
procedure TF8B.V38; begin end;
procedure TF8B.V39; begin end;
procedure TF8B.V40; begin end;
procedure TF8B.VA4(P: Pointer); begin end;
procedure TF8.VA4(P: Pointer); begin end;
function TF8.dep_007CC45C: TVec3; begin end;
function TV007D47A8.dep_007D0BE4(const V: TVec3; S, A, B: Single): Boolean; begin Result := False; end;
procedure TV007D47A8.dep_007D2788(B: Boolean); begin end;
procedure TV007D47A8.dep_007D243C(Sender: TObject); begin end;
function dep_004A2520(const V1, V2: TVec3): TVec3; begin end;
function dep_0050FD4C(var V1; const V2): Boolean; begin Result := False; end;
function dep_004A3528(const V1, V2: TVec3): Single; begin Result := 0; end;
function dep_004A6E64(X, Lo, Hi: Single): Single; begin Result := 0; end;
function dep_004A2A60(const V1, V2: TVec3): TVec3; begin end;
function dep_004A67B8(X: Single): Single; begin Result := 0; end;
function dep_004A6520(X: Single): Single; begin Result := 0; end;
procedure TV007D47A8.sub_007D47A8(A, B: Single);
var Ang: Single; V, W: TVec3; O: TO78; R: Boolean;
begin
  if F7C <> 0 then
  begin
    V := F8.dep_007CC45C;
    case F7C of
      1:
        begin
          O := F78;
          if O <> nil then
          begin
            V := dep_004A2520(O.F44.dep_00890D28, F8.F44.dep_00890D28);
            V[1] := 0;
          end;
        end;
      2:
        begin
          V := dep_004A2520(F8C, F8.F44.dep_00890D28);
          V[1] := 0;
        end;
      3:
        begin
          V := F80;
          V[1] := 0;
        end;
    end;
    W := F8.dep_007CC45C;
    if dep_0050FD4C(V, dep_008FC308^) then
      V := W;
    Ang := dep_004A6520(dep_004A67B8(dep_004A6E64(dep_004A3528(V, W), -1, 1)));
    if dep_004A2A60(V, W)[1] > 0 then
      R := dep_007D0BE4(V, 1, A, B)
    else
      R := dep_007D0BE4(V, -1, A, B);
    F8.VA4(F8.F48);
    if (not R) or (F38 < dep_008FC428^) then
    begin
      dep_007D2788(False);
      dep_007D243C(Self);
    end
    else if F4C <> nil then
    begin
      F108 := False;
      F8.FA4.FF8 := 1;
    end;
  end;
end;
end.
