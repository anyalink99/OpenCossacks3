unit SceneProfiles;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ProfileNative;
type
TRiverWidthColourView=class(TObject)
 MinWidth:Integer;
 MaxWidth:Integer;
 Color:Cardinal;
 procedure LoadFromValues(Values:TOpaqueValueMap);
end;
THillGeneratorProfileView=class(TObject)
 NativeGap004:array[0..7]of Byte;
 Name:AnsiString;
 HillPointsDensity:Single;
 MaxHillsHeight:Single;
 HillsHeightFactor:Single;
 GlobalMixFactor:Single;
 LocalMixFactor:Single;
 OffsetRadius:Single;
 SmoothLevel:Single;
 SmoothPasses:Integer;
 SmoothFactor:Single;
 MinHeight:Single;
 MaxHeight:Single;
 CriticalPointsDist:Single;
 procedure LoadFromValues(Values:TOpaqueValueMap);
end;
TRiverTurnTransitionView=class(TObject)
 Name:AnsiString;
 NativeGap008:array[0..3]of Byte;
 StartShift:Single;
 EndShift:Single;
 StartDepth:Single;
 EndDepth:Single;
 StartTurnShift:Single;
 EndTurnShift:Single;
 StartTurnDepth:Single;
 EndTurnDepth:Single;
 StartAngle:Single;
 EndAngle:Single;
 MaxRandomAngle:Single;
 Switch:Boolean;
 NativeGap039:array[0..2]of Byte;
 Frequency:Single;
 procedure LoadFromValues(Values:TOpaqueValueMap);
end;
TTerrainLocalParameterView=class(TObject)
 ItemName:AnsiString;
 NativeGap008:array[0..3]of Byte;
 MapFrequency:Single;
 BorderFrequency:Single;
 OnMap:Boolean;
 OnBorder:Boolean;
 function LoadFromValues(Values:TOpaqueValueMap):Boolean;
end;
TSoundCueView=class(TObject)
 NativeGap004:array[0..11]of Byte;
 SoundName:AnsiString;
 Delay:Single;
 Volume:Single;
 Frequency:Integer;
 procedure LoadFromValues(Values:TOpaqueValueMap);
end;
TPlateauPatternView=class(TObject)
 FileName:AnsiString;
 Pattern:AnsiString;
 NativeGap00C:array[0..3]of Byte;
 Green:Integer;
 PlateauHeight:Single;
 procedure LoadFromValues(Values:TOpaqueValueMap);
end;
TCastleLayoutFilesView=class(TObject)
 NativeGap004:array[0..7]of Byte;
 Name:AnsiString;
 CastleColorMap:AnsiString;
 DonjonColorMap:AnsiString;
 PatternList:AnsiString;
 CastleSchemeList:AnsiString;
 procedure LoadFromValues(Values:TOpaqueValueMap);
end;
TCastleVariationWeightView=class(TObject)
 NativeGap004:array[0..7]of Byte;
 Green:Integer;
 VariationName:AnsiString;
 NativeGap014:array[0..3]of Byte;
 Frequency:Single;
 procedure LoadFromValues(Values:TOpaqueValueMap);
end;
implementation
procedure TRiverWidthColourView.LoadFromValues(Values:TOpaqueValueMap);
var R,G,B:Integer;
begin
 if Values<>nil then begin
 MinWidth:=ReadInteger(Values,'MinWidth',MinWidth);
 MaxWidth:=ReadInteger(Values,'MaxWidth',MaxWidth);
 R:=ReadInteger(Values,'Color.Red',0);
 G:=ReadInteger(Values,'Color.Green',0);
 B:=ReadInteger(Values,'Color.Blue',0);
 Color:=R+G*256+B*65536;
 end;
end;
procedure THillGeneratorProfileView.LoadFromValues(Values:TOpaqueValueMap);
begin
 if Values<>nil then begin
 Name:=ReadText(Values,'Name',Name);
 HillPointsDensity:=ReadSingle(Values,'HillPointsDensity',0.0);
 MaxHillsHeight:=ReadSingle(Values,'MaxHillsHeight',0.0);
 HillsHeightFactor:=ReadSingle(Values,'HillsHeightFactor',0.0);
 GlobalMixFactor:=ReadSingle(Values,'GlobalMixFactor',0.0);
 LocalMixFactor:=ReadSingle(Values,'LocalMixFactor',0.0);
 OffsetRadius:=ReadSingle(Values,'OffsetRadius',0.0);
 SmoothLevel:=ReadSingle(Values,'SmoothLevel',0.0);
 SmoothPasses:=ReadInteger(Values,'SmoothPasses',0);
 SmoothFactor:=ReadSingle(Values,'SmoothFactor',SmoothFactor);
 MinHeight:=ReadSingle(Values,'MinHeight',0.0);
 MaxHeight:=ReadSingle(Values,'MaxHeight',0.0);
 CriticalPointsDist:=ReadSingle(Values,'CriticalPointsDist',CriticalPointsDist);
 end;
end;
procedure TRiverTurnTransitionView.LoadFromValues(Values:TOpaqueValueMap);
begin
 if Values<>nil then begin
 Name:=ReadText(Values,'Name',Name);
 StartShift:=ReadSingle(Values,'StartShift',StartShift);
 EndShift:=ReadSingle(Values,'EndShift',EndShift);
 StartDepth:=ReadSingle(Values,'StartDepth',StartDepth);
 EndDepth:=ReadSingle(Values,'EndDepth',EndDepth);
 StartTurnShift:=ReadSingle(Values,'StartTurnShift',StartTurnShift);
 EndTurnShift:=ReadSingle(Values,'EndTurnShift',EndTurnShift);
 StartTurnDepth:=ReadSingle(Values,'StartTurnDepth',StartTurnDepth);
 EndTurnDepth:=ReadSingle(Values,'EndTurnDepth',EndTurnDepth);
 StartAngle:=ReadSingle(Values,'StartAngle',StartAngle);
 EndAngle:=ReadSingle(Values,'EndAngle',EndAngle);
 MaxRandomAngle:=ReadSingle(Values,'MaxRandomAngle',MaxRandomAngle);
 Switch:=ReadBoolean(Values,'Switch',Switch);
 Frequency:=ReadSingle(Values,'Frequency',Frequency);
 end;
end;
function TTerrainLocalParameterView.LoadFromValues(Values:TOpaqueValueMap):Boolean;
begin
 if Values<>nil then begin
 ItemName:=ReadText(Values,'ItemName','');
 MapFrequency:=ReadSingle(Values,'MapFrequency',0.0);
 BorderFrequency:=ReadSingle(Values,'BorderFrequency',0.0);
 OnMap:=ReadBoolean(Values,'OnMap',False);
 OnBorder:=ReadBoolean(Values,'OnBorder',False);
 Result:=True;
 end else Result:=False;
end;
procedure TSoundCueView.LoadFromValues(Values:TOpaqueValueMap);
begin
 if Values<>nil then begin
 SoundName:=ReadText(Values,'SoundName','');
 Delay:=ReadSingle(Values,'Delay',0.0);
 Volume:=ReadSingle(Values,'Volume',0.0);
 Frequency:=ReadInteger(Values,'Frequency',0);
 end;
end;
procedure TPlateauPatternView.LoadFromValues(Values:TOpaqueValueMap);
begin
 if Values<>nil then begin
 FileName:=ReadText(Values,'FileName','');
 Pattern:=ReadText(Values,'Pattern','');
 Green:=ReadInteger(Values,'Green',0);
 PlateauHeight:=ReadSingle(Values,'PlateauHeight',0.0);
 end;
end;
procedure TCastleLayoutFilesView.LoadFromValues(Values:TOpaqueValueMap);
begin
 if Values<>nil then begin
 Name:=ReadText(Values,'Name',Name);
 CastleColorMap:=ReadText(Values,'CastleColorMap',CastleColorMap);
 DonjonColorMap:=ReadText(Values,'DonjonColorMap',DonjonColorMap);
 PatternList:=ReadText(Values,'PatternList',PatternList);
 CastleSchemeList:=ReadText(Values,'CastleSchemeList',CastleSchemeList);
 end;
end;
procedure TCastleVariationWeightView.LoadFromValues(Values:TOpaqueValueMap);
begin
 if Values<>nil then begin
 Green:=ReadInteger(Values,'Green',Green);
 VariationName:=ReadText(Values,'VariationName',VariationName);
 Frequency:=ReadSingle(Values,'Frequency',Frequency);
 end;
end;
end.
