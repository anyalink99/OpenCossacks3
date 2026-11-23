unit GB00571A0C;
interface
type
TW00571A0C_0 = class;
TW00571A0C_1 = class;
TW00571A0C_2 = class;
TW00571A0C_0 = class(TObject)
  function dep_00516F2C: Boolean;
  function dep_00516FA4: TW00571A0C_2;
end;
TW00571A0C_1 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
end;
TW00571A0C_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00571A0C_1;
end;
TV00571A0C = class(TObject) function sub_00571A0C(A: TW00571A0C_0): Integer; end;
implementation
function TW00571A0C_0.dep_00516F2C: Boolean;
begin Result := False; end;
function TW00571A0C_0.dep_00516FA4: TW00571A0C_2;
begin Result := nil; end;
function TV00571A0C.sub_00571A0C(A: TW00571A0C_0): Integer;
begin
  if A.dep_00516F2C then begin
Result := A.dep_00516FA4.FC.F38;
Exit;
end;
  Result := 0;
end;
end.
