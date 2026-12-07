unit ScriptGUI;
{ Source revision (LIT15, ScriptGUIMouse) of two accepted script-values-61 routines of the generated unit ScriptGUI
  (pascal-script-values): the script functions GUIElementInternalMouseMove (0x67CA44) and GUIInternalMouseEnter
  (0x67CAA4) with their bodies unchanged except that the mouse handlers' shift state is the empty set literal [] of
  Classes.TShiftState instead of the uninstalled data stand-ins NativeData_0067CAA0_Byte / NativeData_0067CAF4_Byte:
  the compile emits that one-byte set as each routine's literal pool (0x67CAA0, 0x67CAF4; native 00 00 00 00). The views
  and boundaries are copies of the accepted ValueViews/ValueNative declarations (see those units). }
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes,ValueViews,ValueNative;
procedure GUIElementInternalMouseMove(index:Integer);stdcall;
procedure GUIInternalMouseEnter(index:Integer);stdcall;
implementation

{ procedure GUIElementInternalMouseMove(index: Integer) }
procedure GUIElementInternalMouseMove(index:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67CA44_Owner0;
begin
 Owner0:=PKeeper_67CA44_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 TDispatch124_Void_Pointer_ShiftState_Pointer_Pointer(Owner0).Invoke(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value,[],PField368_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,PField36C_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
 Missing:
 ;
end;

{ procedure GUIInternalMouseEnter(index: Integer) }
procedure GUIInternalMouseEnter(index:Integer);stdcall;
label Missing;
var Owner0:PKeeper_67CAA4_Owner0;
begin
 Owner0:=PKeeper_67CAA4_Owner0(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Owner0=nil then goto Missing;
 N0086AA58_Void_Pointer_ShiftState_Pointer_Pointer(Owner0,[],PField368_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,PField36C_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
 Missing:
 ;
end;

end.
