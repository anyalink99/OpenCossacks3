unit GB007CEF80;
interface
{$G+}
uses GC007CEF80;
type
PMatrix = ^TMatrix;
PVec3 = ^TVec3;
TR1E0 = record N: Integer; A, B, C: TVec3; end;
TObj5658 = class(TObject)
  procedure dep_005624F4(P: Integer; var A, B: TVec3);
end;
TA0 = class(TObject)
  function dep_005658F4(I: Integer): TObj5658;
end;
TFA4 = class(TObject)
  F4: array[0..38] of Integer;
  FA0: TA0; FA4: Integer;
end;
TV1C = class(TObject)
  F4: array[0..5] of Integer;
  F1C: TVec4;
end;
TF50 = class(TObject)
  F4: array[0..5] of Integer;
  F1C, F20, F24: Single;
end;
TF58 = class(TObject)
  function dep_004CC288: PMatrix;
end;
TX = class(TObject)
  F4: array[0..15] of Integer;
  F44, F48, F4C: TV1C;
  F50: TF50;
  F54: Integer;
  F58: TF58;
  F5C: array[0..16] of Integer;
  FA0: Boolean;
  FA4: TFA4;
  FA8: array[0..42] of Integer;
  F154, F158: Integer;
  F15C: Boolean;
  function dep_004CA154: PMatrix;
  function dep_004CA480: PVec3;
  function dep_007CA844: Single;
  function dep_007CAE88(var S: Single; var V: TVec4; var A, B: TVec4; var R: TR1E0): Boolean;
  procedure dep_004CC298(const M: TMatrix);
  procedure sub_007CEF80(P1: Integer; P2: Boolean);
end;
procedure dep_004A229C(var D: TVec4; const S: TVec4);
function dep_004A4910(const V: TVec3; const M: TMatrix): TVec3;
procedure dep_004A23F8(var D: TVec3; const S: TVec3);
procedure dep_004A35D4(var D: TVec3; S: Single);
procedure dep_004A2414(var D: TVec3; const S: TVec3);
procedure dep_004A21A0(var D: TVec3; const S: TVec3);
procedure dep_004A227C(var D: TVec4; const V: TVec3; W: Single);
procedure dep_004A21B4(var D: TVec3; const S: TVec3);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2A60(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_004A4814(const V: TVec4; const M: TMatrix): TVec4;
function dep_004A21C8(const V: TVec3; W: Single): TVec4;
procedure dep_004A3418(var V: TVec4);
function dep_004A2A94(const A, B: TVec4): TVec4;
procedure dep_004A50B8(var M: TMatrix);
function dep_004A36CC(const V: TVec4; S: Single): TVec4;
implementation
procedure TObj5658.dep_005624F4(P: Integer; var A, B: TVec3); begin end;
function TF58.dep_004CC288: PMatrix; begin Result := nil; end;
function TX.dep_004CA154: PMatrix; begin Result := nil; end;
function TX.dep_004CA480: PVec3; begin Result := nil; end;
function TX.dep_007CA844: Single; begin Result := 0; end;
function TX.dep_007CAE88(var S: Single; var V: TVec4; var A, B: TVec4; var R: TR1E0): Boolean; begin Result := False; end;
procedure TX.dep_004CC298(const M: TMatrix); begin end;
function TA0.dep_005658F4(I: Integer): TObj5658; begin Result := nil; end;
procedure dep_004A229C(var D: TVec4; const S: TVec4); begin end;
function dep_004A4910(const V: TVec3; const M: TMatrix): TVec3; begin end;
procedure dep_004A23F8(var D: TVec3; const S: TVec3); begin end;
procedure dep_004A35D4(var D: TVec3; S: Single); begin end;
procedure dep_004A2414(var D: TVec3; const S: TVec3); begin end;
procedure dep_004A21A0(var D: TVec3; const S: TVec3); begin end;
procedure dep_004A227C(var D: TVec4; const V: TVec3; W: Single); begin end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_004A4814(const V: TVec4; const M: TMatrix): TVec4; begin end;
function dep_004A21C8(const V: TVec3; W: Single): TVec4; begin end;
procedure dep_004A3418(var V: TVec4); begin end;
function dep_004A2A94(const A, B: TVec4): TVec4; begin end;
procedure dep_004A50B8(var M: TMatrix); begin end;
function dep_004A36CC(const V: TVec4; S: Single): TVec4; begin end;
procedure TX.sub_007CEF80(P1: Integer; P2: Boolean);
var
  S0: Single;
  M04, M44, M84: TMatrix;
  VC4, VD4, VE4: TVec4;
  VF4, V100, V10C: TVec3;
  M118: TMatrix;
  V158, V168: TVec4;
  V178, V184: TVec3;
  R190, R1A0: TVec4;
  V1B0, V1BC, V1C8, V1D4: TVec3;
  R1E0: TR1E0;
  W: TFA4;
begin
  if P2 then
  begin
    FA4.FA0.dep_005658F4(FA4.FA4).dep_005624F4(P1, V178, V184);
    V1B0 := dep_008F4A98;
    M44 := dep_004CA154^;
    dep_004A229C(M44[3], dep_008F4B34);
    V178 := dep_004A4910(V178, M44);
    V184 := dep_004A4910(V184, M44);
    dep_004A23F8(V1B0, V178);
    dep_004A23F8(V1B0, V184);
    dep_004A35D4(V1B0, 0.5);
    dep_004A2414(V1B0, dep_004CA480^);
  end
  else
    dep_004A21A0(V1B0, dep_004CA480^);
  dep_004A227C(VE4, V1B0, 1);
  S0 := dep_008FA508.dep_007101F8.dep_00810498(VE4.X, -VE4.Z) + dep_007CA844;
  if F154 > 0 then
  begin
    if dep_007CAE88(S0, VE4, R190, R1A0, R1E0) then
    begin
      dep_004A21B4(V1BC, R1E0.A);
      dep_004A21B4(V1C8, R1E0.B);
      dep_004A21B4(V1D4, R1E0.C);
    end
    else
      dep_008FA508.dep_007101F8.dep_0081197C(V1B0, V1BC, V1C8, V1D4);
  end
  else
    dep_008FA508.dep_007101F8.dep_0081197C(V1B0, V1BC, V1C8, V1D4);
  if not FA0 then
  begin
    M84 := F58.dep_004CC288^;
    M118 := M84;
    dep_004A50B8(M118);
  end
  else
  begin
    M84 := dep_008F4B44;
    M118 := dep_008F4B44;
  end;
  V100 := dep_004A2504(V1C8, V1BC);
  V10C := dep_004A2504(V1D4, V1BC);
  VF4 := dep_004A2A60(V100, V10C);
  dep_004A328C(VF4);
  V158 := dep_004A4814(F4C.F1C, M84);
  V168 := dep_004A4814(F48.F1C, M84);
  V168 := dep_004A21C8(VF4, 0);
  dep_004A3418(V168);
  VD4 := dep_004A2A94(V158, V168);
  V158 := dep_004A2A94(V168, VD4);
  dep_004A3418(V158);
  VC4 := dep_004A2A94(V158, V168);
  VC4 := dep_004A4814(VC4, M118);
  V158 := dep_004A4814(V158, M118);
  V168 := dep_004A4814(V168, M118);
  dep_004A3418(VC4);
  dep_004A3418(V158);
  dep_004A3418(V168);
  M04[0] := dep_004A36CC(VC4, F50.F1C);
  M04[1] := dep_004A36CC(V158, F50.F20);
  M04[2] := dep_004A36CC(V168, F50.F24);
  M04[3] := F44.F1C;
  F15C := True;
  dep_004CC298(M04);
end;
end.
