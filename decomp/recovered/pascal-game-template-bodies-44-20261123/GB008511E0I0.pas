unit GB008511E0I0;
interface
type
TV008511E0 = class;
TW008511E0_1 = class;
TV008511E0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function dep_00424D50(P0: Integer): TW008511E0_1;
  procedure dep_00424BF0(P0: Integer);
  procedure sub_008511E0;
end;
TW008511E0_1 = class(TObject)

end;
implementation
procedure TV008511E0.V0;
begin end;
procedure TV008511E0.V1;
begin end;
procedure TV008511E0.V2;
begin end;
function TV008511E0.dep_00424D50(P0: Integer): TW008511E0_1;
begin Result := nil; end;
procedure TV008511E0.dep_00424BF0(P0: Integer);
begin end;
procedure TV008511E0.sub_008511E0;
var I1: Integer; L2: TW008511E0_1;
begin
  for I1 := ((F8) - 1) downto 0 do begin
L2 := dep_00424D50(I1);
dep_00424BF0(I1);
L2.Free;
end;
  V2;
end;
end.
