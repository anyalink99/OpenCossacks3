unit GB007F1EF0;
interface
type
TW007F1EF0_0 = class;
TW007F1EF0_1 = class;
TV007F1EF0 = class;
TW007F1EF0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW007F1EF0_1 = class(TObject)
  Pad0: array[0..219] of Byte;
  FE0: Byte;
  FE1: Byte;
  FE2: Byte;
  Pad1: array[0..44] of Byte;
  F110: Byte;
  F111: Byte;
  F112: Byte;
  Pad2: array[0..12] of Byte;
  F120: Byte;
  F121: Byte;
  Pad3: array[0..45] of Byte;
  F150: Byte;
  F151: Byte;
  Pad4: array[0..29] of Byte;
  F170: Byte;
  F171: Byte;
  F172: Byte;
  F173: Byte;
  Pad5: array[0..3] of Byte;
  F178: Byte;
  Pad6: array[0..1] of Byte;
  F17B: Byte;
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
  procedure V14(P0: Byte); virtual;
  procedure dep_007EF950(P0: Byte);
  procedure dep_007EF960(P0: Byte);
end;
TV007F1EF0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW007F1EF0_1;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  F1B: Byte;
  F1C: Byte;
  F1D: Byte;
  F1E: Byte;
  F1F: Byte;
  Pad1: array[0..15] of Byte;
  F30: Byte;
  F31: Byte;
  F32: Byte;
  F33: Byte;
  F34: Byte;
  F35: Byte;
  procedure sub_007F1EF0(A: TW007F1EF0_0; B: Byte);
end;
implementation
function TW007F1EF0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW007F1EF0_1.V0;
begin end;
procedure TW007F1EF0_1.V1;
begin end;
procedure TW007F1EF0_1.V2;
begin end;
procedure TW007F1EF0_1.V3;
begin end;
procedure TW007F1EF0_1.V4;
begin end;
procedure TW007F1EF0_1.V5;
begin end;
procedure TW007F1EF0_1.V6;
begin end;
procedure TW007F1EF0_1.V7;
begin end;
procedure TW007F1EF0_1.V8;
begin end;
procedure TW007F1EF0_1.V9;
begin end;
procedure TW007F1EF0_1.V10;
begin end;
procedure TW007F1EF0_1.V11;
begin end;
procedure TW007F1EF0_1.V12;
begin end;
procedure TW007F1EF0_1.V13;
begin end;
procedure TW007F1EF0_1.V14(P0: Byte);
begin end;
procedure TW007F1EF0_1.dep_007EF950(P0: Byte);
begin end;
procedure TW007F1EF0_1.dep_007EF960(P0: Byte);
begin end;
procedure TV007F1EF0.sub_007F1EF0(A: TW007F1EF0_0; B: Byte);
begin
  if A.dep_0040BE30('NoZWrite') then begin
F14.FE0 := B;
end else begin
if A.dep_0040BE30('NoZTest') then begin
F14.FE1 := B;
end else begin
if A.dep_0040BE30('MirrorU') then begin
F14.dep_007EF950(B);
end else begin
if A.dep_0040BE30('MirrorV') then begin
F14.dep_007EF960(B);
end else begin
if A.dep_0040BE30('UseLifeColor') then begin
F14.FE2 := B;
end else begin
if A.dep_0040BE30('OnEndTimeFree') then begin
F18 := B;
end else begin
if A.dep_0040BE30('OnEndTimeHide') then begin
F19 := B;
end else begin
if A.dep_0040BE30('OnEndTimeDisable') then begin
F1A := B;
end else begin
if A.dep_0040BE30('OnEndTimeFreeOwner') then begin
F1B := B;
end else begin
if A.dep_0040BE30('OnEndFrameFree') then begin
F1C := B;
end else begin
if A.dep_0040BE30('OnEndFrameHide') then begin
F1D := B;
end else begin
if A.dep_0040BE30('OnEndFrameDisable') then begin
F1E := B;
end else begin
if A.dep_0040BE30('OnEndFrameFreeOwner') then begin
F1F := B;
end else begin
if A.dep_0040BE30('TimeLoop') then begin
F14.F110 := B;
end else begin
if A.dep_0040BE30('TimeLoopBackward') then begin
F14.F111 := B;
end else begin
if A.dep_0040BE30('TimeBounceBackward') then begin
F14.F112 := B;
end else begin
if A.dep_0040BE30('Visible') then begin
F14.V14(B);
end else begin
if A.dep_0040BE30('LerpScale') then begin
F14.F120 := B;
end else begin
if A.dep_0040BE30('LerpRotation') then begin
F14.F121 := B;
end else begin
if A.dep_0040BE30('LerpPosition') then begin
F14.F150 := B;
end else begin
if A.dep_0040BE30('LerpAround') then begin
F14.F151 := B;
end else begin
if A.dep_0040BE30('AlphaReset') then begin
F14.F170 := B;
end else begin
if A.dep_0040BE30('AlphaDisabled') then begin
F14.F171 := B;
end else begin
if A.dep_0040BE30('AlphaInvisible') then begin
F14.F172 := B;
end else begin
if A.dep_0040BE30('Enabled') then begin
F14.F173 := B;
end else begin
if A.dep_0040BE30('Unscale') then begin
F30 := B;
end else begin
if A.dep_0040BE30('Unrotate') then begin
F31 := B;
end else begin
if A.dep_0040BE30('Unposition') then begin
F32 := B;
end else begin
if A.dep_0040BE30('UseTLF') then begin
F33 := B;
end else begin
if A.dep_0040BE30('UseAnim') then begin
F34 := B;
end else begin
if A.dep_0040BE30('AnimIgnoreBlend') then begin
F35 := B;
end else begin
if A.dep_0040BE30('AxisAligned') then begin
F14.F178 := B;
end else begin
if not A.dep_0040BE30('AxisAlignedToCamera') then Exit;
F14.F17B := B;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end.
