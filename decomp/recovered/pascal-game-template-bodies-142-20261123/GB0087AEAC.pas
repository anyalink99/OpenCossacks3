unit GB0087AEAC;
interface
{$G+}
uses GC0087AEAC;
type
TAff = array[0..2] of Single;
TMat = array[0..3] of TVec4;
TP2 = record X, Y: Integer; end;
TGLStates = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  FStates: set of 0..31;
  Pad1: array[0..$114-$90-1] of Byte;
  F114: Boolean;
  Pad2: array[0..$128-$115-1] of Byte;
  F128: Byte;
  Pad3: array[0..2] of Byte;
  F12C: Single;
  F130: Byte;
  F131: Byte;
  F132: Byte;
  F133: Byte;
  Pad4: array[0..$13E-$134-1] of Byte;
  F13E: Byte;
  procedure dep_0088FAF8(B: Boolean);
  procedure dep_0088F148(S: Byte);
  procedure dep_0088FC28(B: Byte);
  procedure dep_0088F0F0(S: Byte);
  procedure dep_0088F8A8(U: Integer; T: Cardinal; H: Cardinal);
  procedure dep_0088EF90(S: Byte);
  procedure dep_0088EFE8(S: Byte);
  procedure dep_0088F0E0(S: Byte; B: Boolean);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FB34(F: Byte; R: Single);
end;
TRCI = record
  Pad0: array[0..$64-1] of Byte;
  GLStates: TGLStates;
end;
THnd = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function GetHandle: Cardinal; virtual;
end;
TO18 = class(TObject)
  function dep_004EF158: THnd;
end;
TTex = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TO18;
end;
TO50 = class(TObject)
  function dep_004F20B4(I: Integer): TTex;
end;
TF10 = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TP2;
  F48: TP2;
  F50: TO50;
end;
TL0087AEAC = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TF10;
  F14: Integer;
  F18: Boolean;
  Pad1: array[0..$24-$19-1] of Byte;
  F24: Integer;
  F28: Integer;
  Pad2: array[0..$5C-$2C-1] of Byte;
  F5C, F60, F64: Single;
  F68: TVec4;
  F78: TVec4;
  Pad3: array[0..$C0-$88-1] of Byte;
  FC0: Boolean;
  Pad4: array[0..$E4-$C1-1] of Byte;
  FE4, FE5, FE6: Boolean;
  FE7: Byte;
  FE8: Integer;
  FEC: TTex;
  Pad5: array[0..$108-$F0-1] of Byte;
  F108: TP2;
  F110: TP2;
  function dep_004CC5D8: Boolean;
  procedure dep_0087A4D4;
  procedure dep_0087A790;
  procedure dep_0087A7B0;
  procedure dep_0087A938;
  procedure dep_0087ADB4(B: Boolean; var rci: TRCI);
  procedure dep_0087AA58(var rci: TRCI);
  procedure sub_0087AEAC(X: Integer; var rci: TRCI);
end;
function dep_004A2A94(const A, B: TVec4): TVec4;
procedure dep_004A36F8(const V: TVec4; F: Single; var R: TVec4);
procedure dep_004A229C(var V: TVec4; const W: TVec4);
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFD7C(M: Pointer); stdcall;
implementation
function dep_004A2A94(const A, B: TVec4): TVec4; begin Result[0] := 0; end;
procedure dep_004A36F8(const V: TVec4; F: Single; var R: TVec4); begin end;
procedure dep_004A229C(var V: TVec4; const W: TVec4); begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFD7C(M: Pointer); stdcall; begin end;
procedure TGLStates.dep_0088FAF8(B: Boolean); begin end;
procedure TGLStates.dep_0088F148(S: Byte); begin end;
procedure TGLStates.dep_0088FC28(B: Byte); begin end;
procedure TGLStates.dep_0088F0F0(S: Byte); begin end;
procedure TGLStates.dep_0088F8A8(U: Integer; T: Cardinal; H: Cardinal); begin end;
procedure TGLStates.dep_0088EF90(S: Byte); begin end;
procedure TGLStates.dep_0088EFE8(S: Byte); begin end;
procedure TGLStates.dep_0088F0E0(S: Byte; B: Boolean); begin end;
procedure TGLStates.dep_0088FB78(A, B: Byte); begin end;
procedure TGLStates.dep_0088FB34(F: Byte; R: Single); begin end;
procedure THnd.V0; begin end;
procedure THnd.V1; begin end;
procedure THnd.V2; begin end;
procedure THnd.V3; begin end;
procedure THnd.V4; begin end;
function THnd.GetHandle: Cardinal; begin Result := 0; end;
function TO18.dep_004EF158: THnd; begin Result := nil; end;
function TO50.dep_004F20B4(I: Integer): TTex; begin Result := nil; end;
function TL0087AEAC.dep_004CC5D8: Boolean; begin Result := False; end;
procedure TL0087AEAC.dep_0087A4D4; begin end;
procedure TL0087AEAC.dep_0087A790; begin end;
procedure TL0087AEAC.dep_0087A7B0; begin end;
procedure TL0087AEAC.dep_0087A938; begin end;
procedure TL0087AEAC.dep_0087ADB4(B: Boolean; var rci: TRCI); begin end;
procedure TL0087AEAC.dep_0087AA58(var rci: TRCI); begin end;
procedure TL0087AEAC.sub_0087AEAC(X: Integer; var rci: TRCI);
var
  AR: Single;
  C4, C5, S06: Byte;
  S07, S08, S09, S0A, S0B, S0C: Boolean;
  M: TMat;
  AF: Byte;
  I: Integer;
  T: TTex;
begin
  if (F10 <> nil) and F18 and dep_004CC5D8 then
  begin
    F108 := F10.F48;
    F110 := F10.F40;
    for I := 0 to F24 - 1 do
      dep_0087A4D4;
    for I := 0 to F28 - 1 do
      dep_0087A790;
    if FC0 then
      dep_0087A7B0
    else
      dep_0087A938;
    with rci.GLStates do
    begin
      S0C := F114;
      S0B := 5 in FStates;
      S09 := 2 in rci.GLStates.FStates;
      S0A := 0 in rci.GLStates.FStates;
      C4 := F131;
      C5 := F133;
      AR := F12C;
      AF := F128;
      AF := AF;
      S06 := F13E;
      S07 := 4 in rci.GLStates.FStates;
      S08 := 8 in rci.GLStates.FStates;
    end;
    dep_004AFDCC;
    if not FE4 then
      rci.GLStates.dep_0088FAF8(False);
    if not FE5 then
      rci.GLStates.dep_0088F148(5);
    dep_0087ADB4(FE6, rci);
    rci.GLStates.dep_0088FC28(1);
    rci.GLStates.dep_0088F0F0(4);
    rci.GLStates.dep_0088F148(8);
    if (FEC = nil) and (FE8 <> 0) and (F10.F50 <> nil) then
      FEC := F10.F50.dep_004F20B4(FE8);
    T := FEC;
    if T <> nil then
    begin
      rci.GLStates.dep_0088F8A8(0, $DE1, T.F18.dep_004EF158.GetHandle);
      rci.GLStates.dep_0088EF90($14);
    end
    else
    begin
      rci.GLStates.dep_0088F8A8(0, $DE1, 0);
      rci.GLStates.dep_0088EFE8($14);
    end;
    dep_004A36F8(dep_004A2A94(F78, F68), F5C, M[0]);
    dep_004A36F8(F78, F60, M[1]);
    dep_004A36F8(F68, F64, M[2]);
    dep_004A229C(M[3], dep_008F4AD4);
    dep_004AFD7C(@M);
    dep_0087AA58(rci);
    if not FE5 then
      rci.GLStates.dep_0088F0E0(5, S0B);
    if not FE4 then
      rci.GLStates.dep_0088FAF8(S0C);
    dep_004AFDBC;
    rci.GLStates.dep_0088F0E0(8, S08);
    rci.GLStates.dep_0088F0E0(4, S07);
    rci.GLStates.dep_0088FC28(S06);
    rci.GLStates.dep_0088F0E0(2, S09);
    rci.GLStates.dep_0088F0E0(0, S0A);
    rci.GLStates.dep_0088FB78(C4, C5);
    rci.GLStates.dep_0088FB34(AF, AR);
  end;
end;
end.
