unit NamedSpatialProfiles64;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ReaderNative64;
type
 TNamedSpatialProfileView=class(TObject)
 NativeGap004:array[0..3]of Byte;
 Name:AnsiString;
 Speed:Single;
 Deceleration:Single;
 VSpeed:Single;
 VSpeedSign:Integer;
 VDeceleration:Single;
 Height:Single;
 HSign:Integer;
 NativeGap028:array[0..11]of Byte;
 DeltaTime:Single;
 ProgressDeltaTime:Single;
 Gravity:Single;
 EnergyLoss:Single;
 RotationSpeed:Single;
 Rotate:Boolean;
 Enabled:Boolean;
 FreeWhenDone:Boolean;
 procedure Reserved00;virtual;abstract;
 procedure Reserved04;virtual;abstract;
 procedure Reserved08;virtual;abstract;
 procedure SetNativeName(const Value:AnsiString);virtual;abstract;
 function LoadFromValues(Values:TOpaqueValueMap):Boolean;
 end;
implementation
function TNamedSpatialProfileView.LoadFromValues(Values:TOpaqueValueMap):Boolean;
begin
 Result:=False;
 if Values<>nil then begin
 SetNativeName(ReadText(Values,'Name',Name));
 Speed:=ReadSingle(Values,'Speed',Speed);
 Deceleration:=ReadSingle(Values,'Deceleration',Deceleration);
 VSpeed:=ReadSingle(Values,'VSpeed',VSpeed);
 VSpeedSign:=ReadInteger(Values,'VSpeedSign',VSpeedSign);
 VDeceleration:=ReadSingle(Values,'VDeceleration',VDeceleration);
 Height:=ReadSingle(Values,'Height',Height);
 HSign:=ReadInteger(Values,'HSign',HSign);
 ProgressDeltaTime:=ReadSingle(Values,'ProgressDeltaTime',ProgressDeltaTime);
 Gravity:=ReadSingle(Values,'Gravity',Gravity);
 EnergyLoss:=ReadSingle(Values,'EnergyLoss',EnergyLoss);
 RotationSpeed:=ReadSingle(Values,'RotationSpeed',RotationSpeed);
 Rotate:=ReadBoolean(Values,'Rotate',Rotate);
 Enabled:=ReadBoolean(Values,'Enabled',Enabled);
 FreeWhenDone:=ReadBoolean(Values,'FreeWhenDone',FreeWhenDone);
 DeltaTime:=ReadSingle(Values,'DeltaTime',DeltaTime);
 Result:=True;
 end;
end;
end.
