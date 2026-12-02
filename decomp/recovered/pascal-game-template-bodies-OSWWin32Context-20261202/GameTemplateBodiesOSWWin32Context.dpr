library GameTemplateBodiesOSWWin32Context;
uses
  OSWWin32Context;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @OSWWin32Context.TOSWWin32Context.ClearIAttribs;
  Keep[1] := @OSWWin32Context.TOSWWin32Context.ClearFAttribs;
  Keep[2] := @OSWWin32Context.TOSWWin32Context.ClearPAttribs;
end.
