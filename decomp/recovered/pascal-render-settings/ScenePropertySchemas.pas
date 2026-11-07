unit ScenePropertySchemas;
{$C-}{$R-}{$Q-}{$B-}
interface
uses PropertyNative;
type TRiverTransitionView=class(TObject)
 Name:AnsiString;
 NativeGap008:array[0..3]of Byte;
 StartShift:Single;
 EndShift:Single;
 StartDepth:Single;
 EndDepth:Single;
 NativeGap01C:array[0..15]of Byte;
 StartAngle:Single;
 EndAngle:Single;
 MaxRandomAngle:Single;
 Switch:Boolean;
 NativeGap039:array[0..6]of Byte;
 Scale:Single;
 StartRiverColor:Cardinal;
 EndRiverColor:Cardinal;
 procedure LoadFromValues(Values:TOpaqueValueMap);
end;
implementation
procedure TRiverTransitionView.LoadFromValues(Values:TOpaqueValueMap);
var R,G,B:Integer;
begin
 if Values<>nil then begin
  Name:=ReadText(Values,'Name',Name);
  StartShift:=ReadSingle(Values,'StartShift',StartShift);
  EndShift:=ReadSingle(Values,'EndShift',EndShift);
  StartDepth:=ReadSingle(Values,'StartDepth',StartDepth);
  EndDepth:=ReadSingle(Values,'EndDepth',EndDepth);
  StartAngle:=ReadSingle(Values,'StartAngle',StartAngle);
  EndAngle:=ReadSingle(Values,'EndAngle',EndAngle);
  MaxRandomAngle:=ReadSingle(Values,'MaxRandomAngle',MaxRandomAngle);
  Switch:=ReadBoolean(Values,'Switch',Switch);
  Scale:=ReadSingle(Values,'Scale',Scale);
  R:=ReadInteger(Values,'StartRiverColor.Red',0);
  G:=ReadInteger(Values,'StartRiverColor.Green',0);
  B:=ReadInteger(Values,'StartRiverColor.Blue',0);
  StartRiverColor:=R+G shl 8+B shl 16;
  R:=ReadInteger(Values,'EndRiverColor.Red',0);
  G:=ReadInteger(Values,'EndRiverColor.Green',0);
  B:=ReadInteger(Values,'EndRiverColor.Blue',0);
  EndRiverColor:=R+G shl 8+B shl 16;
 end;
end;
end.
