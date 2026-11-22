unit PilotBody006AFABC;interface
type PObj=^TObj;TObj=packed record Pad:array[0..75]of Byte; Manager:Pointer;end;
function dep_00705944:PObj;function dep_00710270(A:Pointer):Pointer;procedure dep_007AA988(A,B:Pointer);
procedure sub_006AFABC(A:Pointer);stdcall;
implementation
function dep_00705944:PObj;begin Result:=nil;end; function dep_00710270(A:Pointer):Pointer;begin Result:=nil;end; procedure dep_007AA988(A,B:Pointer);begin end;
procedure sub_006AFABC(A:Pointer);stdcall;
begin try dep_007AA988(dep_00710270(dep_00705944^.Manager),A);finally end;end;
end.