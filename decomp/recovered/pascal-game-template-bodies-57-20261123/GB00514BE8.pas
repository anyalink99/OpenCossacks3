unit GB00514BE8;
interface
type
TV00514BE8 = class;
TW00514BE8_1 = class;
TV00514BE8 = class(TObject)
  Pad0: array[0..64] of Byte;
  F45: Boolean;
  function dep_00514BE0: Boolean;
  procedure dep_00514C80(P0: Integer);
  procedure sub_00514BE8(A: Boolean);
end;
TW00514BE8_1 = class(TObject)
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
  procedure V18(P0: TObject); virtual;
end;
function dep_00514920: TW00514BE8_1;
implementation
function TV00514BE8.dep_00514BE0: Boolean;
begin Result := False; end;
procedure TV00514BE8.dep_00514C80(P0: Integer);
begin end;
procedure TW00514BE8_1.V0;
begin end;
procedure TW00514BE8_1.V1;
begin end;
procedure TW00514BE8_1.V2;
begin end;
procedure TW00514BE8_1.V3;
begin end;
procedure TW00514BE8_1.V4;
begin end;
procedure TW00514BE8_1.V5;
begin end;
procedure TW00514BE8_1.V6;
begin end;
procedure TW00514BE8_1.V7;
begin end;
procedure TW00514BE8_1.V8;
begin end;
procedure TW00514BE8_1.V9;
begin end;
procedure TW00514BE8_1.V10;
begin end;
procedure TW00514BE8_1.V11;
begin end;
procedure TW00514BE8_1.V12;
begin end;
procedure TW00514BE8_1.V13;
begin end;
procedure TW00514BE8_1.V14;
begin end;
procedure TW00514BE8_1.V15;
begin end;
procedure TW00514BE8_1.V16;
begin end;
procedure TW00514BE8_1.V17;
begin end;
procedure TW00514BE8_1.V18(P0: TObject);
begin end;
function dep_00514920: TW00514BE8_1;
begin Result := nil; end;
procedure TV00514BE8.sub_00514BE8(A: Boolean);
begin
  if A = dep_00514BE0 then Exit;
  if A then begin
if Pointer(dep_00514920) <> nil then begin
dep_00514920.V18(Self);
end;
F45 := True;
end else begin
dep_00514C80(0);
end;
end;
end.
