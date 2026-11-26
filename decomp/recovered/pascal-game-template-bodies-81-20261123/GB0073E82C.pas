unit GB0073E82C;
//SYM TX.sub_0073E82C
interface
type
TS = set of 0..7;
TPt = packed record X, Y: Integer; end;
TX = class(TObject)
  procedure dep_0073EB28(S: Single);
  procedure dep_0073EB50(S: Single);
  procedure sub_0073E82C(P: Integer; Shift: TS; WheelDelta: Integer; MousePos: TPt; var Handled: Boolean);
end;
function dep_004A6410(A, B: Single): Single;
implementation
procedure TX.dep_0073EB28(S: Single); begin end;
procedure TX.dep_0073EB50(S: Single); begin end;
function dep_004A6410(A, B: Single): Single; begin Result := 0; end;
procedure TX.sub_0073E82C(P: Integer; Shift: TS; WheelDelta: Integer; MousePos: TPt; var Handled: Boolean);
var SA: Byte absolute Shift;
begin
  if (0 in Shift) or (2 in Shift) then
    dep_0073EB28(-WheelDelta / 120 * 0.1)
  else
    dep_0073EB50(dep_004A6410(1.1, -WheelDelta / 120));
end;
end.
