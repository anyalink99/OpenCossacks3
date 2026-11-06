unit ScriptMapNetwork01;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
function GetMapInitMachineHandle():Integer;stdcall;
procedure MapInitMachineLoadFromFile(const val:AnsiString);stdcall;
procedure PathDataThreadTerminate();stdcall;
procedure PathDataThreadResume();stdcall;
procedure PathDataThreadSuspend();stdcall;
function PathDataThreadSuspended():Boolean;stdcall;
procedure PathDataThreadSafeClean();stdcall;
procedure PathDataThreadDeltaPriority(val:Integer);stdcall;
procedure PathDataThreadDynamicPriority(val:Boolean);stdcall;
procedure PathDataThreadStaticPriority(val:Integer);stdcall;
procedure PathDataThreadMinPriority(val:Integer);stdcall;
procedure PathDataThreadMaxPriority(val:Integer);stdcall;
procedure PathDataThreadSleepLength(val:Integer);stdcall;
procedure PathDataThreadSleepStep(val:Integer);stdcall;
function PathDataThreadCount():Integer;stdcall;
function MapUniqIdCounter():Integer;stdcall;
function MapUniqNullIndex():Integer;stdcall;
function MapUniqueGOListCount():Integer;stdcall;
function GetMapUseUniqNullIndex():Boolean;stdcall;
procedure SetMapUseUniqNullIndex(val:Boolean);stdcall;
procedure MapAngleCollisionTagClear();stdcall;
function MapAngleCollisionTagCount():Integer;stdcall;
function MapAngleCollisionTagAdd(startangle:Single;endangle:Single;tag:Integer):Integer;stdcall;
procedure MapAngleCollisionTagDelete(index:Integer);stdcall;
procedure GetMapAngleCollisionTagByIndex(index:Integer;var startangle:Single;var endangle:Single;var tag:Integer);stdcall;
function GetMapAngleCollisionTagExists(tag:Integer):Boolean;stdcall;
procedure MapAngleCollisionTagLoadFromFile(const filename:AnsiString);stdcall;
procedure MapAngleCollisionTagSaveToFile(const filename:AnsiString);stdcall;
implementation
{ Script:  function GetMapInitMachineHandle : Integer }
function GetMapInitMachineHandle():Integer;stdcall;
begin

 Result:=PField58_Integer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value;
end;

{ Script: procedure MapInitMachineLoadFromFile(const val : String) }
procedure MapInitMachineLoadFromFile(const val:AnsiString);stdcall;
begin

 N00862854_Void_Pointer_AnsiString(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,val);
end;

{ Script: procedure PathDataThreadTerminate }
procedure PathDataThreadTerminate();stdcall;
begin

 N007D7598_Void_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure PathDataThreadResume }
procedure PathDataThreadResume();stdcall;
begin

 N007D750C_Void_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure PathDataThreadSuspend }
procedure PathDataThreadSuspend();stdcall;
begin

 N007D74F4_Void_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script:  function PathDataThreadSuspended : Boolean }
function PathDataThreadSuspended():Boolean;stdcall;
begin

 Result:=N007D75A8_Boolean_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure PathDataThreadSafeClean }
procedure PathDataThreadSafeClean();stdcall;
begin

 N007D75B8_Void_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure PathDataThreadDeltaPriority(const val : Integer) }
procedure PathDataThreadDeltaPriority(val:Integer);stdcall;
begin

 N007D75C8_Void_Pointer_Integer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,val);
end;

{ Script: procedure PathDataThreadDynamicPriority(const val : Boolean) }
procedure PathDataThreadDynamicPriority(val:Boolean);stdcall;
begin

 N007D75D4_Void_Pointer_Boolean(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,val);
end;

{ Script: procedure PathDataThreadStaticPriority(const val : Integer) }
procedure PathDataThreadStaticPriority(val:Integer);stdcall;
begin

 N007D75E0_Void_Pointer_Integer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,val);
end;

{ Script: procedure PathDataThreadMinPriority(const val : Integer) }
procedure PathDataThreadMinPriority(val:Integer);stdcall;
begin

 N007D75EC_Void_Pointer_Integer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,val);
end;

{ Script: procedure PathDataThreadMaxPriority(const val : Integer) }
procedure PathDataThreadMaxPriority(val:Integer);stdcall;
begin

 N007D75F8_Void_Pointer_Integer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,val);
end;

{ Script: procedure PathDataThreadSleepLength(const val : Integer) }
procedure PathDataThreadSleepLength(val:Integer);stdcall;
begin

 N007D7604_Void_Pointer_Integer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,val);
end;

{ Script: procedure PathDataThreadSleepStep(const val : Integer) }
procedure PathDataThreadSleepStep(val:Integer);stdcall;
begin

 N007D7610_Void_Pointer_Integer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,val);
end;

{ Script:  function PathDataThreadCount : Integer }
function PathDataThreadCount():Integer;stdcall;
begin

 Result:=N007D761C_Integer_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script:  function MapUniqIdCounter : Integer }
function MapUniqIdCounter():Integer;stdcall;
begin

 Result:=PField194_Integer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function MapUniqNullIndex : Integer }
function MapUniqNullIndex():Integer;stdcall;
begin

 Result:=PField198_Integer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script:  function MapUniqueGOListCount : Integer }
function MapUniqueGOListCount():Integer;stdcall;
begin

 Result:=PFieldC_Integer(PField190_Pointer(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script:  function GetMapUseUniqNullIndex: Boolean }
function GetMapUseUniqNullIndex():Boolean;stdcall;
begin

 Result:=PField19C_Boolean(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{ Script: procedure SetMapUseUniqNullIndex(const val: Boolean) }
procedure SetMapUseUniqNullIndex(val:Boolean);stdcall;
begin

 N0082202C_Void_Pointer_Boolean(N00710238_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value),val);
end;

{ Script: procedure MapAngleCollisionTagClear }
procedure MapAngleCollisionTagClear();stdcall;
begin

 N00425D38_Void_Pointer(PField118_Pointer(N00739C20_Pointer_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value);
end;

{ Script:  function MapAngleCollisionTagCount : Integer }
function MapAngleCollisionTagCount():Integer;stdcall;
begin

 Result:=N00425DDC_Integer_Pointer(PField118_Pointer(N00739C20_Pointer_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value);
end;

{ Script:  function MapAngleCollisionTagAdd(startangle, endangle : Float; tag : Integer) : Integer }
function MapAngleCollisionTagAdd(startangle:Single;endangle:Single;tag:Integer):Integer;stdcall;
var Obj:PBorrowed0068B348;
begin
 Obj:=PBorrowed0068B348(N005DD4FC_Pointer_Pointer(PField118_Pointer(N00739C20_Pointer_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value));
 if Obj<>nil then begin Obj^.At14:=tag;Obj^.AtC:=startangle;Obj^.At10:=endangle; end;
end;

{ Script: procedure MapAngleCollisionTagDelete(index : Integer) }
procedure MapAngleCollisionTagDelete(index:Integer);stdcall;
begin

 N005DD508_Void_Pointer_Integer(PField118_Pointer(N00739C20_Pointer_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value,index);
end;

{ Script: procedure GetMapAngleCollisionTagByIndex(index : Integer; var startangle : Float; var endangle : Float; var tag : Integer) }
procedure GetMapAngleCollisionTagByIndex(index:Integer;var startangle:Single;var endangle:Single;var tag:Integer);stdcall;
var Obj:PBorrowed0068B3AC;
begin
 Obj:=PBorrowed0068B3AC(N005DD52C_Pointer_Pointer_Integer(PField118_Pointer(N00739C20_Pointer_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value,index));
 if Obj<>nil then begin startangle:=Obj^.AtC;endangle:=Obj^.At10;tag:=Obj^.At14; end;
end;

{ Script:  function GetMapAngleCollisionTagExists(tag : Integer) : Boolean }
function GetMapAngleCollisionTagExists(tag:Integer):Boolean;stdcall;
begin

 Result:=N005DD554_Boolean_Pointer_Integer(PField118_Pointer(N00739C20_Pointer_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value,tag);
end;

{ Script: procedure MapAngleCollisionTagLoadFromFile(const filename : String) }
procedure MapAngleCollisionTagLoadFromFile(const filename:AnsiString);stdcall;
begin

 N005DD5FC_Void_Pointer_AnsiString(PField118_Pointer(N00739C20_Pointer_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value,filename);
end;

{ Script: procedure MapAngleCollisionTagSaveToFile(const filename : String) }
procedure MapAngleCollisionTagSaveToFile(const filename:AnsiString);stdcall;
begin

 N005DD730_Void_Pointer_AnsiString(PField118_Pointer(N00739C20_Pointer_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value,filename);
end;

end.
