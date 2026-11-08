unit ScriptObjectState65;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptObjectNative65;
procedure SetGameObjectMyStatesTagForceUpdate;stdcall;
procedure SetGameObjectStatesTagForceUpdateByHandle(gohandle:Integer);stdcall;
procedure SetGameObjectStatesTagUpdateSTOByHandle(gohnd:Integer;val:Boolean);stdcall;
procedure SetGameObjectStatesTagUpdateSTPByHandle(gohnd:Integer;val:Boolean);stdcall;
procedure SetGameObjectStatesTagUpdateSTAByHandle(gohnd:Integer;val:Boolean);stdcall;
procedure SetGameObjectStatesTagUpdateTSByHandle(gohnd:Integer;val:Boolean);stdcall;
procedure SetGameObjectStatesTagUpdateRECByHandle(gohnd:Integer;val:Boolean);stdcall;
procedure GetGameObjectDirectionByHandle(Handle:Integer;var X,Y,Z:Single);stdcall;
implementation
procedure SetGameObjectMyStatesTagForceUpdate;stdcall;
begin
 if Runtime.HasCurrentObject then begin
  Runtime.CurrentObject.NativeFlags190:=Runtime.CurrentObject.NativeFlags190+[nfb3];
 end;
end;
procedure SetGameObjectStatesTagForceUpdateByHandle(gohandle:Integer);stdcall;
var Obj:TGameObjectView;
begin
 Obj:=Runtime.ObjectByHandle(gohandle);
 if Obj<>nil then begin
  Obj.NativeFlags190:=Obj.NativeFlags190+[nfb3];
 end;
end;
procedure SetGameObjectStatesTagUpdateSTOByHandle(gohnd:Integer;val:Boolean);stdcall;
var Obj:TGameObjectView;
begin
 Obj:=Runtime.ObjectByHandle(gohnd);
 if Obj<>nil then begin
  if val then Obj.NativeFlags190:=Obj.NativeFlags190+[nfb0]
  else Obj.NativeFlags190:=Obj.NativeFlags190-[nfb0];
 end;
end;
procedure SetGameObjectStatesTagUpdateSTPByHandle(gohnd:Integer;val:Boolean);stdcall;
var Obj:TGameObjectView;
begin
 Obj:=Runtime.ObjectByHandle(gohnd);
 if Obj<>nil then begin
  if val then Obj.NativeFlags190:=Obj.NativeFlags190+[nfb1]
  else Obj.NativeFlags190:=Obj.NativeFlags190-[nfb1];
 end;
end;
procedure SetGameObjectStatesTagUpdateSTAByHandle(gohnd:Integer;val:Boolean);stdcall;
var Obj:TGameObjectView;
begin
 Obj:=Runtime.ObjectByHandle(gohnd);
 if Obj<>nil then begin
  if val then Obj.NativeFlags190:=Obj.NativeFlags190+[nfb2]
  else Obj.NativeFlags190:=Obj.NativeFlags190-[nfb2];
 end;
end;
procedure SetGameObjectStatesTagUpdateTSByHandle(gohnd:Integer;val:Boolean);stdcall;
var Obj:TGameObjectView;
begin
 Obj:=Runtime.ObjectByHandle(gohnd);
 if Obj<>nil then begin
  if val then Obj.NativeFlags190:=Obj.NativeFlags190+[nfb3]
  else Obj.NativeFlags190:=Obj.NativeFlags190-[nfb3];
 end;
end;
procedure SetGameObjectStatesTagUpdateRECByHandle(gohnd:Integer;val:Boolean);stdcall;
var Obj:TGameObjectView;
begin
 Obj:=Runtime.ObjectByHandle(gohnd);
 if Obj<>nil then begin
  if val then Obj.NativeFlags190:=Obj.NativeFlags190+[nfb4]
  else Obj.NativeFlags190:=Obj.NativeFlags190-[nfb4];
 end;
end;
procedure GetGameObjectDirectionByHandle(Handle:Integer;var X,Y,Z:Single);stdcall;
var Obj:TGameObjectView;
begin Obj:=Runtime.ObjectByHandle(Handle);if Obj<>nil then begin
 X:=Obj.Direction.DirectX;Y:=Obj.Direction.DirectY;Z:=Obj.Direction.DirectZ;
end;end;
end.
