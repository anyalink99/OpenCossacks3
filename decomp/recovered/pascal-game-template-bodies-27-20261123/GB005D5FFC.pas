unit GB005D5FFC;
interface
type
TV005D5FFC = class;
TW005D5FFC_1 = class;
TV005D5FFC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..3] of Byte;
  F10: Integer;
  function dep_005D618C(P0: Integer): Integer;
  procedure sub_005D5FFC(A: Integer);
end;
TW005D5FFC_1 = class(TObject)

end;
procedure dep_005D56E8(P0: TObject; P1: Integer);
implementation
function TV005D5FFC.dep_005D618C(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_005D56E8(P0: TObject; P1: Integer);
begin end;
procedure TV005D5FFC.sub_005D5FFC(A: Integer);
var T0: TW005D5FFC_1; T1: Integer;
begin
  F10 := A;
  T0 := TW005D5FFC_1(dep_005D618C(F8));
  if T0 = nil then Exit;
  T1 := F10;
  if T1 = 0 then Exit;
  dep_005D56E8(T0, T1);
end;
end.
