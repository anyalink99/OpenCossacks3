unit PilotBody00515720;interface
type PObj=^TObj; TObj=packed record Pad:array[0..103]of Byte; Value:Single;end;
function sub_00515720(A:PObj):Single;
implementation
function sub_00515720(A:PObj):Single;
begin Result:=A^.Value;end;
end.