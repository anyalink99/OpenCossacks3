program EnvironmentChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,DateUtils,C3EnvironmentState;
var Checks,Models:Integer;ExpectedName:AnsiString;ExpectedPosition:Int64;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('Check '+IntToStr(Checks));end;
function ReadName(Stream:TStream):AnsiString;
begin Inc(Models);Check(Stream.Position=ExpectedPosition);Result:=ExpectedName;end;
procedure WriteName(Stream:TStream;const Value:AnsiString);
begin Inc(Models);Check(Stream.Position=ExpectedPosition);Check(Value=ExpectedName);end;
procedure SkyPayload(Payload:TSkyPayload;Stream:TStream;Reading:Boolean);
var B:Byte;
begin
 Inc(Models);Check(Stream.Position=58);
 if Reading then begin Stream.ReadBuffer(B,1);Check(B=$5A);end
 else begin B:=$5A;Stream.WriteBuffer(B,1);end;
end;
procedure CheckClock;
var C,T:TEnvironmentClock;M:TMemoryStream;W:Word;F:Single;B:Byte;Saved:TDateTime;I:Integer;
begin
 C:=TEnvironmentClock.Create;T:=TEnvironmentClock.Create;M:=TMemoryStream.Create;
 C.DateTime:=EncodeDateTime(2024,2,29,23,58,57,333);C.Rate:=1.5;C.Scale:=-2.25;C.Paused:=True;
 C.Save(M);Check(M.Size=21);M.Position:=0;
 M.ReadBuffer(W,2);Check(W=2024);M.ReadBuffer(W,2);Check(W=2);M.ReadBuffer(W,2);Check(W=29);
 M.ReadBuffer(W,2);Check(W=23);M.ReadBuffer(W,2);Check(W=58);M.ReadBuffer(W,2);Check(W=57);
 M.ReadBuffer(F,4);Check(F=1.5);M.ReadBuffer(F,4);Check(F=-2.25);M.ReadBuffer(B,1);Check(B=1);
 T.DateTime:=EncodeDateTime(2020,1,1,0,0,0,777);M.Position:=0;T.Load(M);
 Check(T.Year=2024);Check(T.Month=2);Check(T.Day=29);Check(T.Hour=23);Check(T.Minute=58);Check(T.Second=57);
 Check(MilliSecondOf(T.DateTime)=777);Check(T.Rate=C.Rate);Check(T.Scale=C.Scale);Check(T.Paused);Check(M.Position=21);
 Saved:=T.DateTime;T.SetYear(2023);Check(T.DateTime=Saved);T.SetMonth(13);Check(T.DateTime=Saved);
 T.SetDay(32);Check(T.DateTime=Saved);T.SetHour(24);Check(T.DateTime=Saved);T.SetMinute(60);Check(T.DateTime=Saved);T.SetSecond(60);Check(T.DateTime=Saved);
 for I:=1 to 12 do begin T.DateTime:=EncodeDateTime(2024,1,1,0,0,0,0);T.SetMonth(I);Check(T.Month=I);T.SetDay(DaysInAMonth(2024,I));Check(T.Day=DaysInAMonth(2024,I));end;
 C.DateTime:=EncodeDateTime(2024,4,30,1,2,3,0);M.Clear;C.Save(M);M.Position:=0;
 T.DateTime:=EncodeDateTime(2024,1,31,0,0,0,0);T.Load(M);Check(T.Month=1);Check(T.Day=30);
 M.Clear;C.Save(nil);C.Load(nil);Check(M.Size=0);Check(T.InstanceSize>=29);
 C.Free;T.Free;M.Free;
end;
procedure CheckAir;
var A,B:TAirPart;C:TEnvironmentClock;M:TMemoryStream;V:TVector4;I:Integer;
begin
 A:=TAirPart.Create;B:=TAirPart.Create;C:=TEnvironmentClock.Create;M:=TMemoryStream.Create;
 Check(A.InstanceSize=92);C.DateTime:=EncodeDateTime(2024,3,7,12,34,56,0);A.Clock:=C;
 A.SetWeather(65535);Check(A.Weather=99);A.SetWeather(7);A.SetWeatherTarget(65535);Check(A.WeatherTarget=99);
 Check(A.WeatherStart=7);Check(A.WeatherTime=7*86400+12*3600+34*60+56);
 A.SetWeatherInterval(17);Check(A.WeatherInterval=17);Check(A.WeatherTime=7*86400+12*3600+34*60+56);
 for I:=0 to 3 do V[I]:=I+0.25;A.SetWind(V);for I:=0 to 3 do Check(A.Wind[I]=V[I]);
 for I:=0 to 3 do V[I]:=-I-0.5;A.SetWindTarget(V);A.SetWindInterval(23);
 Check(A.WindTime=A.WeatherTime);for I:=0 to 3 do begin Check(A.WindTarget[I]=V[I]);Check(A.WindStart[I]=A.Wind[I]);end;
 A.Enabled:=True;A.Flag16:=True;A.Word12:=12;A.Word14:=14;A.Flag3A:=True;A.Name:='wind-profile';
 A.WeatherStart:=4;A.WeatherTime:=-123;A.WindTime:=-456;for I:=0 to 3 do A.WindStart[I]:=I+100.5;
 ExpectedName:=A.Name;ExpectedPosition:=73;A.Save(M);Check(M.Size=73);M.Position:=0;
 B.Load(M);Check(M.Position=73);Check(B.Name=A.Name);Check(B.Enabled);Check(B.Weather=7);Check(B.WeatherTarget=99);
 Check(B.WeatherInterval=17);Check(B.WeatherStart=4);Check(B.WeatherTime=-123);Check(B.WindTime=-456);
 Check(B.Flag16);Check(B.Flag3A);Check(B.Word12=12);Check(B.Word14=14);Check(B.WindInterval=23);
 for I:=0 to 3 do begin Check(B.Wind[I]=A.Wind[I]);Check(B.WindTarget[I]=A.WindTarget[I]);Check(B.WindStart[I]=A.WindStart[I]);end;
 A.Clock:=nil;A.SetWeatherTarget(1);Check(A.WeatherTime=0);A.SetWeatherInterval(2);Check(A.WeatherTime=0);
 A.SetWindTarget(V);Check(A.WindTime=0);A.SetWindInterval(2);Check(A.WindTime=0);
 A.Free;B.Free;C.Free;M.Free;
end;
procedure CheckEnvironment;
var A,B:TEnvironmentState;C,T:TEnvironmentClock;M:TMemoryStream;V:Cardinal;W:Word;Flag:Byte;
begin
 A:=TEnvironmentState.Create;B:=TEnvironmentState.Create;C:=TEnvironmentClock.Create;T:=TEnvironmentClock.Create;M:=TMemoryStream.Create;
 A.FlagA0:=True;A.FlagA1:=False;A.WordD0:=$1234;A.WordD2:=$FEDC;
 A.ValueD4:=$11223344;A.ValueD8:=$89ABCDEF;A.ValueDC:=$7FC00001;
 A.WordE0:=$AABB;A.WordE2:=$CCDD;A.ValueE4:=$80000000;A.ValueE8:=$3F800000;A.ValueEC:=$FFFFFFFF;
 A.LensFile:='lens';ExpectedName:=A.LensFile;ExpectedPosition:=34;
 A.Save(M);Check(M.Size=34);M.Position:=0;
 M.ReadBuffer(Flag,1);Check(Flag=1);M.ReadBuffer(Flag,1);Check(Flag=0);M.ReadBuffer(W,2);Check(W=$1234);M.ReadBuffer(W,2);Check(W=$FEDC);
 M.ReadBuffer(V,4);Check(V=$11223344);M.ReadBuffer(V,4);Check(V=$89ABCDEF);M.ReadBuffer(V,4);Check(V=$7FC00001);
 M.Position:=0;B.Load(M);Check(M.Position=34);Check(B.LensFile='lens');Check(B.ValueDC=$7FC00001);Check(B.ValueEC=$FFFFFFFF);
 Check(B.WordE0=A.WordE0);Check(B.WordE2=A.WordE2);Check(B.ValueE4=A.ValueE4);Check(B.ValueE8=A.ValueE8);
 C.DateTime:=EncodeDateTime(2025,10,31,1,2,3,0);T.DateTime:=EncodeDateTime(2025,1,1,0,0,0,0);A.Clock:=C;B.Clock:=T;
 M.Clear;ExpectedPosition:=55;A.Save(M);Check(M.Size=55);M.Position:=0;B.Load(M);Check(T.Month=10);Check(T.Day=31);Check(T.Second=3);Check(M.Position=55);
 M.Clear;A.Save(nil);A.Load(nil);Check(M.Size=0);
 A.Free;B.Free;C.Free;T.Free;M.Free;
end;
procedure CheckSky;
var A,B:TSkyPart;M:TMemoryStream;I:Integer;
 procedure Init(S:TSkyPart);
 begin
  S.Material:=TMaterialView.Create;S.Payload:=TSkyPayload.Create;
  S.First:=TFogView.Create;S.Second:=TFogView.Create;S.First.Color:=TColorView.Create;S.Second.Color:=TColorView.Create;
 end;
 procedure Release(S:TSkyPart);
 begin S.Material.Free;S.Payload.Free;S.First.Color.Free;S.Second.Color.Free;S.First.Free;S.Second.Free;S.Free;end;
begin
 A:=TSkyPart.Create;B:=TSkyPart.Create;Init(A);Init(B);M:=TMemoryStream.Create;
 A.FlagB0:=True;A.FlagB1:=False;A.First.NearValue:=1.5;A.First.FarValue:=100.25;A.Second.NearValue:=-5.5;A.Second.FarValue:=200.75;
 A.First.Mode14:=2;A.First.Mode18:=3;A.Second.Mode14:=4;A.Second.Mode18:=5;
 for I:=0 to 3 do begin A.First.Color.Vector[I]:=I+0.125;A.Second.Color.Vector[I]:=-I-0.25;end;
 A.Material.FileName:='sky-material';ExpectedName:=A.Material.FileName;ExpectedPosition:=59;SkyPayloadFixture:=SkyPayload;
 A.Save(M);Check(M.Size=59);M.Position:=0;B.Load(M);Check(M.Position=59);Check(B.FlagB0);Check(not B.FlagB1);
 Check(B.First.NearValue=A.First.NearValue);Check(B.First.FarValue=A.First.FarValue);Check(B.Second.NearValue=A.Second.NearValue);Check(B.Second.FarValue=A.Second.FarValue);
 Check(B.First.Mode14=2);Check(B.First.Mode18=3);Check(B.Second.Mode14=4);Check(B.Second.Mode18=5);Check(B.Material.FileName=A.Material.FileName);
 for I:=0 to 2 do begin Check(B.First.Color.Vector[I]=A.First.Color.Vector[I]);Check(B.Second.Color.Vector[I]=A.Second.Color.Vector[I]);end;
 Check(B.First.Color.Vector[3]=0);Check(B.Second.Color.Vector[3]=0);SkyPayloadFixture:=nil;
 Release(A);Release(B);M.Free;
end;
begin
 try
  EnvironmentFixtureModels:=True;EnvironmentReadStringFixture:=ReadName;EnvironmentWriteStringFixture:=WriteName;
  CheckClock;CheckAir;CheckEnvironment;CheckSky;
  Writeln('checks ',Checks,' models ',Models);
 except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
