unit CompactProfiles64;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ReaderNative64;
type
TShaderDistanceProfileView=class(TObject)
 ShaderID:Integer;
 ShaderIDNoBones:Integer;
 ShaderIDIM:Integer;
 MatDisableInIMMode:Boolean;
 NoRenderInIMMode:Boolean;
 procedure LoadFromValues(Values:TOpaqueValueMap);
 procedure SetMinDist(Value:Single);
 procedure SetMaxDist(Value:Single);
 procedure SetMinDistIM(Value:Single);
 procedure SetMaxDistIM(Value:Single);
end;
TParticleTraceProfileView=class(TObject)
 Color:TFloat4;
 LifeTime:Single;
 MatTileLength:Single;
 TraceSize:Single;
 WaveLength:Single;
 Amplitude:Single;
 ScaleRotation:Single;
 Rotation:Single;
 function LoadFromValues(Values:TOpaqueValueMap):Boolean;
end;
TJointLimitProfileView=class(TObject)
 Position:TFloat3;
 NativeGap010:array[0..11]of Byte;
 Min:Single;
 Max:Single;
 Stiffness:Single;
 function LoadFromValues(Values:TOpaqueValueMap):Boolean;
end;
TNamedExtentProfileView=class(TObject)
 Name:AnsiString;
 Width:Single;
 Height:Single;
 Position:TFloat3;
 function LoadFromValues(Values:TOpaqueValueMap):Boolean;
end;
var NativeTraceDefaultColour:TFloat4;
implementation
uses SysUtils;
procedure TShaderDistanceProfileView.SetMinDist(Value:Single);begin raise Exception.Create('Retained native render-distance setter');end;
procedure TShaderDistanceProfileView.SetMaxDist(Value:Single);begin raise Exception.Create('Retained native render-distance setter');end;
procedure TShaderDistanceProfileView.SetMinDistIM(Value:Single);begin raise Exception.Create('Retained native render-distance setter');end;
procedure TShaderDistanceProfileView.SetMaxDistIM(Value:Single);begin raise Exception.Create('Retained native render-distance setter');end;
procedure TShaderDistanceProfileView.LoadFromValues(Values:TOpaqueValueMap);
begin
 if Values<>nil then begin
 ShaderID:=ReadInteger(Values,'ShaderID',4294967295);
 ShaderIDNoBones:=ReadInteger(Values,'ShaderIDNoBones',4294967295);
 ShaderIDIM:=ReadInteger(Values,'ShaderIDIM',4294967294);
 MatDisableInIMMode:=ReadBoolean(Values,'MatDisableInIMMode',False);
 NoRenderInIMMode:=ReadBoolean(Values,'NoRenderInIMMode',False);
 SetMinDist(ReadSingle(Values,'MinDist',0.0));
 SetMaxDist(ReadSingle(Values,'MaxDist',0.0));
 SetMinDistIM(ReadSingle(Values,'MinDistIM',0.0));
 SetMaxDistIM(ReadSingle(Values,'MaxDistIM',0.0));
 end;
end;
function TParticleTraceProfileView.LoadFromValues(Values:TOpaqueValueMap):Boolean;
begin
 Result:=False;
 if Values<>nil then begin
 Color:=ReadVector4(Values,'Color',NativeTraceDefaultColour,4);
 LifeTime:=ReadSingle(Values,'LifeTime',1.0);
 MatTileLength:=ReadSingle(Values,'MatTileLength',1.0);
 TraceSize:=ReadSingle(Values,'TraceSize',0.5);
 WaveLength:=ReadSingle(Values,'WaveLength',0.0);
 Amplitude:=ReadSingle(Values,'Amplitude',0.0);
 ScaleRotation:=ReadSingle(Values,'ScaleRotation',0.0);
 Rotation:=ReadSingle(Values,'Rotation',0.0);
 Result:=True;
 end;
end;
function TJointLimitProfileView.LoadFromValues(Values:TOpaqueValueMap):Boolean;
begin
 Result:=False;
 if Values<>nil then begin
 Position:=ReadFloat3(Values,'Position',Position,3);
 Min:=ReadSingle(Values,'Min',Min);
 Max:=ReadSingle(Values,'Max',Max);
 Stiffness:=ReadSingle(Values,'Stiffness',Stiffness);
 Result:=True;
 end;
end;
function TNamedExtentProfileView.LoadFromValues(Values:TOpaqueValueMap):Boolean;
begin
 if Values<>nil then begin
 Name:=ReadText(Values,'Name',Name);
 Width:=ReadSingle(Values,'Width',Width);
 Height:=ReadSingle(Values,'Height',Height);
 Position:=ReadFloat3(Values,'Position',NativeExtentDefaultPosition,3);
 Result:=True;
 end else Result:=False;
end;
end.
