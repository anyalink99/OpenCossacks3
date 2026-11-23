unit GB0080045C;
interface
type
TW0080045C_0 = class;
TW0080045C_1 = class;
TV0080045C = class;
TW0080045C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW0080045C_1 = class(TObject)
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
end;
TV0080045C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0080045C_1;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  procedure sub_0080045C(A: TW0080045C_0; B: Byte);
end;
implementation
function TW0080045C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW0080045C_1.V0;
begin end;
procedure TW0080045C_1.V1;
begin end;
procedure TW0080045C_1.V2;
begin end;
procedure TW0080045C_1.V3;
begin end;
procedure TW0080045C_1.V4;
begin end;
procedure TW0080045C_1.V5;
begin end;
procedure TW0080045C_1.V6;
begin end;
procedure TW0080045C_1.V7;
begin end;
procedure TW0080045C_1.V8;
begin end;
procedure TW0080045C_1.V9;
begin end;
procedure TW0080045C_1.V10;
begin end;
procedure TW0080045C_1.V11;
begin end;
procedure TW0080045C_1.V12;
begin end;
procedure TW0080045C_1.V13;
begin end;
procedure TW0080045C_1.V14(P0: Byte);
begin end;
procedure TV0080045C.sub_0080045C(A: TW0080045C_0; B: Byte);
begin
  if A.dep_0040BE30('Visible') then begin
F14.V14(B);
end else begin
if A.dep_0040BE30('Unscale') then begin
F18 := B;
end else begin
if A.dep_0040BE30('Unrotate') then begin
F19 := B;
end else begin
if not A.dep_0040BE30('Unposition') then Exit;
F1A := B;
end;
end;
end;
end;
end.
