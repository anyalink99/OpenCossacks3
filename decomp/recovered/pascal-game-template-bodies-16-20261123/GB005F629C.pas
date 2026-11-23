unit GB005F629C;
interface
type
TV005F629C = class;
TW005F629C_1 = class;
TV005F629C = class(TObject)
  Pad0: array[0..611] of Byte;
  F268: TW005F629C_1;
  function dep_005F6390: Boolean;
  procedure sub_005F629C;
end;
TW005F629C_1 = class(TObject)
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
end;
var dep_009043D4: Integer;
implementation
function TV005F629C.dep_005F6390: Boolean;
begin Result := False; end;
procedure TW005F629C_1.V0;
begin end;
procedure TW005F629C_1.V1;
begin end;
procedure TW005F629C_1.V2;
begin end;
procedure TW005F629C_1.V3;
begin end;
procedure TW005F629C_1.V4;
begin end;
procedure TW005F629C_1.V5;
begin end;
procedure TW005F629C_1.V6;
begin end;
procedure TW005F629C_1.V7;
begin end;
procedure TW005F629C_1.V8;
begin end;
procedure TW005F629C_1.V9;
begin end;
procedure TW005F629C_1.V10;
begin end;
procedure TW005F629C_1.V11;
begin end;
procedure TW005F629C_1.V12;
begin end;
procedure TW005F629C_1.V13;
begin end;
procedure TW005F629C_1.V14(P0: Integer);
begin end;
procedure TV005F629C.sub_005F629C;
begin
  if not dep_005F6390 then Exit;
  F268.V14(0);
  dep_009043D4 := 0;
end;
end.
