unit GB005193E0;
interface
type
TV005193E0 = class;
TW005193E0_1 = class;
TV005193E0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  procedure dep_005201AC;
  function dep_0051944C: Integer;
  function dep_00519424(P0: Integer): TW005193E0_1;
  procedure sub_005193E0;
end;
TW005193E0_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
end;
implementation
procedure TV005193E0.dep_005201AC;
begin end;
function TV005193E0.dep_0051944C: Integer;
begin Result := 0; end;
function TV005193E0.dep_00519424(P0: Integer): TW005193E0_1;
begin Result := nil; end;
procedure TW005193E0_1.V0;
begin end;
procedure TW005193E0_1.V1;
begin end;
procedure TW005193E0_1.V2;
begin end;
procedure TW005193E0_1.V3;
begin end;
procedure TW005193E0_1.V4;
begin end;
procedure TW005193E0_1.V5;
begin end;
procedure TW005193E0_1.V6;
begin end;
procedure TW005193E0_1.V7;
begin end;
procedure TW005193E0_1.V8;
begin end;
procedure TV005193E0.sub_005193E0;
var L0: Integer; I1: Integer;
begin
  if (F10 and 4) <> 0 then Exit;
  dep_005201AC;
  L0 := dep_0051944C;
  for I1 := (L0 - 1) downto 0 do begin
dep_00519424(I1).V8;
end;
end;
end.
