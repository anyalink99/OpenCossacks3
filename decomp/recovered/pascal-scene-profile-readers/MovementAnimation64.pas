unit MovementAnimation64;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ReaderNative64;
type TMovementAnimationProfileView=class(TObject)
 NativeGap004:array[0..7]of Byte;
 MoveStep:Single;
 TurnRadius:Single;
 IntervalMin:Single;
 IntervalMax:Single;
 AccelStart:Single;
 AccelStop:Single;
 MaxTurnAngle:Single;
 NativeGap028:array[0..3]of Byte;
 AnimCycle:AnsiString;
 NativeGap030:array[0..3]of Byte;
 AnimStart:AnsiString;
 NativeGap038:array[0..3]of Byte;
 AnimStop:AnsiString;
 NativeGap040:array[0..3]of Byte;
 AnimInc:AnsiString;
 NativeGap048:array[0..3]of Byte;
 AnimDec:AnsiString;
 NativeGap050:array[0..3]of Byte;
 AnimTLeft:AnsiString;
 NativeGap058:array[0..3]of Byte;
 AnimTRight:AnsiString;
 procedure LoadFromValues(Values:TOpaqueValueMap);
 procedure SetAnimCycle(const Value:AnsiString);
 procedure SetAnimStart(const Value:AnsiString);
 procedure SetAnimStop(const Value:AnsiString);
 procedure SetAnimInc(const Value:AnsiString);
 procedure SetAnimDec(const Value:AnsiString);
 procedure SetAnimTLeft(const Value:AnsiString);
 procedure SetAnimTRight(const Value:AnsiString);
 end;
implementation
uses SysUtils;
procedure TMovementAnimationProfileView.SetAnimCycle(const Value:AnsiString);begin raise Exception.Create('Retained native animation setter');end;
procedure TMovementAnimationProfileView.SetAnimStart(const Value:AnsiString);begin raise Exception.Create('Retained native animation setter');end;
procedure TMovementAnimationProfileView.SetAnimStop(const Value:AnsiString);begin raise Exception.Create('Retained native animation setter');end;
procedure TMovementAnimationProfileView.SetAnimInc(const Value:AnsiString);begin raise Exception.Create('Retained native animation setter');end;
procedure TMovementAnimationProfileView.SetAnimDec(const Value:AnsiString);begin raise Exception.Create('Retained native animation setter');end;
procedure TMovementAnimationProfileView.SetAnimTLeft(const Value:AnsiString);begin raise Exception.Create('Retained native animation setter');end;
procedure TMovementAnimationProfileView.SetAnimTRight(const Value:AnsiString);begin raise Exception.Create('Retained native animation setter');end;
procedure TMovementAnimationProfileView.LoadFromValues(Values:TOpaqueValueMap);
begin
 if Values<>nil then begin
 MoveStep:=ReadSingle(Values,'MoveStep',MoveStep);
 TurnRadius:=ReadSingle(Values,'TurnRadius',TurnRadius);
 IntervalMin:=ReadSingle(Values,'IntervalMin',IntervalMin);
 IntervalMax:=ReadSingle(Values,'IntervalMax',IntervalMax);
 AccelStart:=ReadSingle(Values,'AccelStart',AccelStart);
 AccelStop:=ReadSingle(Values,'AccelStop',AccelStop);
 MaxTurnAngle:=ReadSingle(Values,'MaxTurnAngle',MaxTurnAngle);
 SetAnimCycle(ReadText(Values,'AnimCycle',AnimCycle));
 SetAnimStart(ReadText(Values,'AnimStart',AnimStart));
 SetAnimStop(ReadText(Values,'AnimStop',AnimStop));
 SetAnimInc(ReadText(Values,'AnimInc',AnimInc));
 SetAnimDec(ReadText(Values,'AnimDec',AnimDec));
 SetAnimTLeft(ReadText(Values,'AnimTLeft',AnimTLeft));
 SetAnimTRight(ReadText(Values,'AnimTRight',AnimTRight));
 end;
end;
end.
