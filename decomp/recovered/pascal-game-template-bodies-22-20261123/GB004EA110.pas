unit GB004EA110;
interface
type
TV004EA110 = class;
TW004EA110_1 = class;
TV004EA110 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW004EA110_1;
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
  procedure sub_004EA110;
end;
TW004EA110_1 = class(TObject)
  Pad0: array[0..29] of Byte;
  F22: Byte;
end;
implementation
procedure TV004EA110.V0;
begin end;
procedure TV004EA110.V1;
begin end;
procedure TV004EA110.V2;
begin end;
procedure TV004EA110.V3;
begin end;
procedure TV004EA110.V4;
begin end;
procedure TV004EA110.V5;
begin end;
procedure TV004EA110.V6;
begin end;
procedure TV004EA110.V7;
begin end;
procedure TV004EA110.V8;
begin end;
procedure TV004EA110.V9;
begin end;
procedure TV004EA110.V10;
begin end;
procedure TV004EA110.V11;
begin end;
procedure TV004EA110.V12;
begin end;
procedure TV004EA110.V13;
begin end;
procedure TV004EA110.V14;
begin end;
procedure TV004EA110.V15;
begin end;
procedure TV004EA110.sub_004EA110;
begin
  V15;
  F18.F22 := (F18.F22 or 1);
end;
end.
