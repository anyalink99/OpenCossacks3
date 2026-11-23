unit GB00864AC4;
interface
type
TV00864AC4 = class;
TW00864AC4_1 = class;
TV00864AC4 = class(TObject)
  Pad0: array[0..12] of Byte;
  F11: Byte;
  Pad1: array[0..17] of Byte;
  F24: TW00864AC4_1;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure dep_00865130;
  procedure sub_00864AC4(A: Integer);
end;
TW00864AC4_1 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: TV00864AC4;
end;
implementation
procedure TV00864AC4.V0;
begin end;
procedure TV00864AC4.V1;
begin end;
procedure TV00864AC4.V2;
begin end;
procedure TV00864AC4.V3;
begin end;
procedure TV00864AC4.V4;
begin end;
procedure TV00864AC4.V5;
begin end;
procedure TV00864AC4.V6;
begin end;
procedure TV00864AC4.V7;
begin end;
procedure TV00864AC4.dep_00865130;
begin end;
procedure TV00864AC4.sub_00864AC4(A: Integer);
begin
  V7;
  F24 := TW00864AC4_1(A);
  F11 := 1;
  if F24 = nil then Exit;
  F24.F60 := Self;
  dep_00865130;
end;
end.
