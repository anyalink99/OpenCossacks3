unit GB00770BB8;
interface
type
TV00770BB8 = class;
TW00770BB8_1 = class;
TW00770BB8_2 = class;
TW00770BB8_3 = class;
TV00770BB8 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW00770BB8_2;
  Pad1: array[0..803] of Byte;
  F384: TW00770BB8_1;
  function dep_0076C044(P0: TObject): Boolean;
  procedure sub_00770BB8(A: TW00770BB8_3);
end;
TW00770BB8_1 = class(TObject)
  procedure dep_0089E558(P0: TObject);
end;
TW00770BB8_2 = class(TObject)
  procedure dep_004CFEDC;
  procedure dep_004CFEE0;
end;
TW00770BB8_3 = class(TObject)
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
  procedure V14(P0: Integer); virtual;
  procedure dep_004CB720(P0: Integer);
end;
implementation
function TV00770BB8.dep_0076C044(P0: TObject): Boolean;
begin Result := False; end;
procedure TW00770BB8_1.dep_0089E558(P0: TObject);
begin end;
procedure TW00770BB8_2.dep_004CFEDC;
begin end;
procedure TW00770BB8_2.dep_004CFEE0;
begin end;
procedure TW00770BB8_3.V0;
begin end;
procedure TW00770BB8_3.V1;
begin end;
procedure TW00770BB8_3.V2;
begin end;
procedure TW00770BB8_3.V3;
begin end;
procedure TW00770BB8_3.V4;
begin end;
procedure TW00770BB8_3.V5;
begin end;
procedure TW00770BB8_3.V6;
begin end;
procedure TW00770BB8_3.V7;
begin end;
procedure TW00770BB8_3.V8;
begin end;
procedure TW00770BB8_3.V9;
begin end;
procedure TW00770BB8_3.V10;
begin end;
procedure TW00770BB8_3.V11;
begin end;
procedure TW00770BB8_3.V12;
begin end;
procedure TW00770BB8_3.V13;
begin end;
procedure TW00770BB8_3.V14(P0: Integer);
begin end;
procedure TW00770BB8_3.dep_004CB720(P0: Integer);
begin end;
procedure TV00770BB8.sub_00770BB8(A: TW00770BB8_3);
begin
  if Pointer(A) = nil then Exit;
  if dep_0076C044(A) then Exit;
  F384.dep_0089E558(A);
  F5C.dep_004CFEDC;
  A.V14(0);
  A.dep_004CB720(0);
  F5C.dep_004CFEE0;
end;
end.
