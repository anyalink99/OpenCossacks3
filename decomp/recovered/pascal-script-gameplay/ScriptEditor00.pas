unit ScriptEditor00;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
procedure EditorPlayerImportFromFile(const cplayername:AnsiString;const cfilename:AnsiString);stdcall;
procedure EditorPlayerExportToFile(const cplayername:AnsiString;const cfilename:AnsiString);stdcall;
procedure EditorPlayerArmiesImportFromFile(const cplayername:AnsiString;const cfilename:AnsiString);stdcall;
procedure EditorPlayerArmiesExportToFile(const cplayername:AnsiString;const cfilename:AnsiString);stdcall;
function EditorGetWorldViewerVisible():Boolean;stdcall;
procedure EditorSetWorldViewerVisible(val:Boolean);stdcall;
function EditorGetWorldViewerCollisionVisible():Boolean;stdcall;
procedure EditorSetWorldViewerCollisionVisible(val:Boolean);stdcall;
function EditorGetWorldViewerTopologyVisible():Boolean;stdcall;
procedure EditorSetWorldViewerTopologyVisible(val:Boolean);stdcall;
function EditorBrushGetVisible():Boolean;stdcall;
procedure EditorBrushSetVisible(val:Boolean);stdcall;
function EditorBrushGetMode():Integer;stdcall;
procedure EditorBrushSetMode(val:Integer);stdcall;
procedure EditorBrushSetShowGroupTransform(val:Boolean);stdcall;
function EditorBrushGetShowGroupTransform():Boolean;stdcall;
procedure EditorBrushSetShowWorldTransform(val:Boolean);stdcall;
function EditorBrushGetShowWorldTransform():Boolean;stdcall;
procedure EditorBrushSetShowBoundingBox(val:Boolean);stdcall;
function EditorBrushGetShowBoundingBox():Boolean;stdcall;
procedure EditorBrushSetShowCustAABBinSP(val:Boolean);stdcall;
function EditorBrushGetShowCustAABBinSP():Boolean;stdcall;
procedure EditorBrushSetShowTerrainBrush(val:Boolean);stdcall;
function EditorBrushGetShowTerrainBrush():Boolean;stdcall;
procedure EditorBrushSetShowTrackPoints(val:Boolean);stdcall;
function EditorBrushGetShowTrackPoints():Boolean;stdcall;
procedure EditorBrushClearTargetObjects();stdcall;
procedure EditorBrushAddTargetObject(hnd:Integer);stdcall;
procedure EditorBrushRemoveTargetObject(hnd:Integer);stdcall;
function EditorBrushIndexOfTargetObject(hnd:Integer):Integer;stdcall;
implementation
{ Script: procedure EditorPlayerImportFromFile(const cplayername, cfilename : String) }
procedure EditorPlayerImportFromFile(const cplayername:AnsiString;const cfilename:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),cplayername);
 if Obj<>nil then begin N0078EDBC_Void_Pointer(Obj);N0078EF14_Void_Pointer_AnsiString(Obj,cfilename); end;
end;

{ Script: procedure EditorPlayerExportToFile(const cplayername, cfilename : String) }
procedure EditorPlayerExportToFile(const cplayername:AnsiString;const cfilename:AnsiString);stdcall;
var Obj:Pointer;
begin
 Obj:=N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),cplayername);
 if Obj<>nil then N0078EEC4_Void_Pointer_AnsiString(Obj,cfilename);
end;

{ Script: procedure EditorPlayerArmiesImportFromFile(const cplayername, cfilename : String) }
procedure EditorPlayerArmiesImportFromFile(const cplayername:AnsiString;const cfilename:AnsiString);stdcall;
var Obj:PBorrowed005FAD80;
begin
 Obj:=PBorrowed005FAD80(N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),cplayername));
 if Obj<>nil then Obj^.At68.Invoke(cfilename);
end;

{ Script: procedure EditorPlayerArmiesExportToFile(const cplayername, cfilename : String) }
procedure EditorPlayerArmiesExportToFile(const cplayername:AnsiString;const cfilename:AnsiString);stdcall;
var Obj:PBorrowed005FADA8;
begin
 Obj:=PBorrowed005FADA8(N0078F90C_Pointer_Pointer_AnsiString(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs),cplayername));
 if Obj<>nil then Obj^.At68.Invoke(cfilename);
end;

{ Script:  function EditorGetWorldViewerVisible: Boolean }
function EditorGetWorldViewerVisible():Boolean;stdcall;
begin

 Result:=PField64_Boolean(PFieldD8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure EditorSetWorldViewerVisible(val: Boolean) }
procedure EditorSetWorldViewerVisible(val:Boolean);stdcall;
begin

 TDispatch38_Void_Boolean(PFieldD8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value).Invoke(val);
end;

{ Script:  function EditorGetWorldViewerCollisionVisible: Boolean }
function EditorGetWorldViewerCollisionVisible():Boolean;stdcall;
begin

 Result:=PFieldD8_Boolean(PFieldD8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure EditorSetWorldViewerCollisionVisible(val: Boolean) }
procedure EditorSetWorldViewerCollisionVisible(val:Boolean);stdcall;
begin

 PFieldD8_Boolean(PFieldD8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=val;
end;

{ Script:  function EditorGetWorldViewerTopologyVisible: Boolean }
function EditorGetWorldViewerTopologyVisible():Boolean;stdcall;
begin

 Result:=PFieldD9_Boolean(PFieldD8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{ Script: procedure EditorSetWorldViewerTopologyVisible(val: Boolean) }
procedure EditorSetWorldViewerTopologyVisible(val:Boolean);stdcall;
begin

 PFieldD9_Boolean(PFieldD8_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value:=val;
end;

{ Script:  function EditorBrushGetVisible: Boolean }
function EditorBrushGetVisible():Boolean;stdcall;
begin

 Result:=PField64_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure EditorBrushSetVisible(const val: Boolean) }
procedure EditorBrushSetVisible(val:Boolean);stdcall;
begin

 TDispatch38_Void_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)).Invoke(val);
end;

{ Script:  function EditorBrushGetMode: Integer }
function EditorBrushGetMode():Integer;stdcall;
begin

 Result:=PField130_Byte(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure EditorBrushSetMode(const val: Integer) }
procedure EditorBrushSetMode(val:Integer);stdcall;
begin

 PField130_Byte(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value:=Byte(val);
end;

{ Script: procedure EditorBrushSetShowGroupTransform(const val: Boolean) }
procedure EditorBrushSetShowGroupTransform(val:Boolean);stdcall;
begin

 PField131_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value:=val;
end;

{ Script:  function EditorBrushGetShowGroupTransform: Boolean }
function EditorBrushGetShowGroupTransform():Boolean;stdcall;
begin

 Result:=PField131_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure EditorBrushSetShowWorldTransform(const val: Boolean) }
procedure EditorBrushSetShowWorldTransform(val:Boolean);stdcall;
begin

 PField132_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value:=val;
end;

{ Script:  function EditorBrushGetShowWorldTransform: Boolean }
function EditorBrushGetShowWorldTransform():Boolean;stdcall;
begin

 Result:=PField132_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure EditorBrushSetShowBoundingBox(const val: Boolean) }
procedure EditorBrushSetShowBoundingBox(val:Boolean);stdcall;
begin

 PField210_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value:=val;
end;

{ Script:  function EditorBrushGetShowBoundingBox: Boolean }
function EditorBrushGetShowBoundingBox():Boolean;stdcall;
begin

 Result:=PField210_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure EditorBrushSetShowCustAABBinSP(const val: Boolean) }
procedure EditorBrushSetShowCustAABBinSP(val:Boolean);stdcall;
begin

 PField211_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value:=val;
end;

{ Script:  function EditorBrushGetShowCustAABBinSP: Boolean }
function EditorBrushGetShowCustAABBinSP():Boolean;stdcall;
begin

 Result:=PField211_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure EditorBrushSetShowTerrainBrush(const val: Boolean) }
procedure EditorBrushSetShowTerrainBrush(val:Boolean);stdcall;
begin

 PField218_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value:=val;
end;

{ Script:  function EditorBrushGetShowTerrainBrush: Boolean }
function EditorBrushGetShowTerrainBrush():Boolean;stdcall;
begin

 Result:=PField218_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure EditorBrushSetShowTrackPoints(const val: Boolean) }
procedure EditorBrushSetShowTrackPoints(val:Boolean);stdcall;
begin

 PField219_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value:=val;
end;

{ Script:  function EditorBrushGetShowTrackPoints: Boolean }
function EditorBrushGetShowTrackPoints():Boolean;stdcall;
begin

 Result:=PField219_Boolean(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{ Script: procedure EditorBrushClearTargetObjects }
procedure EditorBrushClearTargetObjects();stdcall;
begin

 N00743D9C_Void_Pointer(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value));
end;

{ Script: procedure EditorBrushAddTargetObject(const hnd: Integer) }
procedure EditorBrushAddTargetObject(hnd:Integer);stdcall;
begin

 N00743DA8_Void_Pointer_Integer(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value),hnd);
end;

{ Script: procedure EditorBrushRemoveTargetObject(const hnd: Integer) }
procedure EditorBrushRemoveTargetObject(hnd:Integer);stdcall;
begin

 N00743E6C_Void_Pointer_Integer(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value),hnd);
end;

{ Script:  function EditorBrushIndexOfTargetObject(const hnd: Integer): Integer }
function EditorBrushIndexOfTargetObject(hnd:Integer):Integer;stdcall;
begin

 Result:=N00743DE8_Integer_Pointer_Integer(N0073E6C4_Pointer_Pointer(PField64_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value),hnd);
end;

end.
