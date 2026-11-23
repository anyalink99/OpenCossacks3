unit GB004C99F4;
interface
type
TV004C99F4 = class;
TV004C99F4 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Integer;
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
  procedure V13(P0: TObject); virtual;
  procedure sub_004C99F4;
end;
implementation
procedure TV004C99F4.V0;
begin end;
procedure TV004C99F4.V1;
begin end;
procedure TV004C99F4.V2;
begin end;
procedure TV004C99F4.V3;
begin end;
procedure TV004C99F4.V4;
begin end;
procedure TV004C99F4.V5;
begin end;
procedure TV004C99F4.V6;
begin end;
procedure TV004C99F4.V7;
begin end;
procedure TV004C99F4.V8;
begin end;
procedure TV004C99F4.V9;
begin end;
procedure TV004C99F4.V10;
begin end;
procedure TV004C99F4.V11;
begin end;
procedure TV004C99F4.V12;
begin end;
procedure TV004C99F4.V13(P0: TObject);
begin end;
procedure TV004C99F4.sub_004C99F4;
begin
  if F68 <= 0 then Exit;
  F68 := (F68 - 1);
  if F68 <> 0 then Exit;
  V13(Self);
end;
end.
