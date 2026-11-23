unit GB007F9FD0;
interface
type
TW007F9FD0_0 = class;
TW007F9FD0_1 = class;
TV007F9FD0 = class;
TW007F9FD0_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW007F9FD0_1 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: Byte;
  FC1: Byte;
  FC2: Byte;
  Pad1: array[0..68] of Byte;
  F108: Byte;
  F109: Byte;
  F10A: Byte;
  Pad2: array[0..28] of Byte;
  F128: Byte;
  F129: Byte;
  Pad3: array[0..73] of Byte;
  F174: Byte;
  F175: Byte;
  F176: Byte;
  F177: Byte;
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
  procedure dep_00876C54(P0: Byte);
  procedure dep_00876C5C(P0: Byte);
  procedure dep_00876C64(P0: Byte);
  procedure dep_00876C6C(P0: Byte);
end;
TV007F9FD0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW007F9FD0_1;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  F1B: Byte;
  Pad1: array[0..3] of Byte;
  F20: Byte;
  F21: Byte;
  F22: Byte;
  F23: Byte;
  F24: Byte;
  F25: Byte;
  procedure sub_007F9FD0(A: TW007F9FD0_0; B: Byte);
end;
implementation
function TW007F9FD0_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW007F9FD0_1.V0;
begin end;
procedure TW007F9FD0_1.V1;
begin end;
procedure TW007F9FD0_1.V2;
begin end;
procedure TW007F9FD0_1.V3;
begin end;
procedure TW007F9FD0_1.V4;
begin end;
procedure TW007F9FD0_1.V5;
begin end;
procedure TW007F9FD0_1.V6;
begin end;
procedure TW007F9FD0_1.V7;
begin end;
procedure TW007F9FD0_1.V8;
begin end;
procedure TW007F9FD0_1.V9;
begin end;
procedure TW007F9FD0_1.V10;
begin end;
procedure TW007F9FD0_1.V11;
begin end;
procedure TW007F9FD0_1.V12;
begin end;
procedure TW007F9FD0_1.V13;
begin end;
procedure TW007F9FD0_1.V14(P0: Byte);
begin end;
procedure TW007F9FD0_1.dep_00876C54(P0: Byte);
begin end;
procedure TW007F9FD0_1.dep_00876C5C(P0: Byte);
begin end;
procedure TW007F9FD0_1.dep_00876C64(P0: Byte);
begin end;
procedure TW007F9FD0_1.dep_00876C6C(P0: Byte);
begin end;
procedure TV007F9FD0.sub_007F9FD0(A: TW007F9FD0_0; B: Byte);
begin
  if A.dep_0040BE30('NoZWrite') then begin
F14.dep_00876C54(B);
end else begin
if A.dep_0040BE30('NoZTest') then begin
F14.dep_00876C5C(B);
end else begin
if A.dep_0040BE30('MirrorU') then begin
F14.dep_00876C64(B);
end else begin
if A.dep_0040BE30('MirrorV') then begin
F14.dep_00876C6C(B);
end else begin
if A.dep_0040BE30('UseLifeColor') then begin
F14.FC0 := B;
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
if A.dep_0040BE30('TimeLoop') then begin
F14.F108 := B;
end else begin
if A.dep_0040BE30('TimeLoopBackward') then begin
F14.F109 := B;
end else begin
if A.dep_0040BE30('TimeBounceBackward') then begin
F14.F10A := B;
end else begin
if A.dep_0040BE30('Visible') then begin
F14.V14(B);
end else begin
if A.dep_0040BE30('LerpScale') then begin
F14.FC1 := B;
end else begin
if A.dep_0040BE30('LerpRotation') then begin
F14.FC2 := B;
end else begin
if A.dep_0040BE30('LerpPosition') then begin
F14.F128 := B;
end else begin
if A.dep_0040BE30('LerpAround') then begin
F14.F129 := B;
end else begin
if A.dep_0040BE30('AlphaReset') then begin
F14.F174 := B;
end else begin
if A.dep_0040BE30('AlphaDisabled') then begin
F14.F175 := B;
end else begin
if A.dep_0040BE30('AlphaInvisible') then begin
F14.F176 := B;
end else begin
if A.dep_0040BE30('Enabled') then begin
F14.F177 := B;
end else begin
if A.dep_0040BE30('Unscale') then begin
F20 := B;
end else begin
if A.dep_0040BE30('Unrotate') then begin
F21 := B;
end else begin
if A.dep_0040BE30('Unposition') then begin
F22 := B;
end else begin
if A.dep_0040BE30('UseTLF') then begin
F23 := B;
end else begin
if A.dep_0040BE30('UseAnim') then begin
F24 := B;
end else begin
if not A.dep_0040BE30('AnimIgnoreBlend') then Exit;
F25 := B;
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
