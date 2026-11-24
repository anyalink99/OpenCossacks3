unit GB004FBEDC;
interface
type
TV004FBEDC = class;
TW004FBEDC_1 = class;
TW004FBEDC_2 = class;
TW004FBEDC_3 = class;
TW004FBEDC_4 = class;
TW004FBEDC_5 = class;
TW004FBEDC_6 = class;
TW004FBEDC_7 = class;
TW004FBEDC_8 = class;
TW004FBEDC_9 = class;
TW004FBEDC_10 = class;
TW004FBEDC_11 = class;
TW004FBEDC_12 = class;
TW004FBEDC_13 = class;
TP004FBEDC = class(TObject) destructor Destroy; override; end;
TV004FBEDC = class(TP004FBEDC)
  Pad0: array[0..91] of Byte;
  F60: TW004FBEDC_1;
  Pad1: array[0..27] of Byte;
  F80: TW004FBEDC_2;
  F84: TW004FBEDC_3;
  F88: TW004FBEDC_4;
  F8C: TW004FBEDC_5;
  F90: TW004FBEDC_6;
  F94: TW004FBEDC_7;
  F98: TW004FBEDC_8;
  F9C: TW004FBEDC_9;
  FA0: TW004FBEDC_10;
  Pad2: array[0..27] of Byte;
  FC0: TW004FBEDC_11;
  FC4: TW004FBEDC_12;
  FC8: TW004FBEDC_13;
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
  destructor Destroy; override;
end;
TW004FBEDC_1 = class(TObject)

end;
TW004FBEDC_2 = class(TObject)

end;
TW004FBEDC_3 = class(TObject)

end;
TW004FBEDC_4 = class(TObject)

end;
TW004FBEDC_5 = class(TObject)

end;
TW004FBEDC_6 = class(TObject)

end;
TW004FBEDC_7 = class(TObject)

end;
TW004FBEDC_8 = class(TObject)

end;
TW004FBEDC_9 = class(TObject)

end;
TW004FBEDC_10 = class(TObject)

end;
TW004FBEDC_11 = class(TObject)

end;
TW004FBEDC_12 = class(TObject)

end;
TW004FBEDC_13 = class(TObject)

end;
implementation
procedure TV004FBEDC.V0;
begin end;
procedure TV004FBEDC.V1;
begin end;
procedure TV004FBEDC.V2;
begin end;
procedure TV004FBEDC.V3;
begin end;
procedure TV004FBEDC.V4;
begin end;
procedure TV004FBEDC.V5;
begin end;
procedure TV004FBEDC.V6;
begin end;
procedure TV004FBEDC.V7;
begin end;
procedure TV004FBEDC.V8;
begin end;
procedure TV004FBEDC.V9;
begin end;
procedure TV004FBEDC.V10;
begin end;
procedure TV004FBEDC.V11;
begin end;
procedure TV004FBEDC.V12;
begin end;
procedure TV004FBEDC.V13;
begin end;
procedure TV004FBEDC.V14;
begin end;
procedure TV004FBEDC.V15;
begin end;
procedure TV004FBEDC.V16;
begin end;
procedure TV004FBEDC.V17;
begin end;
procedure TV004FBEDC.V18;
begin end;
destructor TP004FBEDC.Destroy;
begin end;
destructor TV004FBEDC.Destroy;
begin
  V18;
  F60.Free;
  F80.Free;
  F84.Free;
  F88.Free;
  F8C.Free;
  F90.Free;
  F94.Free;
  F98.Free;
  F9C.Free;
  FA0.Free;
  FC0.Free;
  FC4.Free;
  FC8.Free;
  inherited Destroy;
end;
end.
