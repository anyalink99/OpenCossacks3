unit GB00863A64;
interface
type
TV00863A64 = class;
TW00863A64_1 = class;
TV00863A64 = class(TObject)
  function dep_00863B54: Integer;
  function dep_00863AA0(P0: Integer): TW00863A64_1;
  procedure sub_00863A64;
end;
TW00863A64_1 = class(TObject)
  Pad0: array[0..12] of Byte;
  F11: Boolean;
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
function TV00863A64.dep_00863B54: Integer;
begin Result := 0; end;
function TV00863A64.dep_00863AA0(P0: Integer): TW00863A64_1;
begin Result := nil; end;
procedure TW00863A64_1.V0;
begin end;
procedure TW00863A64_1.V1;
begin end;
procedure TW00863A64_1.V2;
begin end;
procedure TW00863A64_1.V3;
begin end;
procedure TW00863A64_1.V4;
begin end;
procedure TW00863A64_1.V5;
begin end;
procedure TW00863A64_1.V6;
begin end;
procedure TW00863A64_1.V7;
begin end;
procedure TW00863A64_1.V8;
begin end;
procedure TV00863A64.sub_00863A64;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00863B54;
  for I1 := (L0 - 1) downto 0 do begin
if not dep_00863AA0(I1).F11 then begin
dep_00863AA0(I1).V8;
end;
end;
end;
end.
