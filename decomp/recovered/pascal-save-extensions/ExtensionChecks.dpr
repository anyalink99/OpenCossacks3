program ExtensionChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,CameraPresets,C3StateWire,C3CameraArchive,C3StateHelpers,C3ScriptArchive,C3ModuleArchive,C3TerrainArchive,C3SkyArchive,C3ScenarioArchive,C3FileArchive,C3ArchiveLookup;
type
 TOwnedPresetList=class(TList)
 public
 Unknown10:Integer;Fallback,Previous:TCameraPreset;Unknown104:array[0..11]of Byte;
 Smoothing:Boolean;Pad111:array[0..2]of Byte;SmoothingTime:Single;Unknown118:Integer;Camera:Pointer;
 end;
 TOwnedProjection=class(TProjectionView)
 public
 Changes:Integer;
 procedure ProjectionChanged;override;
 end;
 TOwnedType=class(TTypeView)
 public
 Bytes:Integer;Tag:Byte;
 function Size:Integer;override;function KindTag:Byte;override;
 end;
 TOwnedCamera=class(TCameraArchive);
 TOwnedCoordinates=class(TCoordinates);
var Checks,CallbackCalls:Integer;
procedure Check(Value:Boolean;const Message:AnsiString);
begin Inc(Checks);if not Value then raise Exception.Create(Message);end;
procedure TOwnedProjection.ProjectionChanged;begin Inc(Changes);end;
function TOwnedType.Size:Integer;begin Result:=Bytes;end;
function TOwnedType.KindTag:Byte;begin Result:=Tag;end;
function Found(const Name:AnsiString):Boolean;begin Inc(CallbackCalls);Result:=Name='fixture.map';end;
procedure EqualStreams(A,B:TMemoryStream);
var I:Integer;
begin Check(A.Size=B.Size,'stream size');for I:=0 to A.Size-1 do Check(PByte(Integer(A.Memory)+I)^=PByte(Integer(B.Memory)+I)^,'wire byte '+IntToStr(I));end;
procedure ExpectedString(Stream:TStream;const Value:AnsiString);
var N:Integer;
begin N:=Length(Value);Stream.Write(N,4);if N>0 then Stream.Write(Value[1],N);end;
procedure Presets;
var Owner,Restored:TOwnedPresetList;View,CopyView:TPresetArchive;P,Q:PCameraPreset;Wire,Expected,Again:TMemoryStream;I,N:Integer;Flag:Boolean;Time:Single;
begin
 Owner:=TOwnedPresetList.Create;Restored:=TOwnedPresetList.Create;View:=TPresetArchive(Owner);CopyView:=TPresetArchive(Restored);
 Wire:=TMemoryStream.Create;Expected:=TMemoryStream.Create;Again:=TMemoryStream.Create;
 try
 Check(SizeOf(TCameraPreset)=120,'owning preset size');Check(Integer(@Owner.Fallback)-Integer(Owner)=$14,'fallback offset');Check(Integer(@Owner.Smoothing)-Integer(Owner)=$110,'smoothing offset');
 for I:=0 to 1 do begin New(P);FillChar(P^,SizeOf(P^),0);P.Name:='camera'+IntToStr(I);P.Target.X:=I+1;P.Target.Y:=I+2;P.Target.Z:=I+3;
 P.FocalLength:=12.5+I;P.DepthOfView:=100+I;P.Flag58:=I=0;P.Flag59:=I=1;P.Flag5B:=True;P.Flag74:=I=1;
 P.Factor68:=0.5+I;P.PropertyA:='alpha'+IntToStr(I);P.PropertyB:='beta'+IntToStr(I);Owner.Add(P);end;
 Owner.Smoothing:=True;Owner.SmoothingTime:=2.5;View.Save(Wire);
 N:=2;Expected.Write(N,4);for I:=0 to 1 do begin P:=Owner.Items[I];Expected.Write(P.Name,21);Expected.Write(P.Target,84);ExpectedString(Expected,P.PropertyA);ExpectedString(Expected,P.PropertyB);Expected.Write(P.Flag74,1);end;
 Expected.Write(Owner.Smoothing,1);Expected.Write(Owner.SmoothingTime,4);EqualStreams(Wire,Expected);
 Wire.Position:=0;CopyView.Load(Wire,True);Check(Wire.Position=Wire.Size,'preset consumes all');Check(Restored.Count=2,'preset count');Check(Restored.Smoothing,'smoothing restored');Check(Restored.SmoothingTime=2.5,'smoothing time');
 for I:=0 to 1 do begin P:=Owner.Items[I];Q:=Restored.Items[I];Check(P<>Q,'separate owned records');Check(Q.Name=P.Name,'preset name');Check(Q.Target.X=P.Target.X,'target x');Check(Q.FocalLength=P.FocalLength,'focal');Check(Q.Factor68=P.Factor68,'factor68');Check(Q.PropertyA=P.PropertyA,'managed A');Check(Q.PropertyB=P.PropertyB,'managed B');Check(Q.Flag74=P.Flag74,'last flag');end;
 CopyView.Save(Again);EqualStreams(Wire,Again);Wire.Position:=0;CopyView.Load(Wire,False);Check(Restored.Count=4,'append keeps old presets');
 CopyView.ClearPresets;Check(Restored.Count=0,'dispose and delete all');
 Wire.Clear;N:=0;Flag:=True;Time:=3;Wire.Write(N,4);Wire.Write(Flag,1);Wire.Write(Time,4);Wire.Position:=0;CopyView.Load(Wire,True);
 Check(Restored.Count=0,'empty archive fallback');Check(Restored.Smoothing,'empty smoothing');Check(Restored.SmoothingTime=3,'empty time');Check(Restored.Fallback.PropertyA='','fallback managed fields');
 finally View.ClearPresets;CopyView.ClearPresets;Again.Free;Expected.Free;Wire.Free;Restored.Free;Owner.Free;end;
end;
procedure Cameras;
var C,D,T,U:TOwnedCamera;CP,CD,CU,DP,DD,DU,TP,UP:TOwnedCoordinates;Wire,Again:TMemoryStream;I:Integer;
begin
 C:=TOwnedCamera.Create;D:=TOwnedCamera.Create;T:=TOwnedCamera.Create;U:=TOwnedCamera.Create;
 CP:=TOwnedCoordinates.Create;CD:=TOwnedCoordinates.Create;CU:=TOwnedCoordinates.Create;DP:=TOwnedCoordinates.Create;DD:=TOwnedCoordinates.Create;DU:=TOwnedCoordinates.Create;TP:=TOwnedCoordinates.Create;UP:=TOwnedCoordinates.Create;
 Wire:=TMemoryStream.Create;Again:=TMemoryStream.Create;
 try
 C.Position:=CP;C.Direction:=CD;C.Up:=CU;C.Target:=T;T.Position:=TP;D.Position:=DP;D.Direction:=DD;D.Up:=DU;D.Target:=U;U.Position:=UP;
 C.Name:='live';TP.Vector.X:=1;TP.Vector.Y:=2;TP.Vector.Z:=3;CP.Vector.X:=4;CP.Vector.Y:=5;CP.Vector.Z:=6;CD.Vector.X:=7;CU.Vector.Z:=8;
 C.FocalLength:=9;C.DepthOfView:=10;C.Factor1C0:=11;C.Factor1C4:=12;C.Flag1C8:=True;C.Flag1CA:=True;C.Flag1E0:=True;C.Flag1CB:=True;
 C.PropertyA:='camera-a';C.PropertyB:='camera-b';C.RelativeDestination.X:=13;C.TargetDestination.Z:=14;C.Moving:=True;C.Flag120:=True;C.Flag115:=True;C.Value10C:=123;C.Value110:=456;C.Flag114:=True;C.Value298:=789;
 for I:=0 to 35 do C.Block1[I]:=I+1;for I:=0 to 55 do C.Block2[I]:=255-I;
 C.Save(Wire);Wire.Position:=0;D.Load(Wire);Check(Wire.Position=Wire.Size,'camera consumes complete payload');
 Check(D.Name=C.Name,'camera name');Check(UP.Vector.X=1,'target x');Check(UP.Vector.Y=2,'target y mapped');Check(UP.Vector.Z=3,'target z mapped');Check(DP.Vector.Z=6,'position');Check(D.FocalLength=9,'camera focal');Check(D.DepthOfView=10,'camera depth');
 Check(D.Flag1CA and D.Flag1CB and D.Flag1E0,'camera mode bits');Check(D.PropertyA=C.PropertyA,'camera managed A');Check(D.PropertyB=C.PropertyB,'camera managed B');Check(D.Reset1DC=0,'reset1dc');Check(D.Reset2F0=0,'reset2f0');Check(D.Value298=789,'last integer');Check(D.Flag114 and D.Flag115 and D.Flag120,'trailing flags');
 D.Save(Again);EqualStreams(Wire,Again);
 finally Again.Free;Wire.Free;UP.Free;TP.Free;DU.Free;DD.Free;DP.Free;CU.Free;CD.Free;CP.Free;U.Free;T.Free;D.Free;C.Free;end;
end;
procedure Helpers;
var P:TOwnedProjection;F:TFogView;L:TLightView;A,B,E:TOwnedType;Context:TContext;Collection:TCollection;Item:TPaletteItem;Angles:TCollection;Angle:TAngleItem;I:Integer;
begin
 P:=TOwnedProjection.Create;F:=TFogView.Create;L:=TLightView.Create;A:=TOwnedType.Create;B:=TOwnedType.Create;E:=TOwnedType.Create;
 Collection:=TCollection.Create(TPaletteItem);Angles:=TCollection.Create(TAngleItem);
 try
 P.SetA0(-7);Check(P.ValueA0=1,'nonpositive focal clamp');P.SetA0(1);Check(P.Changes=1,'unchanged focal no notification');P.SetA4(6);Check(P.Changes=2,'depth notification');
 F.SetNear(999);Check((F.NearValue=90)and(F.FarValue=90),'near clamps and raises far');F.SetFar(-999);Check((F.FarValue=-90)and(F.NearValue=-90),'far clamps and lowers near');F.SetMode14(0);F.SetMode18(0);Check((F.Mode14=3)and(F.Mode18=1),'fog minimum modes');
 L.Exponent:=12;L.SetExponent(91);Check(L.Exponent=12,'invalid exponent ignored');L.SetExponent(180);Check(L.Exponent=180,'180 special exponent');L.SetExponent(50);Check(L.Exponent=50,'regular exponent');
 Check(not IsArrayType(nil),'nil array type');A.Tag:=6;for I:=0 to 255 do begin A.Kind:=I;Check(IsArrayType(A),'native OR predicate retained');end;
 A.Kind:=1;B.Kind:=1;A.Bytes:=4;B.Bytes:=4;Context:=nil;Check(Context.SameType(A,A,False),'identical type');Check(Context.SameType(A,B,False),'equal primitive');B.Bytes:=8;Check(not Context.SameType(A,B,False),'size mismatch');B.Bytes:=4;B.Kind:=2;Check(not Context.SameType(A,B,False),'kind mismatch');
 A.Kind:=6;B.Kind:=6;A.Element:=E;B.Element:=E;Check(Context.SameType(A,B,False),'array element recursion');Check(not Context.SameType(nil,A,False),'nil mismatch');
 Item:=TPaletteItem(Collection.Add);Item.Name:='road';Item.Value:=17;Check(TNamePalette(Collection).Find('ROAD')=17,'case insensitive name');Check(TNamePalette(Collection).Find('missing')=0,'name fallback');
 Angle:=TAngleItem(Angles.Add);Angle.Low:=10;Angle.High:=20;Angle.Tag:=5;Check(TAnglePalette(Angles).Contains(5),'angle tag present');Check(not TAnglePalette(Angles).Contains(9),'angle tag absent');Check(TAnglePalette(Angles).Find(10)=5,'inclusive low');Check(TAnglePalette(Angles).Find(20)=5,'inclusive high');Check(TAnglePalette(Angles).Find(9)=0,'angle outside');
 Check(not C3FileArchive.FileExists(''),'empty path');ExistsCallback:=Found;Check(C3FileArchive.FileExists('fixture.map'),'file callback');Check(CallbackCalls=1,'callback once');ExistsCallback:=nil;
 TSoundItem(nil).Load(nil);TSoundItem(nil).Save(nil);TModuleArchive(nil).Load(nil);TModuleArchive(nil).Save(nil);TSkyArchive(nil).Load(nil);TSkyArchive(nil).Save(nil);TScenarioArchive(nil).Load(nil,False);TScenarioArchive(nil).Save(nil);TPoolArchive(nil).Save(nil,False);Check(True,'nil stream guards');
 finally Angles.Free;Collection.Free;E.Free;B.Free;A.Free;L.Free;F.Free;P.Free;end;
end;
begin
 try StateFixtureModels:=True;ArchiveFixtureModels:=True;ScriptFixtureModels:=True;Presets;Cameras;Helpers;
 WriteLn('checks ',Checks,' models ',StateModelCalls+ArchiveModelCalls);except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
