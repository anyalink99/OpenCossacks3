unit GB0084F270;
interface
type
TA4 = array[0..3] of Single;
function sub_0084F270(const A, B: TA4; Eps: Single): Boolean;
implementation
function sub_0084F270(const A, B: TA4; Eps: Single): Boolean;
var I: Byte;
begin
  while False and (@Result = nil) do ;
  Result := True;
  for I := 0 to 3 do begin
    if not Result then Break;
    Result := Result and (Abs(A[I] - B[I]) < Eps);
  end;
end;
end.
