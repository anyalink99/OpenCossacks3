unit GB00835F28;
interface
type
TV00835F28 = class;
TW00835F28_1 = class;
TV00835F28 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00835F28_1;
  function dep_00835F0C(P0: Integer): Integer;
  function sub_00835F28(A: Integer): Integer;
end;
TW00835F28_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00834E0C(P0: Integer): Integer;
end;
implementation
function TV00835F28.dep_00835F0C(P0: Integer): Integer;
begin Result := 0; end;
function TW00835F28_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00835F28_1.dep_00834E0C(P0: Integer): Integer;
begin Result := 0; end;
function TV00835F28.sub_00835F28(A: Integer): Integer;
begin
  if A >= 0 then begin
if A < F8.dep_00425DDC then begin
Result := dep_00835F0C(F8.dep_00834E0C(A));
Exit;
end;
end;
  Result := dep_00835F0C(0);
end;
end.
