unit GB004F8C00;
interface
type
TV004F8C00 = class;
TW004F8C00_1 = class;
TW004F8C00_2 = class;
TW004F8C00_3 = class;
TW004F8C00_4 = class;
TV004F8C00 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW004F8C00_3;
  F10: TW004F8C00_4;
  Pad1: array[0..7] of Byte;
  F1C: TW004F8C00_1;
  procedure dep_0089D868(P0: TObject);
  procedure sub_004F8C00(A: TW004F8C00_2);
end;
TW004F8C00_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TW004F8C00_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW004F8C00_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: TObject); virtual;
end;
TW004F8C00_4 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: TObject); virtual;
end;
implementation
procedure TV004F8C00.dep_0089D868(P0: TObject);
begin end;
procedure TW004F8C00_2.V0;
begin end;
procedure TW004F8C00_2.V1;
begin end;
procedure TW004F8C00_2.V2(P0: Integer);
begin end;
procedure TW004F8C00_3.V0;
begin end;
procedure TW004F8C00_3.V1;
begin end;
procedure TW004F8C00_3.V2;
begin end;
procedure TW004F8C00_3.V3;
begin end;
procedure TW004F8C00_3.V4;
begin end;
procedure TW004F8C00_3.V5;
begin end;
procedure TW004F8C00_3.V6;
begin end;
procedure TW004F8C00_3.V7;
begin end;
procedure TW004F8C00_3.V8(P0: TObject);
begin end;
procedure TW004F8C00_4.V0;
begin end;
procedure TW004F8C00_4.V1;
begin end;
procedure TW004F8C00_4.V2;
begin end;
procedure TW004F8C00_4.V3;
begin end;
procedure TW004F8C00_4.V4;
begin end;
procedure TW004F8C00_4.V5;
begin end;
procedure TW004F8C00_4.V6;
begin end;
procedure TW004F8C00_4.V7;
begin end;
procedure TW004F8C00_4.V8(P0: TObject);
begin end;
procedure TV004F8C00.sub_004F8C00(A: TW004F8C00_2);
begin
  dep_0089D868(A);
  if F1C.FC > 0 then begin
A.V2(1);
end else begin
A.V2(0);
end;
  FC.V8(A);
  F10.V8(A);
  if F1C.FC <= 0 then Exit;
  F10.V8(A);
end;
end.
