unit NumericAPI;
{ Editable scalar and aggregate-result script API. All pointers are borrowed. }
{$C-}{$R-}{$Q-}{$B-}
interface
uses NumericViews,NumericNative;
function GetCurrentWaterOffset():Single;stdcall;
function GetGameObjectMyScaleX():Single;stdcall;
function GetGameObjectScaleXByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectMyScaleY():Single;stdcall;
function GetGameObjectScaleYByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectMyScaleZ():Single;stdcall;
function GetGameObjectScaleZByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectMyEpsilonDistance():Single;stdcall;
function GetGameObjectEpsilonDistanceByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectMyEpsilonAngle():Single;stdcall;
function GetGameObjectEpsilonAngleByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectTransformedVirtualUpXByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectTransformedVirtualUpYByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectTransformedVirtualUpZByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectMyDepthUnderWater():Single;stdcall;
function GetGameObjectDepthUnderWaterByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectCIAvoidPointMaxAngleByHandle(gohandle:Integer):Single;stdcall;
function GetGameObjectIntervalFactorByHandle(gohandle:Integer):Single;stdcall;
function GroupGetTopLeftCoordXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetTopLeftCoordYByHandle(grhandle:Integer):Single;stdcall;
function GroupGetTopLeftCoordZByHandle(grhandle:Integer):Single;stdcall;
function GroupGetTopRightCoordXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetTopRightCoordYByHandle(grhandle:Integer):Single;stdcall;
function GroupGetTopRightCoordZByHandle(grhandle:Integer):Single;stdcall;
function GroupGetBottomLeftCoordXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetBottomLeftCoordYByHandle(grhandle:Integer):Single;stdcall;
function GroupGetBottomLeftCoordZByHandle(grhandle:Integer):Single;stdcall;
function GroupGetBottomRightCoordXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetBottomRightCoordYByHandle(grhandle:Integer):Single;stdcall;
function GroupGetBottomRightCoordZByHandle(grhandle:Integer):Single;stdcall;
function GroupGetCenterFirstRowXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetCenterFirstRowZByHandle(grhandle:Integer):Single;stdcall;
function GroupGetCenterLastRowXByHandle(grhandle:Integer):Single;stdcall;
function GroupGetCenterLastRowZByHandle(grhandle:Integer):Single;stdcall;
function GetInvertAngleViaDirectionByHandle(grhandle:Integer):Single;stdcall;
function GroupGetInvertAngleViaCentralDirectionByHandle(grhandle:Integer):Single;stdcall;
function GetGUIFloatValue(const key:AnsiString):Single;stdcall;
function GetGUIFloatValueInd(index:Integer):Single;stdcall;
function GetGUIElementScaleX(index:Integer):Single;stdcall;
function GetGUIElementScaleY(index:Integer):Single;stdcall;
function GetGUIMiniMapWidth():Single;stdcall;
function GetGUIMiniMapHeight():Single;stdcall;
function GetGUIMiniMapPositionX():Single;stdcall;
function GetGUIMiniMapPositionY():Single;stdcall;
function GetGUIMiniMapPositionZ():Single;stdcall;
function GetGUIElementUserBlend(index:Integer):Single;stdcall;
function GetGUIMinimapZoom():Single;stdcall;
function GetGUIKeyRepeatDelay():Single;stdcall;
function GetGUIKeyDoubleDelay():Single;stdcall;
function GetGUIHintWaitDelay():Single;stdcall;
function GetGUIDelayExecuteTime():Single;stdcall;
function GetMapFloatValue(const key:AnsiString):Single;stdcall;
function GetMapFloatValueInd(index:Integer):Single;stdcall;
function GetTrackNodeDistFactorByHandle(tnhandle:Integer):Single;stdcall;
function GetTrackNodePathLength():Single;stdcall;
function GetPlayerStretchBrushGroupTargetPositionX(grhandle:Integer):Single;stdcall;
function GetPlayerStretchBrushGroupTargetPositionY(grhandle:Integer):Single;stdcall;
function GetPlayersLogicPointMaxDistance():Single;stdcall;
function GetPlayersLogicPointMaxAngle():Single;stdcall;
function GetSLogicFrmMaxWidth():Single;stdcall;
function GetStretchBrushFadeTime():Single;stdcall;
function GetStretchBrushFadeInTime():Single;stdcall;
function GetShadowMapScaleHeight():Single;stdcall;
function GetShadowMapAddHeight():Single;stdcall;
function GetShadowMapLightDepth():Single;stdcall;
function GetTimeSpeedFactor():Single;stdcall;
function GetTerrainBordersStep():Single;stdcall;
function GetTerrainRayCastPrecison():Single;stdcall;
function LastFrameTime():Single;stdcall;
function DecalManagerGetDecalMaxDist():Single;stdcall;
function GetFOWElevation():Single;stdcall;
function GetFOWLerpFactor():Single;stdcall;
function GetPerfTotal(index:Integer):Single;stdcall;
function GetPerfRender(index:Integer):Single;stdcall;
function GetPerfProgress(index:Integer):Single;stdcall;
function GetPerfLanSend(index:Integer):Single;stdcall;
function GetPerfLanRecv(index:Integer):Single;stdcall;
function GetUserFloatValue(const key:AnsiString):Single;stdcall;
function GetUserFloatValueInd(index:Integer):Single;stdcall;
function GetPFXPerlinPFXManagerParticleSize(const managername:AnsiString):Single;stdcall;
function MapGetAngleByAxisX(x:Single;z:Single;dx:Single):Single;stdcall;
function MapGetAngleByAxisZ(x:Single;z:Single;dz:Single):Single;stdcall;
implementation
{  function GetCurrentWaterOffset : Float }
function GetCurrentWaterOffset():Single;stdcall;
begin

 Result:=N00851CB8_Single_Pointer(PField28_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{  function GetGameObjectMyScaleX(): Float }
function GetGameObjectMyScaleX():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField1C_Single(PField50_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=1.0;
end;

{  function GetGameObjectScaleXByHandle(gohandle: Integer): Float }
function GetGameObjectScaleXByHandle(gohandle:Integer):Single;stdcall;
var Obj:PBorrowed0064761C;
begin
 Obj:=PBorrowed0064761C(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Result:=PField1C_Single(Obj^.At50)^.Value else Result:=1.0;
end;

{  function GetGameObjectMyScaleY(): Float }
function GetGameObjectMyScaleY():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField20_Single(PField50_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=1.0;
end;

{  function GetGameObjectScaleYByHandle(gohandle: Integer): Float }
function GetGameObjectScaleYByHandle(gohandle:Integer):Single;stdcall;
var Obj:PBorrowed0064767C;
begin
 Obj:=PBorrowed0064767C(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Result:=PField20_Single(Obj^.At50)^.Value else Result:=1.0;
end;

{  function GetGameObjectMyScaleZ(): Float }
function GetGameObjectMyScaleZ():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField24_Single(PField50_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=1.0;
end;

{  function GetGameObjectScaleZByHandle(gohandle: Integer): Float }
function GetGameObjectScaleZByHandle(gohandle:Integer):Single;stdcall;
var Obj:PBorrowed006476DC;
begin
 Obj:=PBorrowed006476DC(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Result:=PField24_Single(Obj^.At50)^.Value else Result:=1.0;
end;

{  function GetGameObjectMyEpsilonDistance(): Float }
function GetGameObjectMyEpsilonDistance():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField3C_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=1.0;
end;

{  function GetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Float }
function GetGameObjectEpsilonDistanceByHandle(gohandle:Integer):Single;stdcall;
var Obj:PBorrowed006486F8;
begin
 Obj:=PBorrowed006486F8(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Result:=PField3C_Single(Obj^.AtCC)^.Value else Result:=1.0;
end;

{  function GetGameObjectMyEpsilonAngle(): Float }
function GetGameObjectMyEpsilonAngle():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=PField40_Single(PFieldCC_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=1.0;
end;

{  function GetGameObjectEpsilonAngleByHandle(gohandle: Integer): Float }
function GetGameObjectEpsilonAngleByHandle(gohandle:Integer):Single;stdcall;
var Obj:PBorrowed006487B0;
begin
 Obj:=PBorrowed006487B0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Result:=PField40_Single(Obj^.AtCC)^.Value else Result:=1.0;
end;

{  function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer): Float }
function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle:Integer):Single;stdcall;
var Obj:PBorrowed0064BE7C;VectorValue:TVector3;
begin
 Obj:=PBorrowed0064BE7C(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then begin VectorValue:=Obj^.AtCC.Invoke;Result:=VectorValue.X; end else Result:=1.0;
end;

{  function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer): Float }
function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle:Integer):Single;stdcall;
var Obj:PBorrowed0064BEC0;VectorValue:TVector3;
begin
 Obj:=PBorrowed0064BEC0(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then begin VectorValue:=Obj^.AtCC.Invoke;Result:=VectorValue.Y; end else Result:=0.0;
end;

{  function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer): Float }
function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle:Integer):Single;stdcall;
var Obj:PBorrowed0064BF00;VectorValue:TVector3;
begin
 Obj:=PBorrowed0064BF00(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then begin VectorValue:=Obj^.AtCC.Invoke;Result:=VectorValue.Z; end else Result:=0.0;
end;

{  function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Float }
function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin VectorValue:=TM007CC45C_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.X; end else Result:=0.0;
end;

{  function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Float }
function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin VectorValue:=TM007CC45C_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Y; end else Result:=0.0;
end;

{  function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Float }
function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin VectorValue:=TM007CC45C_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Z; end else Result:=0.0;
end;

{  function GetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Float }
function GetGameObjectTransformedVirtualUpXByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin VectorValue:=TM007CC340_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.X; end else Result:=0.0;
end;

{  function GetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Float }
function GetGameObjectTransformedVirtualUpYByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin VectorValue:=TM007CC340_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Y; end else Result:=0.0;
end;

{  function GetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Float }
function GetGameObjectTransformedVirtualUpZByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then begin VectorValue:=TM007CC340_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Z; end else Result:=0.0;
end;

{  function GetGameObjectMyDepthUnderWater(): Float }
function GetGameObjectMyDepthUnderWater():Single;stdcall;
begin

 if N00705D48_Boolean_Pointer(N00705944_Pointer_NoArgs) then Result:=N007CE56C_Single_Pointer(N00705D38_Pointer_Pointer(N00705944_Pointer_NoArgs)) else Result:=-1.0;
end;

{  function GetGameObjectDepthUnderWaterByHandle(gohandle: Integer): Float }
function GetGameObjectDepthUnderWaterByHandle(gohandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle);
 if Obj<>nil then Result:=N007CE56C_Single_Pointer(Obj) else Result:=-1.0;
end;

{  function GetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer): Float }
function GetGameObjectCIAvoidPointMaxAngleByHandle(gohandle:Integer):Single;stdcall;
var Obj:PBorrowed00651C88;
begin
 Obj:=PBorrowed00651C88(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if (Obj<>nil) and (Obj^.At19C) then Result:=PField34_Single(Obj^.At198)^.Value else Result:=45.0;
end;

{  function GetGameObjectIntervalFactorByHandle(const gohandle: Integer): Float }
function GetGameObjectIntervalFactorByHandle(gohandle:Integer):Single;stdcall;
var Obj:PBorrowed00655E74;
begin
 Obj:=PBorrowed00655E74(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle));
 if Obj<>nil then Result:=PFieldF8_Single(Obj^.AtA4)^.Value else Result:=1.0;
end;

{  function GroupGetTopLeftCoordXByHandle(grhandle: Integer): Float }
function GroupGetTopLeftCoordXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE1C0_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.X; end;
end;

{  function GroupGetTopLeftCoordYByHandle(grhandle: Integer): Float }
function GroupGetTopLeftCoordYByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE1C0_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Y; end;
end;

{  function GroupGetTopLeftCoordZByHandle(grhandle: Integer): Float }
function GroupGetTopLeftCoordZByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE1C0_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Z; end;
end;

{  function GroupGetTopRightCoordXByHandle(grhandle: Integer): Float }
function GroupGetTopRightCoordXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE2AC_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.X; end;
end;

{  function GroupGetTopRightCoordYByHandle(grhandle: Integer): Float }
function GroupGetTopRightCoordYByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE2AC_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Y; end;
end;

{  function GroupGetTopRightCoordZByHandle(grhandle: Integer): Float }
function GroupGetTopRightCoordZByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE2AC_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Z; end;
end;

{  function GroupGetBottomLeftCoordXByHandle(grhandle: Integer): Float }
function GroupGetBottomLeftCoordXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE398_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.X; end;
end;

{  function GroupGetBottomLeftCoordYByHandle(grhandle: Integer): Float }
function GroupGetBottomLeftCoordYByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE398_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Y; end;
end;

{  function GroupGetBottomLeftCoordZByHandle(grhandle: Integer): Float }
function GroupGetBottomLeftCoordZByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE398_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Z; end;
end;

{  function GroupGetBottomRightCoordXByHandle(grhandle: Integer): Float }
function GroupGetBottomRightCoordXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE484_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.X; end;
end;

{  function GroupGetBottomRightCoordYByHandle(grhandle: Integer): Float }
function GroupGetBottomRightCoordYByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE484_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Y; end;
end;

{  function GroupGetBottomRightCoordZByHandle(grhandle: Integer): Float }
function GroupGetBottomRightCoordZByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007BE484_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Z; end;
end;

{  function GroupGetCenterFirstRowXByHandle(grhandle: Integer): Float }
function GroupGetCenterFirstRowXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007B40C4_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.X; end else Result:=0.0;
end;

{  function GroupGetCenterFirstRowZByHandle(grhandle: Integer): Float }
function GroupGetCenterFirstRowZByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007B40C4_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Z; end else Result:=0.0;
end;

{  function GroupGetCenterLastRowXByHandle(grhandle: Integer): Float }
function GroupGetCenterLastRowXByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007B4218_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.X; end else Result:=0.0;
end;

{  function GroupGetCenterLastRowZByHandle(grhandle: Integer): Float }
function GroupGetCenterLastRowZByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;VectorValue:TVector3;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then begin VectorValue:=TM007B4218_Void_Pointer_Pointer(Obj).Invoke;Result:=VectorValue.Z; end else Result:=0.0;
end;

{  function GetInvertAngleViaDirectionByHandle(grhandle: Integer): Float }
function GetInvertAngleViaDirectionByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B4644_Single_Pointer(Obj) else Result:=180.0;
end;

{  function GroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer): Float }
function GroupGetInvertAngleViaCentralDirectionByHandle(grhandle:Integer):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle);
 if Obj<>nil then Result:=N007B4644_Single_Pointer(Obj) else Result:=180.0;
end;

{  function GetGUIFloatValue(const key: String): Float }
function GetGUIFloatValue(const key:AnsiString):Single;stdcall;
begin

 Result:=N00863FDC_Single_Pointer_AnsiString(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,key);
end;

{  function GetGUIFloatValueInd(index: Integer): Float }
function GetGUIFloatValueInd(index:Integer):Single;stdcall;
begin

 Result:=N00864238_Single_Pointer_Integer(PField2C0_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
end;

{  function GetGUIElementScaleX(index: Integer): Float }
function GetGUIElementScaleX(index:Integer):Single;stdcall;
var Obj:PBorrowed0067456C;
begin
 Obj:=PBorrowed0067456C(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Obj<>nil then Result:=PField1C_Single(Obj^.At50)^.Value else Result:=1.0;
end;

{  function GetGUIElementScaleY(index: Integer): Float }
function GetGUIElementScaleY(index:Integer):Single;stdcall;
var Obj:PBorrowed0067459C;
begin
 Obj:=PBorrowed0067459C(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if Obj<>nil then Result:=PField20_Single(Obj^.At50)^.Value else Result:=1.0;
end;

{  function GetGUIMiniMapWidth(): Float }
function GetGUIMiniMapWidth():Single;stdcall;
begin

 Result:=PFieldA8_Single(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{  function GetGUIMiniMapHeight(): Float }
function GetGUIMiniMapHeight():Single;stdcall;
begin

 Result:=PFieldAC_Single(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{  function GetGUIMiniMapPositionX(): Float }
function GetGUIMiniMapPositionX():Single;stdcall;
begin

 Result:=PField1C_Single(PField44_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value;
end;

{  function GetGUIMiniMapPositionY(): Float }
function GetGUIMiniMapPositionY():Single;stdcall;
begin

 Result:=PField20_Single(PField44_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value;
end;

{  function GetGUIMiniMapPositionZ(): Float }
function GetGUIMiniMapPositionZ():Single;stdcall;
begin

 Result:=PField24_Single(PField44_Pointer(PField2BC_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value)^.Value;
end;

{  function GetGUIElementUserBlend(index: Integer): Float }
function GetGUIElementUserBlend(index:Integer):Single;stdcall;
label Missing;
var Obj:PBorrowed00675CB8;
begin
 Obj:=PBorrowed00675CB8(N007061C8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index));
 if not (Obj<>nil) then goto Missing;
 if not (Obj<>nil) then goto Missing;
 Result:=Obj^.AtDC;
 Exit;
Missing: Result:=1.0;
end;

{  function GetGUIMinimapZoom(): Float }
function GetGUIMinimapZoom():Single;stdcall;
begin

 Result:=PField210_Single(PField11C_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{  function GetGUIKeyRepeatDelay: Float }
function GetGUIKeyRepeatDelay():Single;stdcall;
begin

 Result:=PField288_Single(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{  function GetGUIKeyDoubleDelay: Float }
function GetGUIKeyDoubleDelay():Single;stdcall;
begin

 Result:=PField28C_Single(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{  function GetGUIHintWaitDelay: Float }
function GetGUIHintWaitDelay():Single;stdcall;
begin

 Result:=PField290_Single(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{  function GetGUIDelayExecuteTime: Float }
function GetGUIDelayExecuteTime():Single;stdcall;
begin

 Result:=N007712D4_Single_Pointer(N00710248_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{  function GetMapFloatValue(const key: String): Float }
function GetMapFloatValue(const key:AnsiString):Single;stdcall;
begin

 Result:=N00863FDC_Single_Pointer_AnsiString(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key);
end;

{  function GetMapFloatValueInd(index: Integer): Float }
function GetMapFloatValueInd(index:Integer):Single;stdcall;
begin

 Result:=N00864238_Single_Pointer_Integer(PField58_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
end;

{  function GetTrackNodeDistFactorByHandle(const tnhandle : Integer) : Float }
function GetTrackNodeDistFactorByHandle(tnhandle:Integer):Single;stdcall;
var Obj:PBorrowed0068ADFC;
begin
 N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value);
 Obj:=PBorrowed0068ADFC(N007063AC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,tnhandle));
 if Obj<>nil then Result:=Obj^.At1C else Result:=1.0;
end;

{  function GetTrackNodePathLength : Float }
function GetTrackNodePathLength():Single;stdcall;
begin

 Result:=PField24_Single(N007E5FA8_Pointer_Pointer(PField5C_Pointer(PField4_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value))^.Value;
end;

{  function GetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Float }
function GetPlayerStretchBrushGroupTargetPositionX(grhandle:Integer):Single;stdcall;
var Obj:PBorrowed00695334;
begin
 Obj:=PBorrowed00695334(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Result:=Obj^.AtE8 else Result:=1.0;
end;

{  function GetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Float }
function GetPlayerStretchBrushGroupTargetPositionY(grhandle:Integer):Single;stdcall;
var Obj:PBorrowed00695364;
begin
 Obj:=PBorrowed00695364(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle));
 if Obj<>nil then Result:=Obj^.AtF0 else Result:=1.0;
end;

{  function GetPlayersLogicPointMaxDistance: Float }
function GetPlayersLogicPointMaxDistance():Single;stdcall;
begin

 Result:=PField48_Single(PField74_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{  function GetPlayersLogicPointMaxAngle: Float }
function GetPlayersLogicPointMaxAngle():Single;stdcall;
begin

 Result:=PField50_Single(PField74_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{  function GetSLogicFrmMaxWidth: Float }
function GetSLogicFrmMaxWidth():Single;stdcall;
begin

 Result:=PField3C_Single(PField4C_Pointer(N00705DBC_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{  function GetStretchBrushFadeTime(): Float }
function GetStretchBrushFadeTime():Single;stdcall;
begin

 Result:=PFieldE4_Single(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{  function GetStretchBrushFadeInTime(): Float }
function GetStretchBrushFadeInTime():Single;stdcall;
begin

 Result:=PFieldE8_Single(N00742070_Pointer_Pointer(PField68_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value))^.Value;
end;

{  function GetShadowMapScaleHeight(): Float }
function GetShadowMapScaleHeight():Single;stdcall;
begin

 Result:=PField1A8_Single(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{  function GetShadowMapAddHeight(): Float }
function GetShadowMapAddHeight():Single;stdcall;
begin

 Result:=PField188_Single(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{  function GetShadowMapLightDepth(): Float }
function GetShadowMapLightDepth():Single;stdcall;
begin

 Result:=PFieldF0_Single(PFieldC4_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{  function GetTimeSpeedFactor(): Float }
function GetTimeSpeedFactor():Single;stdcall;
begin

 Result:=N00872E90_Single_Pointer(PFieldA4_Pointer(N00710228_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value);
end;

{  function GetTerrainBordersStep: Float }
function GetTerrainBordersStep():Single;stdcall;
begin

 Result:=PField11C_Single(PFieldE8_Pointer(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{  function GetTerrainRayCastPrecison: Float }
function GetTerrainRayCastPrecison():Single;stdcall;
begin

 Result:=PFieldEC_Single(N007101F8_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value;
end;

{  function LastFrameTime: Float }
function LastFrameTime():Single;stdcall;
begin

 Result:=N0057D0BC_Single_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value);
end;

{  function DecalManagerGetDecalMaxDist: Float }
function DecalManagerGetDecalMaxDist():Single;stdcall;
begin

 Result:=N0080C370_Single_Pointer(N00710220_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value));
end;

{  function GetFOWElevation: Float }
function GetFOWElevation():Single;stdcall;
begin

 Result:=PFieldAC_Single(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{  function GetFOWLerpFactor: Float }
function GetFOWLerpFactor():Single;stdcall;
begin

 Result:=PFieldA8_Single(PField118_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value)^.Value;
end;

{  function GetPerfTotal(index: integer): Float }
function GetPerfTotal(index:Integer):Single;stdcall;
begin

 Result:=N005BBCC0_Single_Pointer_Integer(PField124_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
end;

{  function GetPerfRender(index: integer): Float }
function GetPerfRender(index:Integer):Single;stdcall;
begin

 Result:=N005BBCC0_Single_Pointer_Integer(PField128_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
end;

{  function GetPerfProgress(index: integer): Float }
function GetPerfProgress(index:Integer):Single;stdcall;
begin

 Result:=N005BBCC0_Single_Pointer_Integer(PField12C_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
end;

{  function GetPerfLanSend(index: integer): Float }
function GetPerfLanSend(index:Integer):Single;stdcall;
begin

 Result:=N005BBCC0_Single_Pointer_Integer(PField130_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
end;

{  function GetPerfLanRecv(index: integer): Float }
function GetPerfLanRecv(index:Integer):Single;stdcall;
begin

 Result:=N005BBCC0_Single_Pointer_Integer(PField134_Pointer(N007101F0_Pointer_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value))^.Value,index);
end;

{  function GetUserFloatValue(const key: String): Float }
function GetUserFloatValue(const key:AnsiString):Single;stdcall;
begin

 Result:=N00863FDC_Single_Pointer_AnsiString(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,key);
end;

{  function GetUserFloatValueInd(index: Integer): Float }
function GetUserFloatValueInd(index:Integer):Single;stdcall;
begin

 Result:=N00864238_Single_Pointer_Integer(PField1C_Pointer(PField190_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
end;

{  function GetPFXPerlinPFXManagerParticleSize(const managername: String): Float }
function GetPFXPerlinPFXManagerParticleSize(const managername:AnsiString):Single;stdcall;
var Obj:PBorrowed006DF0D0;
begin
 Obj:=PBorrowed006DF0D0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField9C_Single(Obj^.At10)^.Value else Result:=1.0;
end;

{  function MapGetAngleByAxisX(const x, z, dx : Float) : Float }
function MapGetAngleByAxisX(x:Single;z:Single;dx:Single):Single;stdcall;
begin
 Result:=TF60_M00811E70_Single_Pointer(TF60_M00739BF8_Pointer_Pointer_Single_Single_Single(PField5C_Pointer(PField4C_Pointer(F60_N00705944_Pointer_NoArgs)^.Value)^.Value).Invoke).Invoke(x,z,dx);
end;

{  function MapGetAngleByAxisZ(const x, z, dz : Float) : Float }
function MapGetAngleByAxisZ(x:Single;z:Single;dz:Single):Single;stdcall;
begin
 Result:=TF60_M00811ED4_Single_Pointer(TF60_M00739BF8_Pointer_Pointer_Single_Single_Single(PField5C_Pointer(PField4C_Pointer(F60_N00705944_Pointer_NoArgs)^.Value)^.Value).Invoke).Invoke(x,z,dz);
end;
end.
