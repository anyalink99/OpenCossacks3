unit C3EnvironmentState;
interface
uses Classes, SysUtils, DateUtils, C3MapState;
type
 TEnvironmentClock=class
  Gap004:Integer;
  DateTime:TDateTime;
  Gap010:Integer;
  Rate,Scale:Single;
  Paused:Boolean;
  function Year:Word;function Month:Word;function Day:Word;
  function Hour:Word;function Minute:Word;function Second:Word;
  procedure SetYear(Value:Word);procedure SetMonth(Value:Word);procedure SetDay(Value:Word);
  procedure SetHour(Value:Word);procedure SetMinute(Value:Word);procedure SetSecond(Value:Word);
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TEnvironmentPart=class
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TVector4=array[0..3]of Single;
 PVector4=^TVector4;
 TColorView=class
  Gap004:array[0..19]of Byte;
  Vector:TVector4;
  procedure SetComponent(Index:Integer;Value:Single);
 end;
 TMaterialView=class
  Gap004:array[0..55]of Byte;
  FileName:AnsiString;
  procedure SetFileName(const Value:AnsiString);
 end;
 TFogView=class
  NearValue,FarValue:Single;
  Color:TColorView;
  Gap010:Integer;
  Mode14,Mode18:Integer;
  procedure SetNear(Value:Single);procedure SetFar(Value:Single);
  procedure SetMode14(Value:Integer);procedure SetMode18(Value:Integer);
 end;
 TSkyPayload=class
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TSkyPart=class(TEnvironmentPart)
  Gap004:array[0..$9B]of Byte;
  Material:TMaterialView;
  Gap0A4:array[0..11]of Byte;
  FlagB0,FlagB1:Boolean;
  Pad0B2:Word;
  First,Second:TFogView;
  Gap0BC:array[0..7]of Byte;
  Payload:TSkyPayload;
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TAirPart=class(TEnvironmentPart)
  Enabled:Boolean;
  Pad005:array[0..2]of Byte;
  Clock:TEnvironmentClock;
  Weather,WeatherTarget,WeatherInterval,Word12,Word14:Word;
  Flag16:Boolean;Pad017:Byte;
  Wind,WindTarget:TVector4;
  WindInterval:Word;Flag3A:Boolean;Pad03B:Byte;
  Name:AnsiString;
  WeatherStart:Word;Pad042:Word;WeatherTime:Integer;
  WindStart:TVector4;WindTime:Integer;
  procedure SetWeather(Value:Word);procedure SetWeatherTarget(Value:Word);
  procedure SetWeatherInterval(Value:Word);
  procedure SetFlag16(Value:Boolean);procedure SetWord12(Value:Word);procedure SetWord14(Value:Word);
  procedure SetWind(const Value:TVector4);procedure SetWindTarget(const Value:TVector4);
  procedure SetWindInterval(Value:Word);procedure SetFlag3A(Value:Boolean);
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TCoordinatesView=class
  Gap004:array[0..23]of Byte;
  Vector:TVector4;
  procedure SetComponent(Index:Integer;Value:Single);
  procedure Assign(Value:PVector4);
 end;
 TNativeNode=class
  Gap004:Integer;
  NodeName:AnsiString;
  Gap00C:array[0..55]of Byte;
  Position:TCoordinatesView;
  Gap048:array[0..27]of Byte;
  Visible:Boolean;
  Gap065:array[0..58]of Byte;
  procedure V00;virtual;abstract;
  procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  procedure V14;virtual;abstract;
  procedure SetName(const Value:AnsiString);virtual;abstract;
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
  function CreateChild(AClass:TClass):TObject;virtual;abstract;
  function ChildCount:Integer;function Child(Index:Integer):TNativeNode;
 end;
 TCloudItem=class(TNativeNode)
  Material:TMaterialView;
  Gap0A4:Integer;
  Active:Boolean;Pad0A9:array[0..2]of Byte;
  HDispersion,BillboardFactor,AlphaLerpDistance,SpeedFactor,ValueBC,ValueC0:Single;
  procedure SetActive(Value:Boolean);
  procedure SetHDispersion(Value:Single);procedure SetBillboardFactor(Value:Single);
  procedure SetAlphaLerpDistance(Value:Single);procedure SetSpeedFactor(Value:Single);
  procedure SetScale(Value:Single);function GetScale:Single;
  procedure Reset;procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TCloudsPart=class(TNativeNode)
  Enabled:Boolean;Pad0A1:array[0..2]of Byte;
  ValueA4,ValueA8,ValueAC,ValueB0:Single;
  Gap0B4:array[0..43]of Byte;
  ValueE0:Double;
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TLightView=class(TNativeNode)
  Gap0A0:Integer;
  Direction:TCoordinatesView;
  Cutoff,Exponent,ConstantAttenuation,LinearAttenuation,QuadraticAttenuation:Single;
  Style:Byte;Pad0BD:array[0..2]of Byte;
  Ambient,Diffuse,Specular:TColorView;
  Shining:Boolean;Pad0CD:array[0..2]of Byte;
  procedure SetConstant(Value:Single);procedure SetLinear(Value:Single);procedure SetQuadratic(Value:Single);
  procedure SetShining(Value:Boolean);procedure SetStyle(Value:Byte);
  procedure SetExponent(Value:Single);procedure SetCutoff(Value:Single);
 end;
 TLightList=class
  Gap004:Integer;
  Data:Pointer;
  Count:Integer;
  function Item(Index:Integer):TLightView;
 end;
 TLightOwner=class
  Gap004:array[0..$33]of Byte;
  Factory:TNativeNode;
  Gap03C,Gap040:Integer;
  Slots:TLightList;
 end;
 TLightsPart=class(TEnvironmentPart)
  Owner:TLightOwner;
  function Add:TLightView;function Item(Index:Integer):TLightView;
  procedure Clear;function Count:Integer;
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TCameraParameters=class
  Gap004:array[0..$5F]of Byte;
  Enabled:Boolean;
  Gap065:array[0..$3E]of Byte;
  ValueA4:Cardinal;
  Gap0A8:Integer;
  ValueAC:Cardinal;
  FlagB0:Boolean;
  Gap0B1:array[0..$3E]of Byte;
  ValueF0:Cardinal;
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;procedure V34;virtual;abstract;
  procedure SetEnabled(Value:Boolean);virtual;abstract;
  procedure SetA4(Value:Cardinal);procedure SetAC(Value:Cardinal);
  procedure SetF0(Value:Cardinal);procedure SetB0(Value:Boolean);
 end;
 TEnvironmentState=class
  Gap004:array[0..$57]of Byte;
  Updates:TUpdateView;
  Gap060:array[0..$3F]of Byte;
  FlagA0,FlagA1:Boolean;
  Gap0A2:Word;
  Clock:TEnvironmentClock;
  Gap0A8:Integer;
  Sky:TSkyPart;Air:TAirPart;Clouds:TCloudsPart;
  Composite:TObject;
  Gap0BC:Integer;
  Camera:TCameraParameters;
  Lights:TLightsPart;
  Gap0C8,Gap0CC:Integer;
  WordD0,WordD2:Word;
  ValueD4,ValueD8,ValueDC:Cardinal;
  WordE0,WordE2:Word;
  ValueE4,ValueE8,ValueEC:Cardinal;
  Gap0F0:Integer;
  LensFile:AnsiString;
  procedure Load(Stream:TStream);procedure Save(Stream:TStream);
  procedure LoadComposite(Stream:TStream);procedure SaveComposite(Stream:TStream);
  procedure LoadCamera(Stream:TStream);procedure SaveCamera(Stream:TStream);
  procedure SetLensFile(const Name:AnsiString);
 end;
type
 TEnvironmentReadStringFixture=function(Stream:TStream):AnsiString;
 TEnvironmentWriteStringFixture=procedure(Stream:TStream;const Value:AnsiString);
 TSkyPayloadFixture=procedure(Payload:TSkyPayload;Stream:TStream;Reading:Boolean);
 TLightItemFixture=function(Owner:TLightsPart;Index:Integer):TLightView;
var EnvironmentFixtureModels:Boolean;
 EnvironmentReadStringFixture:TEnvironmentReadStringFixture;
 EnvironmentWriteStringFixture:TEnvironmentWriteStringFixture;
 LightItemFixture:TLightItemFixture;
 SkyPayloadFixture:TSkyPayloadFixture;
 NativeLightClass:TClass;
 DefaultCloudPosition:PVector4;
 DefaultCloudBlend:Byte;
function ReadString(Stream:TStream):AnsiString;
procedure WriteString(Stream:TStream;const Value:AnsiString);
implementation
procedure Boundary;begin raise Exception.Create('Retained native environment boundary');end;
function ReadString(Stream:TStream):AnsiString;
begin if Assigned(EnvironmentReadStringFixture)then Result:=EnvironmentReadStringFixture(Stream)else begin Boundary;Result:='';end;end;
procedure WriteString(Stream:TStream;const Value:AnsiString);
begin if Assigned(EnvironmentWriteStringFixture)then EnvironmentWriteStringFixture(Stream,Value)else Boundary;end;
procedure TEnvironmentPart.Load(Stream:TStream);begin Boundary;end;
procedure TEnvironmentPart.Save(Stream:TStream);begin Boundary;end;
procedure TCameraParameters.SetA4(Value:Cardinal);begin Boundary;end;
procedure TCameraParameters.SetAC(Value:Cardinal);begin Boundary;end;
procedure TCameraParameters.SetF0(Value:Cardinal);begin Boundary;end;
procedure TCameraParameters.SetB0(Value:Boolean);begin Boundary;end;
procedure TEnvironmentState.LoadComposite(Stream:TStream);begin Boundary;end;
procedure TEnvironmentState.SaveComposite(Stream:TStream);begin Boundary;end;
procedure TEnvironmentState.SetLensFile(const Name:AnsiString);begin if not EnvironmentFixtureModels then Boundary;LensFile:=Name;end;








procedure TColorView.SetComponent(Index:Integer;Value:Single);begin if not EnvironmentFixtureModels then Boundary;Vector[Index]:=Value;end;
procedure TMaterialView.SetFileName(const Value:AnsiString);begin if not EnvironmentFixtureModels then Boundary;FileName:=Value;end;
procedure TFogView.SetNear(Value:Single);begin if not EnvironmentFixtureModels then Boundary;NearValue:=Value;end;
procedure TFogView.SetFar(Value:Single);begin if not EnvironmentFixtureModels then Boundary;FarValue:=Value;end;
procedure TFogView.SetMode14(Value:Integer);begin if not EnvironmentFixtureModels then Boundary;Mode14:=Value;end;
procedure TFogView.SetMode18(Value:Integer);begin if not EnvironmentFixtureModels then Boundary;Mode18:=Value;end;
procedure TSkyPayload.Load(Stream:TStream);begin if Assigned(SkyPayloadFixture)then SkyPayloadFixture(Self,Stream,True)else Boundary;end;
procedure TSkyPayload.Save(Stream:TStream);begin if Assigned(SkyPayloadFixture)then SkyPayloadFixture(Self,Stream,False)else Boundary;end;
procedure TSkyPart.Load(Stream:TStream);
var Flag:Boolean;Scalar:Single;Mode:Integer;
begin
 if Stream<>nil then begin
  Stream.Read(Flag,1);FlagB0:=Flag;Stream.Read(Flag,1);FlagB1:=Flag;
  Stream.Read(Scalar,4);First.SetNear(Scalar);
  Stream.Read(Scalar,4);First.SetFar(Scalar);
  Stream.Read(Scalar,4);First.Color.SetComponent(0,Scalar);
  Stream.Read(Scalar,4);First.Color.SetComponent(1,Scalar);
  Stream.Read(Scalar,4);First.Color.SetComponent(2,Scalar);
  Stream.Read(Mode,4);First.SetMode14(Mode);
  Stream.Read(Mode,4);First.SetMode18(Mode);
  Stream.Read(Scalar,4);Second.SetNear(Scalar);
  Stream.Read(Scalar,4);Second.SetFar(Scalar);
  Stream.Read(Scalar,4);Second.Color.SetComponent(0,Scalar);
  Stream.Read(Scalar,4);Second.Color.SetComponent(1,Scalar);
  Stream.Read(Scalar,4);Second.Color.SetComponent(2,Scalar);
  Stream.Read(Mode,4);Second.SetMode14(Mode);
  Stream.Read(Mode,4);Second.SetMode18(Mode);
  Payload.Load(Stream);Material.SetFileName(ReadString(Stream));
 end;
end;
procedure TSkyPart.Save(Stream:TStream);
var Flag:Boolean;Scalar:Single;Mode:Integer;Name:AnsiString;
begin
 if Stream<>nil then begin
  Flag:=FlagB0;Stream.Write(Flag,1);Flag:=FlagB1;Stream.Write(Flag,1);
  Scalar:=First.NearValue;Stream.Write(Scalar,4);
  Scalar:=First.FarValue;Stream.Write(Scalar,4);
  Scalar:=First.Color.Vector[0];Stream.Write(Scalar,4);
  Scalar:=First.Color.Vector[1];Stream.Write(Scalar,4);
  Scalar:=First.Color.Vector[2];Stream.Write(Scalar,4);
  Mode:=First.Mode14;Stream.Write(Mode,4);
  Mode:=First.Mode18;Stream.Write(Mode,4);
  Scalar:=Second.NearValue;Stream.Write(Scalar,4);
  Scalar:=Second.FarValue;Stream.Write(Scalar,4);
  Scalar:=Second.Color.Vector[0];Stream.Write(Scalar,4);
  Scalar:=Second.Color.Vector[1];Stream.Write(Scalar,4);
  Scalar:=Second.Color.Vector[2];Stream.Write(Scalar,4);
  Mode:=Second.Mode14;Stream.Write(Mode,4);
  Mode:=Second.Mode18;Stream.Write(Mode,4);
  Payload.Save(Stream);Name:=Material.FileName;WriteString(Stream,Name);
 end;
end;
function ClampInteger(Value,Minimum,Maximum:Integer):Integer;begin if not EnvironmentFixtureModels then Boundary;if Value<Minimum then Result:=Minimum else if Value>Maximum then Result:=Maximum else Result:=Value;end;
function RoundScalar(Value:Single):Integer;begin if not EnvironmentFixtureModels then Boundary;Result:=Round(Value);end;
procedure TAirPart.SetFlag16(Value:Boolean);begin Flag16:=Value;end;
procedure TAirPart.SetWord12(Value:Word);begin Word12:=Value;end;
procedure TAirPart.SetWord14(Value:Word);begin Word14:=Value;end;
procedure TAirPart.SetFlag3A(Value:Boolean);begin Flag3A:=Value;end;
procedure TAirPart.SetWeather(Value:Word);begin Weather:=RoundScalar(ClampInteger(Value,0,99));end;
procedure TAirPart.SetWeatherTarget(Value:Word);
begin
 WeatherTarget:=RoundScalar(ClampInteger(Value,0,99));WeatherStart:=Weather;
 if Clock<>nil then WeatherTime:=Clock.Second+Clock.Minute*60+Clock.Hour*60*60+Clock.Day*60*60*24
 else WeatherTime:=0;
end;
procedure TAirPart.SetWeatherInterval(Value:Word);
begin
 WeatherInterval:=Value;WeatherStart:=Weather;
 if Clock<>nil then begin
  WeatherTime:=Clock.Second+Clock.Minute*60+Clock.Hour*60*60+Clock.Day*60*60*24;Exit;
 end;
 WeatherTime:=0;
end;
procedure TAirPart.SetWind(const Value:TVector4);begin Wind:=Value;end;
procedure TAirPart.SetWindTarget(const Value:TVector4);
begin
 WindTarget:=Value;WindStart:=Wind;
 if Clock<>nil then WindTime:=Clock.Second+Clock.Minute*60+Clock.Hour*60*60+Clock.Day*60*60*24
 else WindTime:=0;
end;
procedure TAirPart.SetWindInterval(Value:Word);
begin
 WindInterval:=Value;WindStart:=Wind;
 if Clock<>nil then WindTime:=Clock.Second+Clock.Minute*60+Clock.Hour*60*60+Clock.Day*60*60*24
 else WindTime:=0;
end;
procedure TAirPart.Load(Stream:TStream);
var Flag:Boolean;Scalar:Single;Value:Word;Vector:TVector4;
begin
 if Stream<>nil then begin
  Stream.Read(Flag,1);Enabled:=Flag;
  Stream.Read(Value,2);SetWeather(Value);Stream.Read(Value,2);SetWeatherTarget(Value);
  Stream.Read(Value,2);SetWeatherInterval(Value);Stream.Read(Flag,1);SetFlag16(Flag);
  Stream.Read(Value,2);SetWord12(Value);Stream.Read(Value,2);SetWord14(Value);
  Stream.Read(WeatherStart,2);Stream.Read(WeatherTime,4);
  Stream.Read(Scalar,4);Vector[0]:=Scalar;
  Stream.Read(Scalar,4);Vector[1]:=Scalar;
  Stream.Read(Scalar,4);Vector[2]:=Scalar;
  Stream.Read(Scalar,4);Vector[3]:=Scalar;
  SetWind(Vector);
  Stream.Read(Scalar,4);Vector[0]:=Scalar;
  Stream.Read(Scalar,4);Vector[1]:=Scalar;
  Stream.Read(Scalar,4);Vector[2]:=Scalar;
  Stream.Read(Scalar,4);Vector[3]:=Scalar;
  SetWindTarget(Vector);
  Stream.Read(Value,2);SetWindInterval(Value);Stream.Read(Flag,1);SetFlag3A(Flag);
  Stream.Read(Scalar,4);Vector[0]:=Scalar;
  Stream.Read(Scalar,4);Vector[1]:=Scalar;
  Stream.Read(Scalar,4);Vector[2]:=Scalar;
  Stream.Read(Scalar,4);Vector[3]:=Scalar;
  WindStart:=Vector;Stream.Read(WindTime,4);Name:=ReadString(Stream);
 end;
end;
procedure TAirPart.Save(Stream:TStream);
var Flag:Boolean;Scalar:Single;Value:Word;
begin
 if Stream<>nil then begin
  Flag:=Enabled;Stream.Write(Flag,1);
  Value:=Weather;Stream.Write(Value,2);Value:=WeatherTarget;Stream.Write(Value,2);Value:=WeatherInterval;Stream.Write(Value,2);
  Flag:=Flag16;Stream.Write(Flag,1);Value:=Word12;Stream.Write(Value,2);Value:=Word14;Stream.Write(Value,2);
  Stream.Write(WeatherStart,2);Stream.Write(WeatherTime,4);
  Scalar:=Wind[0];Stream.Write(Scalar,4);
  Scalar:=Wind[1];Stream.Write(Scalar,4);
  Scalar:=Wind[2];Stream.Write(Scalar,4);
  Scalar:=Wind[3];Stream.Write(Scalar,4);
  Scalar:=WindTarget[0];Stream.Write(Scalar,4);
  Scalar:=WindTarget[1];Stream.Write(Scalar,4);
  Scalar:=WindTarget[2];Stream.Write(Scalar,4);
  Scalar:=WindTarget[3];Stream.Write(Scalar,4);
  Value:=WindInterval;Stream.Write(Value,2);Flag:=Flag3A;Stream.Write(Flag,1);
  Scalar:=WindStart[0];Stream.Write(Scalar,4);
  Scalar:=WindStart[1];Stream.Write(Scalar,4);
  Scalar:=WindStart[2];Stream.Write(Scalar,4);
  Scalar:=WindStart[3];Stream.Write(Scalar,4);
  Stream.Write(WindTime,4);WriteString(Stream,Name);
 end;
end;
procedure TCoordinatesView.SetComponent(Index:Integer;Value:Single);begin Boundary;end;
procedure TCoordinatesView.Assign(Value:PVector4);begin Boundary;end;
function TNativeNode.ChildCount:Integer;begin Boundary;Result:=0;end;
function TNativeNode.Child(Index:Integer):TNativeNode;begin Boundary;Result:=nil;end;
procedure TCloudItem.SetActive(Value:Boolean);begin Active:=Value;end;
procedure TCloudItem.SetHDispersion(Value:Single);begin HDispersion:=Value;end;
procedure TCloudItem.SetBillboardFactor(Value:Single);begin BillboardFactor:=Value;end;
procedure TCloudItem.SetAlphaLerpDistance(Value:Single);begin AlphaLerpDistance:=Value;end;
procedure TCloudItem.SetSpeedFactor(Value:Single);begin SpeedFactor:=Value;end;
procedure TCloudItem.SetScale(Value:Single);begin Boundary;end;
function TCloudItem.GetScale:Single;begin Boundary;Result:=0;end;
procedure SetTextureMode(Material:TMaterialView;Value:Byte);begin Boundary;end;
procedure SetBlendMode(Material:TMaterialView;Value:Byte);begin Boundary;end;
procedure TCloudItem.Reset;
begin
 SetVisible(False);SetActive(False);SetHDispersion(0);SetBillboardFactor(5);
 SetAlphaLerpDistance(100);SetSpeedFactor(1);ValueC0:=4;ValueBC:=4;
 Position.Assign(DefaultCloudPosition);SetTextureMode(Material,2);SetBlendMode(Material,DefaultCloudBlend);
end;
procedure TCloudItem.Load(Stream:TStream);
var Value:Single;Flag:Boolean;
begin
 if Stream<>nil then begin
  Stream.Read(Flag,1);SetVisible(Flag);Stream.Read(Flag,1);SetActive(Flag);
  Stream.Read(Value,4);SetHDispersion(Value);
  Stream.Read(Value,4);SetBillboardFactor(Value);
  Stream.Read(Value,4);SetAlphaLerpDistance(Value);
  Stream.Read(Value,4);SetSpeedFactor(Value);
  Stream.Read(Value,4);ValueBC:=Value;
  Stream.Read(Value,4);ValueC0:=Value;
  Stream.Read(Value,4);SetScale(Value);
  Stream.Read(Value,4);Position.SetComponent(0,Value);
  Stream.Read(Value,4);Position.SetComponent(1,Value);
  Stream.Read(Value,4);Position.SetComponent(2,Value);
  Stream.Read(Value,4);Position.SetComponent(3,Value);
  Material.SetFileName(ReadString(Stream));
 end;
end;
procedure TCloudItem.Save(Stream:TStream);
var Value:Single;Flag:Boolean;
begin
 if Stream<>nil then begin
  Flag:=Visible;Stream.Write(Flag,1);Flag:=Active;Stream.Write(Flag,1);
  Value:=HDispersion;Stream.Write(Value,4);
  Value:=BillboardFactor;Stream.Write(Value,4);
  Value:=AlphaLerpDistance;Stream.Write(Value,4);
  Value:=SpeedFactor;Stream.Write(Value,4);
  Value:=ValueBC;Stream.Write(Value,4);
  Value:=ValueC0;Stream.Write(Value,4);
  Value:=GetScale;Stream.Write(Value,4);
  Value:=Position.Vector[0];Stream.Write(Value,4);
  Value:=Position.Vector[1];Stream.Write(Value,4);
  Value:=Position.Vector[2];Stream.Write(Value,4);
  Value:=Position.Vector[3];Stream.Write(Value,4);
  WriteString(Stream,Material.FileName);
 end;
end;
procedure TCloudsPart.Load(Stream:TStream);
var Flag:Boolean;Value:Single;N,I:Integer;
begin
 if Stream<>nil then begin
  Stream.Read(Flag,1);SetVisible(Flag);Stream.Read(Flag,1);Enabled:=Flag;
  Stream.Read(Value,4);ValueA4:=Value;
  Stream.Read(Value,4);ValueA8:=Value;
  Stream.Read(Value,4);ValueAC:=Value;
  Stream.Read(Value,4);ValueB0:=Value;
  Stream.Read(N,4);ValueE0:=0;
  for I:=0 to ChildCount-1 do if Child(I)is TCloudItem then TCloudItem(Child(I)).Reset;
  for I:=0 to N-1 do if Child(I mod ChildCount)is TCloudItem then TCloudItem(Child(I mod ChildCount)).Load(Stream);
 end;
end;
procedure TCloudsPart.Save(Stream:TStream);
var Flag:Boolean;Value:Single;N,I:Integer;
begin
 if Stream<>nil then begin
  Flag:=Visible;Stream.Write(Flag,1);Flag:=Enabled;Stream.Write(Flag,1);
  Value:=ValueA4;Stream.Write(Value,4);
  Value:=ValueA8;Stream.Write(Value,4);
  Value:=ValueAC;Stream.Write(Value,4);
  Value:=ValueB0;Stream.Write(Value,4);
  N:=0;
  for I:=0 to ChildCount-1 do
   if Child(I)is TCloudItem then if TCloudItem(Child(I)).Active then Inc(N);
  Stream.Write(N,4);
  for I:=0 to ChildCount-1 do
   if Child(I)is TCloudItem then if TCloudItem(Child(I)).Active then TCloudItem(Child(I)).Save(Stream);
 end;
end;
function TLightList.Item(Index:Integer):TLightView;begin Boundary;Result:=nil;end;
procedure TLightView.SetConstant(Value:Single);begin Boundary;end;
procedure TLightView.SetLinear(Value:Single);begin Boundary;end;
procedure TLightView.SetQuadratic(Value:Single);begin Boundary;end;
procedure TLightView.SetShining(Value:Boolean);begin Boundary;end;
procedure TLightView.SetStyle(Value:Byte);begin Boundary;end;
procedure TLightView.SetExponent(Value:Single);begin Boundary;end;
procedure TLightView.SetCutoff(Value:Single);begin Boundary;end;
function TLightsPart.Add:TLightView;
begin
 if Owner<>nil then begin
  if Count<Owner.Slots.Count then Result:=TLightView(Owner.Factory.CreateChild(NativeLightClass))
  else Result:=nil;
 end else Result:=nil;
end;
function TLightsPart.Item(Index:Integer):TLightView;
begin
 if Assigned(LightItemFixture)then Result:=LightItemFixture(Self,Index)
 else begin Boundary;Result:=nil;end;
end;
procedure TLightsPart.Clear;
var I:Integer;
begin if Owner<>nil then for I:=0 to Owner.Slots.Count-1 do Item(I).Free;end;
function TLightsPart.Count:Integer;
var I:Integer;
begin
 Result:=0;
 if Owner<>nil then for I:=0 to Owner.Slots.Count-1 do if Owner.Slots.Item(I)<>nil then Inc(Result);
end;
procedure TLightsPart.Load(Stream:TStream);
var Light:TLightView;Value:Single;Style:Byte;Shining:Boolean;N,I:Integer;
begin
 if(Owner<>nil)and(Stream<>nil)then begin
  Clear;Stream.Read(N,4);
  for I:=0 to N-1 do begin
   Light:=Add;
   Stream.Read(Value,4);Light.Ambient.SetComponent(0,Value);
   Stream.Read(Value,4);Light.Ambient.SetComponent(1,Value);
   Stream.Read(Value,4);Light.Ambient.SetComponent(2,Value);
   Stream.Read(Value,4);Light.Ambient.SetComponent(3,Value);
   Stream.Read(Value,4);Light.SetConstant(Value);
   Stream.Read(Value,4);Light.Diffuse.SetComponent(0,Value);
   Stream.Read(Value,4);Light.Diffuse.SetComponent(1,Value);
   Stream.Read(Value,4);Light.Diffuse.SetComponent(2,Value);
   Stream.Read(Value,4);Light.Diffuse.SetComponent(3,Value);
   Stream.Read(Value,4);Light.SetLinear(Value);Stream.Read(Value,4);Light.SetQuadratic(Value);
   Stream.Read(Shining,1);Light.SetShining(Shining);Stream.Read(Style,1);Light.SetStyle(Style);
   Stream.Read(Value,4);Light.Specular.SetComponent(0,Value);
   Stream.Read(Value,4);Light.Specular.SetComponent(1,Value);
   Stream.Read(Value,4);Light.Specular.SetComponent(2,Value);
   Stream.Read(Value,4);Light.Specular.SetComponent(2,Value);
   Stream.Read(Value,4);Light.SetExponent(Value);
   Stream.Read(Value,4);Light.Position.SetComponent(0,Value);
   Stream.Read(Value,4);Light.Position.SetComponent(1,Value);
   Stream.Read(Value,4);Light.Position.SetComponent(2,Value);
   Stream.Read(Value,4);Light.Position.SetComponent(3,Value);
   Stream.Read(Value,4);Light.Direction.SetComponent(0,Value);
   Stream.Read(Value,4);Light.Direction.SetComponent(1,Value);
   Stream.Read(Value,4);Light.Direction.SetComponent(2,Value);
   Stream.Read(Value,4);Light.Direction.SetComponent(3,Value);
   Stream.Read(Value,4);Light.SetCutoff(Value);Light.SetName(ReadString(Stream));
  end;
 end;
end;
procedure TLightsPart.Save(Stream:TStream);
var Value:Single;N:Integer;Style:Byte;Shining:Boolean;Name:AnsiString;I:Integer;
begin
 if(Owner<>nil)and(Stream<>nil)then begin
  N:=Count;Stream.Write(N,4);
  for I:=0 to Owner.Slots.Count-1 do
   if Item(I)<>nil then begin
    Value:=Item(I).Ambient.Vector[0];Stream.Write(Value,4);
    Value:=Item(I).Ambient.Vector[1];Stream.Write(Value,4);
    Value:=Item(I).Ambient.Vector[2];Stream.Write(Value,4);
    Value:=Item(I).Ambient.Vector[3];Stream.Write(Value,4);
    Value:=Item(I).ConstantAttenuation;Stream.Write(Value,4);
    Value:=Item(I).Diffuse.Vector[0];Stream.Write(Value,4);
    Value:=Item(I).Diffuse.Vector[1];Stream.Write(Value,4);
    Value:=Item(I).Diffuse.Vector[2];Stream.Write(Value,4);
    Value:=Item(I).Diffuse.Vector[3];Stream.Write(Value,4);
    Value:=Item(I).LinearAttenuation;Stream.Write(Value,4);Value:=Item(I).QuadraticAttenuation;Stream.Write(Value,4);
    Shining:=Item(I).Shining;Stream.Write(Shining,1);Style:=Item(I).Style;Stream.Write(Style,1);
    Value:=Item(I).Specular.Vector[0];Stream.Write(Value,4);
    Value:=Item(I).Specular.Vector[1];Stream.Write(Value,4);
    Value:=Item(I).Specular.Vector[2];Stream.Write(Value,4);
    Value:=Item(I).Specular.Vector[3];Stream.Write(Value,4);
    Value:=Item(I).Exponent;Stream.Write(Value,4);
    Value:=Item(I).Position.Vector[0];Stream.Write(Value,4);
    Value:=Item(I).Position.Vector[1];Stream.Write(Value,4);
    Value:=Item(I).Position.Vector[2];Stream.Write(Value,4);
    Value:=Item(I).Position.Vector[3];Stream.Write(Value,4);
    Value:=Item(I).Direction.Vector[0];Stream.Write(Value,4);
    Value:=Item(I).Direction.Vector[1];Stream.Write(Value,4);
    Value:=Item(I).Direction.Vector[2];Stream.Write(Value,4);
    Value:=Item(I).Direction.Vector[3];Stream.Write(Value,4);
    Value:=Item(I).Cutoff;Stream.Write(Value,4);Name:=Item(I).NodeName;WriteString(Stream,Name);
   end;
 end;
end;
function TEnvironmentClock.Year:Word;begin Result:=YearOf(DateTime);end;
function TEnvironmentClock.Month:Word;begin Result:=MonthOf(DateTime);end;
function TEnvironmentClock.Day:Word;begin Result:=DayOf(DateTime);end;
function TEnvironmentClock.Hour:Word;begin Result:=HourOf(DateTime);end;
function TEnvironmentClock.Minute:Word;begin Result:=MinuteOf(DateTime);end;
function TEnvironmentClock.Second:Word;begin Result:=SecondOf(DateTime);end;
procedure TEnvironmentClock.SetYear(Value:Word);
var Y,Mo,D,H,Mi,S,MS:Word;
begin
 DecodeDateTime(DateTime,Y,Mo,D,H,Mi,S,MS);
 if IsValidDateTime(Value,Mo,D,H,Mi,S,MS)then DateTime:=EncodeDateTime(Value,Mo,D,H,Mi,S,MS);
end;
procedure TEnvironmentClock.SetMonth(Value:Word);
var Y,Mo,D,H,Mi,S,MS:Word;
begin
 DecodeDateTime(DateTime,Y,Mo,D,H,Mi,S,MS);
 if IsValidDateTime(Y,Value,D,H,Mi,S,MS)then DateTime:=EncodeDateTime(Y,Value,D,H,Mi,S,MS);
end;
procedure TEnvironmentClock.SetDay(Value:Word);
var Y,Mo,D,H,Mi,S,MS:Word;
begin
 DecodeDateTime(DateTime,Y,Mo,D,H,Mi,S,MS);
 if IsValidDateTime(Y,Mo,Value,H,Mi,S,MS)then DateTime:=EncodeDateTime(Y,Mo,Value,H,Mi,S,MS);
end;
procedure TEnvironmentClock.SetHour(Value:Word);
var Y,Mo,D,H,Mi,S,MS:Word;
begin
 DecodeDateTime(DateTime,Y,Mo,D,H,Mi,S,MS);
 if IsValidDateTime(Y,Mo,D,Value,Mi,S,MS)then DateTime:=EncodeDateTime(Y,Mo,D,Value,Mi,S,MS);
end;
procedure TEnvironmentClock.SetMinute(Value:Word);
var Y,Mo,D,H,Mi,S,MS:Word;
begin
 DecodeDateTime(DateTime,Y,Mo,D,H,Mi,S,MS);
 if IsValidDateTime(Y,Mo,D,H,Value,S,MS)then DateTime:=EncodeDateTime(Y,Mo,D,H,Value,S,MS);
end;
procedure TEnvironmentClock.SetSecond(Value:Word);
var Y,Mo,D,H,Mi,S,MS:Word;
begin
 DecodeDateTime(DateTime,Y,Mo,D,H,Mi,S,MS);
 if IsValidDateTime(Y,Mo,D,H,Mi,Value,MS)then DateTime:=EncodeDateTime(Y,Mo,D,H,Mi,Value,MS);
end;
procedure TEnvironmentClock.Load(Stream:TStream);
var Value:Word;
begin
 if Stream<>nil then begin
  Stream.Read(Value,2);SetYear(Value);Stream.Read(Value,2);SetMonth(Value);
  Stream.Read(Value,2);SetDay(Value);Stream.Read(Value,2);SetHour(Value);
  Stream.Read(Value,2);SetMinute(Value);Stream.Read(Value,2);SetSecond(Value);
  Stream.Read(Rate,4);Stream.Read(Scale,4);Stream.Read(Paused,1);
 end;
end;
procedure TEnvironmentClock.Save(Stream:TStream);
var Value:Word;
begin
 if Stream<>nil then begin
  Value:=Year;Stream.Write(Value,2);Value:=Month;Stream.Write(Value,2);
  Value:=Day;Stream.Write(Value,2);Value:=Hour;Stream.Write(Value,2);
  Value:=Minute;Stream.Write(Value,2);Value:=Second;Stream.Write(Value,2);
  Stream.Write(Rate,4);Stream.Write(Scale,4);Stream.Write(Paused,1);
 end;
end;
procedure TEnvironmentState.LoadCamera(Stream:TStream);
var View:TCameraParameters;Flag:Boolean;Value:Cardinal;
begin
 if Stream<>nil then begin
  View:=Camera;
  Stream.Read(Value,4);View.SetA4(Value);Stream.Read(Value,4);View.SetF0(Value);
  Stream.Read(Value,4);View.SetAC(Value);Stream.Read(Flag,1);View.SetB0(Flag);
  Stream.Read(Flag,1);View.SetEnabled(Flag);
 end;
end;
procedure TEnvironmentState.SaveCamera(Stream:TStream);
var View:TCameraParameters;Flag:Boolean;Value:Cardinal;
begin
 if Stream<>nil then begin
  View:=Camera;
  Value:=View.ValueA4;Stream.Write(Value,4);Value:=View.ValueF0;Stream.Write(Value,4);
  Value:=View.ValueAC;Stream.Write(Value,4);Flag:=View.FlagB0;Stream.Write(Flag,1);
  Flag:=View.Enabled;Stream.Write(Flag,1);
 end;
end;
procedure TEnvironmentState.Load(Stream:TStream);
var Flag:Boolean;Value16:Word;Value32:Cardinal;
begin
 if Stream<>nil then begin
  if Updates<>nil then Updates.BeginUpdate;
  Stream.Read(Flag,1);FlagA0:=Flag;
  Stream.Read(Flag,1);FlagA1:=Flag;
  Stream.Read(Value16,2);WordD0:=Value16;
  Stream.Read(Value16,2);WordD2:=Value16;
  Stream.Read(Value32,4);ValueD4:=Value32;
  Stream.Read(Value32,4);ValueD8:=Value32;
  Stream.Read(Value32,4);ValueDC:=Value32;
  Stream.Read(Value16,2);WordE0:=Value16;
  Stream.Read(Value16,2);WordE2:=Value16;
  Stream.Read(Value32,4);ValueE4:=Value32;
  Stream.Read(Value32,4);ValueE8:=Value32;
  Stream.Read(Value32,4);ValueEC:=Value32;
  if Clock<>nil then Clock.Load(Stream);
  if Sky<>nil then Sky.Load(Stream);if Air<>nil then Air.Load(Stream);if Clouds<>nil then Clouds.Load(Stream);
  if Composite<>nil then LoadComposite(Stream);if Camera<>nil then LoadCamera(Stream);if Lights<>nil then Lights.Load(Stream);
  SetLensFile(ReadString(Stream));
  if Updates<>nil then Updates.EndUpdate;
 end;
end;
procedure TEnvironmentState.Save(Stream:TStream);
var Flag:Boolean;Value16:Word;Value32:Cardinal;
begin
 if Stream<>nil then begin
  Flag:=FlagA0;Stream.Write(Flag,1);
  Flag:=FlagA1;Stream.Write(Flag,1);
  Value16:=WordD0;Stream.Write(Value16,2);
  Value16:=WordD2;Stream.Write(Value16,2);
  Value32:=ValueD4;Stream.Write(Value32,4);
  Value32:=ValueD8;Stream.Write(Value32,4);
  Value32:=ValueDC;Stream.Write(Value32,4);
  Value16:=WordE0;Stream.Write(Value16,2);
  Value16:=WordE2;Stream.Write(Value16,2);
  Value32:=ValueE4;Stream.Write(Value32,4);
  Value32:=ValueE8;Stream.Write(Value32,4);
  Value32:=ValueEC;Stream.Write(Value32,4);
  if Clock<>nil then Clock.Save(Stream);
  if Sky<>nil then Sky.Save(Stream);if Air<>nil then Air.Save(Stream);if Clouds<>nil then Clouds.Save(Stream);
  if Composite<>nil then SaveComposite(Stream);if Camera<>nil then SaveCamera(Stream);if Lights<>nil then Lights.Save(Stream);
  WriteString(Stream,LensFile);
 end;
end;
end.
