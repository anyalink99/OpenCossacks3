unit GB00515C48;
interface
type
TW00515C48_0 = class;
TV00515C48 = class;
TW00515C48_2 = class;
TW00515C48_3 = class;
TW00515C48_0 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Byte;
end;
TV00515C48 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW00515C48_2;
  F24: TW00515C48_3;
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
  procedure V12(P0: TObject); virtual;
  procedure dep_00516734(P0: TObject);
  procedure sub_00515C48(A: TW00515C48_0);
end;
TW00515C48_2 = class(TObject)
  procedure dep_0089E038(P0: TObject);
end;
TW00515C48_3 = class(TObject)
  procedure dep_0089E038(P0: TObject);
end;
implementation
procedure TV00515C48.V0;
begin end;
procedure TV00515C48.V1;
begin end;
procedure TV00515C48.V2;
begin end;
procedure TV00515C48.V3;
begin end;
procedure TV00515C48.V4;
begin end;
procedure TV00515C48.V5;
begin end;
procedure TV00515C48.V6;
begin end;
procedure TV00515C48.V7;
begin end;
procedure TV00515C48.V8;
begin end;
procedure TV00515C48.V9;
begin end;
procedure TV00515C48.V10;
begin end;
procedure TV00515C48.V11;
begin end;
procedure TV00515C48.V12(P0: TObject);
begin end;
procedure TV00515C48.dep_00516734(P0: TObject);
begin end;
procedure TW00515C48_2.dep_0089E038(P0: TObject);
begin end;
procedure TW00515C48_3.dep_0089E038(P0: TObject);
begin end;
procedure TV00515C48.sub_00515C48(A: TW00515C48_0);
begin
  if (A.F30 and 4) <> 0 then begin
V12(A);
F20.dep_0089E038(A);
end else begin
F24.dep_0089E038(A);
end;
  dep_00516734(A);
end;
end.
