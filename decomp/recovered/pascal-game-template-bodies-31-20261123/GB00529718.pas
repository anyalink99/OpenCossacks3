unit GB00529718;
interface
type
TW00529718_0 = class;
TW00529718_1 = class;
TW00529718_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00529718_1;
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: Integer; virtual;
  function dep_0051F270: Boolean;
  function dep_0051F28C: Boolean;
end;
TW00529718_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: Integer; virtual;
end;
TV00529718 = class(TObject) function sub_00529718(A: TW00529718_0): Integer; end;
function dep_00517E6C(P0: Integer): Integer;
implementation
procedure TW00529718_0.V0;
begin end;
procedure TW00529718_0.V1;
begin end;
function TW00529718_0.V2: Integer;
begin Result := 0; end;
function TW00529718_0.dep_0051F270: Boolean;
begin Result := False; end;
function TW00529718_0.dep_0051F28C: Boolean;
begin Result := False; end;
procedure TW00529718_1.V0;
begin end;
procedure TW00529718_1.V1;
begin end;
function TW00529718_1.V2: Integer;
begin Result := 0; end;
function dep_00517E6C(P0: Integer): Integer;
begin Result := 0; end;
function TV00529718.sub_00529718(A: TW00529718_0): Integer;
begin
  if A.dep_0051F270 then begin
Result := dep_00517E6C(A.F18.V2);
Exit;
end;
  if A.dep_0051F28C then begin
Result := dep_00517E6C(A.V2);
end else begin
Result := 0;
end;
end;
end.
