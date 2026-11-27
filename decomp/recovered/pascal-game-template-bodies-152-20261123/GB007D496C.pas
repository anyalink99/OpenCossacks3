unit GB007D496C;
{$G+}
interface
uses GC007D496C;
type
TSet8 = set of 0..7;
TVec3 = record X, Y, Z: Single; end;
TNode = class(TObject)
  Pad0: array[4..$1B] of Byte;
  P: TVec3;
  procedure dep_00890C7C(const V: TVec3);
end;
TF8B = class(TObject)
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
  procedure V41(N: TNode); virtual;
  end;
TF8 = class(TF8B)
  Pad0: array[4..$43] of Byte;
  F44: TNode;
  F48: TNode;
  procedure V41(N: TNode); override;
  procedure dep_007C7F3C;
end;
TX = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: TF8;
  Pad1: array[$C..$48] of Byte;
  F49: TSet8;
  Pad2: array[$4A..$9B] of Byte;
  F9C: Boolean;
  Pad3: array[$9D..$9F] of Byte;
  FA0: TVec3;
  FAC: TVec3;
  FB8: TVec3;
  FC4: Single;
  FC8: Single;
  FCC: Single;
  FD0: Single;
  FD4: Single;
  FD8: Single;
  FDC: Boolean;
  procedure dep_007D297C(O: TX);
  procedure sub_007D496C(DT: Double);
end;
var
  dep_008FA5EC: Single;
function dep_00872CE4: TDTM;
function dep_004A64E4(A: Single): Extended;
function dep_005103E0(const A, B: TVec3): Extended;
procedure dep_004A328C(var V: TVec3);
implementation
procedure TNode.dep_00890C7C(const V: TVec3); begin end;
procedure TF8B.V0; begin end;
procedure TF8B.V1; begin end;
procedure TF8B.V2; begin end;
procedure TF8B.V3; begin end;
procedure TF8B.V4; begin end;
procedure TF8B.V5; begin end;
procedure TF8B.V6; begin end;
procedure TF8B.V7; begin end;
procedure TF8B.V8; begin end;
procedure TF8B.V9; begin end;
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
procedure TF8B.V41(N: TNode); begin end;
procedure TF8.V41(N: TNode); begin end;
procedure TF8.dep_007C7F3C; begin end;
procedure TX.dep_007D297C(O: TX); begin end;
function dep_00872CE4: TDTM; begin Result := nil; end;
function dep_004A64E4(A: Single): Extended; begin Result := 0; end;
function dep_005103E0(const A, B: TVec3): Extended; begin Result := 0; end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure TX.sub_007D496C(DT: Double);
begin
  if not F9C then Exit;
  FD4 := dep_00872CE4.dep_00872DBC * DT * FCC + FD4;
  if FD4 > 0 then
    if dep_005103E0(FA0, FAC) / (Cos(dep_004A64E4(FC4)) * FC8) < FD4 then
    begin
      F9C := False;
      FD4 := dep_005103E0(FA0, FAC) / (Cos(dep_004A64E4(FC4)) * FC8);
      F8.F44.P.X := FAC.X;
      F8.F44.P.Z := FAC.Z;
      if 2 in F49 then
        F8.F44.P.Y := FAC.Y
      else
        F8.F44.P.Y := dep_008FA508.dep_007101F8.dep_00810498(F8.F44.P.X, -F8.F44.P.Z);
      FB8.Y := FB8.Y - Random - 0.1;
      dep_004A328C(FB8);
      F8.F48.dep_00890C7C(FB8);
      F8.dep_007C7F3C;
      with F8 do V41(F48);
      dep_007D297C(Self);
    end
    else
    begin
      F8.F44.P.X := FC8 * FD4 * FB8.X * Cos(dep_004A64E4(FC4)) + FA0.X;
      F8.F44.P.Y := FC8 * FD4 * Sin(dep_004A64E4(FC4)) - Sqr(FD4) * dep_008FA5EC / 2 + FA0.Y;
      F8.F44.P.Z := FC8 * FD4 * FB8.Z * Cos(dep_004A64E4(FC4)) + FA0.Z;
      if FDC then
      begin
        FB8.Y := (FC8 * Sin(dep_004A64E4(FC4)) - FD4 * dep_008FA5EC) / (FC8 * Cos(dep_004A64E4(FC4)));
        F8.F48.P := FB8;
      end;
      F8.dep_007C7F3C;
      with F8 do V41(F48);
    end;
end;

end.
