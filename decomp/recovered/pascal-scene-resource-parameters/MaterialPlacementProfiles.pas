unit MaterialPlacementProfiles;
{$C-}{$R-}{$Q-}{$B-}
interface
uses VectorParameterNative;
type
TMaterialParameterView=class(TObject)
 Ambient:TFloat4;
 Diffuse:TFloat4;
 Emission:TFloat4;
 Specular:TFloat4;
 AlphaChannel:Single;
 Shininess:Integer;
 TexOffset:TFloat3;
 TexScale:TFloat3;
 Color:TFloat4;
 Time:Single;
 Power:Single;
 Sleep:Single;
 procedure LoadFromValues(Values:TOpaqueValueMap);
end;
TDecalPlacementProfileView=class(TObject)
 Width:Single;
 Height:Single;
 Position:TFloat3;
 TexOffset:TFloat3;
 ScaleFactor:TFloat3;
 TexScale:TFloat3;
 TexRollAngle:Single;
 Epsilon:Single;
 TexRotateEnable:Boolean;
 TexScaleEnable:Boolean;
 TexOffsetEnable:Boolean;
 TexOffsetByRotate:Boolean;
 LibMaterialName:AnsiString;
 Name:AnsiString;
 SummerLibMaterialName:AnsiString;
 AutumnLibMaterialName:AnsiString;
 WinterLibMaterialName:AnsiString;
 SpringLibMaterialName:AnsiString;
 function LoadFromValues(Values:TOpaqueValueMap):Boolean;
end;
implementation
procedure TMaterialParameterView.LoadFromValues(Values:TOpaqueValueMap);
begin
 Ambient:=ReadFloat4(Values,'Ambient',Ambient,4);
 Diffuse:=ReadFloat4(Values,'Diffuse',Diffuse,4);
 Emission:=ReadFloat4(Values,'Emission',Emission,4);
 Specular:=ReadFloat4(Values,'Specular',Specular,4);
 AlphaChannel:=ReadSingle(Values,'AlphaChannel',AlphaChannel);
 Shininess:=ReadInteger(Values,'Shininess',Shininess);
 TexOffset:=ReadFloat3(Values,'TexOffset',TexOffset,3);
 TexScale:=ReadFloat3(Values,'TexScale',TexScale,3);
 Color:=ReadFloat4(Values,'Color',Color,4);
 Time:=ReadSingle(Values,'Time',Time);
 Power:=ReadSingle(Values,'Power',Power);
 Sleep:=ReadSingle(Values,'Sleep',Sleep);
end;
function TDecalPlacementProfileView.LoadFromValues(Values:TOpaqueValueMap):Boolean;
begin
 if Values<>nil then begin
 Width:=ReadSingle(Values,'Width',0.0);
 Height:=ReadSingle(Values,'Height',0.0);
 Position:=ReadFloat3(Values,'Position',DefaultPlacementVector,3);
 TexOffset:=ReadFloat3(Values,'TexOffset',DefaultPlacementVector,3);
 ScaleFactor:=ReadFloat3(Values,'ScaleFactor',DefaultPlacementVector,3);
 TexScale:=ReadFloat3(Values,'TexScale',DefaultPlacementVector,3);
 TexRollAngle:=ReadSingle(Values,'TexRollAngle',0.0);
 Epsilon:=ReadSingle(Values,'Epsilon',0.0);
 TexRotateEnable:=ReadBoolean(Values,'TexRotateEnable',False);
 TexScaleEnable:=ReadBoolean(Values,'TexScaleEnable',False);
 TexOffsetEnable:=ReadBoolean(Values,'TexOffsetEnable',False);
 TexOffsetByRotate:=ReadBoolean(Values,'TexOffsetByRotate',False);
 LibMaterialName:=ReadText(Values,'LibMaterialName','');
 Name:=ReadText(Values,'Name','');
 SummerLibMaterialName:=ReadText(Values,'SummerLibMaterialName','');
 AutumnLibMaterialName:=ReadText(Values,'AutumnLibMaterialName','');
 WinterLibMaterialName:=ReadText(Values,'WinterLibMaterialName','');
 SpringLibMaterialName:=ReadText(Values,'SpringLibMaterialName','');
 Result:=True;end else Result:=False;
end;
end.
