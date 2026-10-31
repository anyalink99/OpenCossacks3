unit C3StateHelpers;
interface
uses Classes,SysUtils,C3StateWire;
type
 TCompositeFlag=(cf0,cf1,cf2,cf3,cf4);TCompositeFlags=set of TCompositeFlag;
 TNotifyView=class
  Gap004:array[0..$5F]of Byte;Visible:Boolean;Gap065:array[0..$3A]of Byte;
  procedure V00;virtual;abstract;
  procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;
  procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;
  procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;
  procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;
  procedure V34;virtual;abstract;
  procedure SetVisible(Value:Boolean);virtual;abstract;
  procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;
  procedure V44;virtual;abstract;
  procedure V48;virtual;abstract;
  procedure V4C;virtual;abstract;
  procedure V50;virtual;abstract;
  procedure V54;virtual;abstract;
  procedure V58;virtual;abstract;
  procedure V5C;virtual;abstract;
  procedure V60;virtual;abstract;
  procedure V64;virtual;abstract;
  procedure V68;virtual;abstract;
  procedure V6C;virtual;abstract;
  procedure V70;virtual;abstract;
  procedure V74;virtual;abstract;
  procedure V78;virtual;abstract;
  procedure V7C;virtual;abstract;
  procedure V80;virtual;abstract;
  procedure V84;virtual;abstract;
  procedure V88;virtual;abstract;
  procedure V8C;virtual;abstract;
  procedure V90;virtual;abstract;
  procedure V94;virtual;abstract;
  procedure V98;virtual;abstract;
  procedure V9C;virtual;abstract;
  procedure Refresh;virtual;abstract;
  procedure VA4;virtual;abstract;
  procedure ProjectionChanged;virtual;abstract;
 end;
 TCompositeView=class(TNotifyView)
  F0A0:Integer;
  F0A4:Integer;
  F0A8:Integer;
  F0AC:Integer;
  F0B0:Single;
  F0B4:Integer;
  F0B8:Single;
  F0BC:Integer;
  F0C0:Integer;
  F0C4:Integer;
  Mode:Byte;Flags:TCompositeFlags;Pad0CA:Word;
  F0CC:Integer;
  F0D0:Integer;
  F0D4:Integer;
  F0D8:Integer;
  F0DC:Integer;
  F0E0:Integer;
  F0E4:Integer;
  F0E8:Integer;
  F0EC:Integer;
  F0F0:Integer;
  F0F4:Integer;
  F0F8:Integer;
  procedure SetB0(Value:Single);
  procedure SetB8(Value:Single);
  procedure SetFlags(Value:TCompositeFlags);
 end;
 TCameraView=class(TNotifyView)
  F0A0:Integer;
  F0A4:Integer;
  F0A8:Single;
  F0AC:Integer;
  FlagB0:Boolean;Pad0B1:array[0..2]of Byte;
  F0B4:Integer;
  F0B8:Integer;
  F0BC:Integer;
  F0C0:Integer;
  F0C4:Integer;
  F0C8:Integer;
  F0CC:Integer;
  F0D0:Integer;
  F0D4:Integer;
  F0D8:Integer;
  F0DC:Integer;
  F0E0:Integer;
  F0E4:Integer;
  F0E8:Integer;
  F0EC:Integer;
  F0F0:Integer;
 end;
 TProjectionView=class(TNotifyView)
  ValueA0,ValueA4:Single;
  procedure SetA4(Value:Single);procedure SetA0(Value:Single);
 end;
 TLightView=class
  Gap004:array[0..$A3]of Byte;Cutoff,Exponent,ConstantAttenuation,LinearAttenuation,QuadraticAttenuation:Single;Style:Byte;Gap0BD:array[0..14]of Byte;Shining:Byte;
  procedure SetStyle(Value:Byte);
  procedure SetCutoff(Value:Single);
  procedure SetExponent(Value:Single);
  procedure SetConstant(Value:Single);
  procedure SetLinear(Value:Single);
  procedure SetQuadratic(Value:Single);
  procedure SetShining(Value:Byte);
 end;
 TColorView=class
  Gap004:array[0..$13]of Byte;Values:array[0..3]of Single;
  procedure SetComponent(Index:Integer;Value:Single);
 end;
 TFogView=class
  NearValue,FarValue:Single;Color:TColorView;Gap010:Integer;Mode14,Mode18:Integer;
  procedure SetNear(Value:Single);procedure SetFar(Value:Single);
  procedure SetMode14(Value:Integer);procedure SetMode18(Value:Integer);
 end;
 TEnvironmentView=class
  Gap004:array[0..$B3]of Byte;Composite,Secondary:TNotifyView;
  function GetEnabled:Boolean;procedure SetEnabled(Value:Boolean);
 end;
 TFileView=class
  Gap004:array[0..$37]of Byte;Name:AnsiString;
  function FileName:AnsiString;
 end;
 TParserOwner=class
  Gap004:Integer;Parser:TObject;procedure ClearParser;
 end;
 TCountView=class
  Gap004:Integer;Count:Integer;
 end;
 TGlobalsView=class
  Gap004:array[0..7]of Byte;Items:TCountView;function Count:Integer;
 end;
 TWordPair=array[0..1]of SmallInt;
 TBytePair=array[0..1]of Byte;

function PackWords(A,B:SmallInt):Integer;

function UnpackWord(Value:Integer;Index:Integer):SmallInt;

function PackFlags(A,B:Byte):SmallInt;

function UnpackFlag(Value:SmallInt;Index:Integer):Byte;
function ClampScalar(Value,Minimum,Maximum:Single):Single;
procedure CompositeViewSetA0(Target:TCompositeView;const Value:Integer);
procedure CompositeViewSetAC(Target:TCompositeView;const Value:Integer);
procedure CompositeViewSetB4(Target:TCompositeView;const Value:Integer);
procedure CompositeViewSetC0(Target:TCompositeView;const Value:Integer);
procedure CompositeViewSetMode(Target:TCompositeView;Value:Byte);
procedure CameraViewSetA4(Target:TCameraView;const Value:Integer);
procedure CameraViewSetAC(Target:TCameraView;const Value:Integer);
procedure CameraViewSetB0(Target:TCameraView;Value:Boolean);
procedure CameraViewSetF0(Target:TCameraView;const Value:Integer);
implementation
procedure Boundary;begin raise Exception.Create('Retained native state helper boundary');end;
function ClampScalar(Value,Minimum,Maximum:Single):Single;
begin RequireFixture;if Value<Minimum then Result:=Minimum else if Value>Maximum then Result:=Maximum else Result:=Value;end;
procedure CompositeViewSetA0(Target:TCompositeView;const Value:Integer);begin Boundary;end;
procedure CompositeViewSetAC(Target:TCompositeView;const Value:Integer);begin Boundary;end;
procedure TCompositeView.SetB0(Value:Single);begin F0B0:=Value;Self.Refresh;end;
procedure CompositeViewSetB4(Target:TCompositeView;const Value:Integer);begin Boundary;end;
procedure TCompositeView.SetB8(Value:Single);begin F0B8:=Value;Self.Refresh;end;
procedure CompositeViewSetC0(Target:TCompositeView;const Value:Integer);begin Boundary;end;
procedure CompositeViewSetMode(Target:TCompositeView;Value:Byte);begin Boundary;end;
procedure TCompositeView.SetFlags(Value:TCompositeFlags);begin if Flags<>Value then begin Flags:=Value;Self.Refresh;end;end;
procedure CameraViewSetA4(Target:TCameraView;const Value:Integer);begin Boundary;end;
procedure CameraViewSetAC(Target:TCameraView;const Value:Integer);begin Boundary;end;
procedure CameraViewSetB0(Target:TCameraView;Value:Boolean);begin Boundary;end;
procedure CameraViewSetF0(Target:TCameraView;const Value:Integer);begin Boundary;end;
procedure TProjectionView.SetA4(Value:Single);begin if ValueA4<>Value then begin ValueA4:=Value;ProjectionChanged;end;end;
procedure TProjectionView.SetA0(Value:Single);begin if Value<=0 then Value:=1;if ValueA0<>Value then begin ValueA0:=Value;ProjectionChanged;end;end;
procedure TLightView.SetStyle(Value:Byte);begin if (Value<>Style) then Style:=Value;end;
procedure TLightView.SetCutoff(Value:Single);begin if (Cutoff<>Value) then Cutoff:=Value;end;
procedure TLightView.SetExponent(Value:Single);begin if (Exponent<>Value)and(((Value>=0)and(Value<=90))or(Value=180)) then Exponent:=Value;end;
procedure TLightView.SetConstant(Value:Single);begin if (ConstantAttenuation<>Value) then ConstantAttenuation:=Value;end;
procedure TLightView.SetLinear(Value:Single);begin if (LinearAttenuation<>Value) then LinearAttenuation:=Value;end;
procedure TLightView.SetQuadratic(Value:Single);begin if (QuadraticAttenuation<>Value) then QuadraticAttenuation:=Value;end;
procedure TLightView.SetShining(Value:Byte);begin if (Value<>Shining) then Shining:=Value;end;
procedure TColorView.SetComponent(Index:Integer;Value:Single);begin if Values[Index]<>Value then Values[Index]:=Value;end;
procedure TFogView.SetNear(Value:Single);begin NearValue:=ClampScalar(Value,-90,90);if NearValue>FarValue then FarValue:=NearValue;end;
procedure TFogView.SetFar(Value:Single);begin FarValue:=ClampScalar(Value,-90,90);if FarValue<NearValue then NearValue:=FarValue;end;
procedure TFogView.SetMode14(Value:Integer);begin if Value<3 then Mode14:=3 else Mode14:=Value;end;
procedure TFogView.SetMode18(Value:Integer);begin if Value<1 then Mode18:=1 else Mode18:=Value;end;
function TEnvironmentView.GetEnabled:Boolean;begin if Secondary<>nil then Result:=Secondary.Visible else Result:=False;end;
procedure TEnvironmentView.SetEnabled(Value:Boolean);begin if Secondary<>nil then Secondary.SetVisible(Value);if Composite<>nil then Composite.SetVisible(not Value);end;
function TFileView.FileName:AnsiString;begin Result:=Name;end;
procedure TParserOwner.ClearParser;begin Parser.Free;Parser:=nil;end;
function TGlobalsView.Count:Integer;begin if Items<>nil then Result:=Items.Count else Result:=0;end;

function PackWords(A,B:SmallInt):Integer;begin Boundary;end;
function UnpackWord(Value:Integer;Index:Integer):SmallInt;begin Result:=TWordPair(Value)[Index];end;

function PackFlags(A,B:Byte):SmallInt;begin Boundary;end;
function UnpackFlag(Value:SmallInt;Index:Integer):Byte;begin Result:=TBytePair(Value)[Index];end;
end.
