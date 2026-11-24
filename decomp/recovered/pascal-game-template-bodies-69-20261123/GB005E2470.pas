unit GB005E2470;
interface
type
TW005E2470_0 = class;
TV005E2470 = class;
TW005E2470_0 = class(TObject)

end;
TV005E2470 = class(TObject)
  function dep_005E23E0: Integer;
  procedure sub_005E2470(A: Integer; B: Byte);
end;
procedure dep_005E2AE0(P0: TObject; P1: Integer; P2: TObject; P3: Byte);
implementation
function TV005E2470.dep_005E23E0: Integer;
begin Result := 0; end;
procedure dep_005E2AE0(P0: TObject; P1: Integer; P2: TObject; P3: Byte);
begin end;
procedure TV005E2470.sub_005E2470(A: Integer; B: Byte);
var T0: TW005E2470_0;
begin
  T0 := TW005E2470_0(dep_005E23E0);
  if T0 = nil then Exit;
  dep_005E2AE0(T0, A, Self, B);
end;
end.
