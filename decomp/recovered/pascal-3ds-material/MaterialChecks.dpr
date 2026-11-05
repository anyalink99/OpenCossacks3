program MaterialChecks;
{$APPTYPE CONSOLE}{$C-}{$R-}
uses
 Classes,SysUtils,
 C3File3DS in '..\pascal-3ds-support\C3File3DS.pas',
 C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',
 C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',
 C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',
 C3MeshNative in '..\pascal-mesh-geometry\C3MeshNative.pas',
 C3MeshGeometry in '..\pascal-mesh-geometry\C3MeshGeometry.pas',
 C3MeshSlots in '..\pascal-mesh-geometry\C3MeshSlots.pas',
 C3MeshGL in '..\pascal-mesh-geometry\C3MeshGL.pas',
 C3MeshDerived in '..\pascal-mesh-geometry\C3MeshDerived.pas',
 C3ImportNative in '..\pascal-3ds-import\C3ImportNative.pas',
 C3MaterialNative,C3Material3DS,PacketChecks;
const ExpectedTextureMode=tmModulate;
type
 TTestImage=class(TMaterialImage)
 public procedure LoadFromFile(const Name:AnsiString);override;end;
 TTestCoordinate=class(TCoordinateView)
 public Value:Integer;procedure Assign(Source:TPersistent);override;end;
 TTestColor=class(TMaterialColor)
 public procedure Assign(Source:TPersistent);override;end;
 TTestFace=class(TMaterialFace)
 public procedure Assign(Source:TPersistent);override;end;
var Checks,ImageCalls,Fault:Integer;LastImage:AnsiString;
procedure Check(Condition:Boolean);begin Inc(Checks);if not Condition then raise Exception.Create('check '+IntToStr(Checks));end;
procedure Equal(A,B:Single);begin Check(Abs(A-B)<0.00001);end;
procedure TTestImage.LoadFromFile(const Name:AnsiString);
begin Inc(ImageCalls);LastImage:=Name;if Fault=1 then raise ETexture.Create('texture fixture');if Fault=2 then raise EAbort.Create('foreign fixture');end;
procedure TTestCoordinate.Assign(Source:TPersistent);begin Value:=TTestCoordinate(Source).Value;end;
procedure TTestColor.Assign(Source:TPersistent);begin FColor:=TMaterialColor(Source).FColor;end;
procedure TTestFace.Assign(Source:TPersistent);begin FShininess:=TMaterialFace(Source).FShininess;end;
function ImageFactory:TMaterialImage;begin Result:=TTestImage.Create(nil);end;
procedure FreeFace(F:TMaterialFace);
begin if F=nil then Exit;F.Ambient.Free;F.Diffuse.Free;F.Specular.Free;F.Emission.Free;F.Free;end;
procedure ClearLibrary(L:TLibraryMaterials);
var I:Integer;M:TSurfaceMaterial;
begin for I:=0 to L.Count-1 do begin M:=TLibraryMaterial(L.Items[I]).Material;
 if M.FTexture<>nil then begin M.FTexture.Image.Free;M.FTexture.Free;end;
 FreeFace(M.FrontProperties);FreeFace(M.BackProperties);M.Free;end;L.Clear;end;
procedure ImportScenarios;
var F:TFile3DS;Packet:PMaterial3DS;List:TMaterialList;Owner:TMaterialMeshView;Other:TPersistent;
 Lib:TMaterialLibraryView;Reader:TMaterialResolver;LM:TLibraryMaterial;I,J,Before:Integer;Raised:Boolean;S:AnsiString;
begin
 F:=TFile3DS.Create;List:=TMaterialList.Create(F);New(Packet);FillChar(Packet^,SizeOf(Packet^),0);
 Packet.Name:='Copper';Packet.Ambient.R:=0.1;Packet.Ambient.G:=0.2;Packet.Ambient.B:=0.3;
 Packet.Diffuse.R:=0.4;Packet.Diffuse.G:=0.5;Packet.Diffuse.B:=0.6;
 Packet.Specular.R:=0.7;Packet.Specular.G:=0.8;Packet.Specular.B:=0.9;
 List.FLocalList.Add(Packet);MaterialCountFixture:=1;
 Owner:=TMaterialMeshView.Create;Other:=TPersistent.Create;Lib:=TMaterialLibraryView.Create;
 Lib.Materials:=TLibraryMaterials.Create(nil,TLibraryMaterial);Reader:=TMaterialResolver.Create(nil);
 try
  Check(Reader.Resolve(List,'Copper')='');Reader.FOwner:=Other;Check(Reader.Resolve(List,'Copper')='');
  Reader.FOwner:=Owner;Check(Reader.Resolve(List,'Copper')='');Owner.MaterialLibrary:=Lib;
  for I:=0 to 32 do begin
   Packet.Shininess:=I/32;Packet.ShinStrength:=I/32;Packet.Texture.Map.Name:='';
   Check(Reader.Resolve(List,'Copper')='Copper');Check(Lib.Materials.Count=1);
   LM:=TLibraryMaterial(Lib.Materials.Items[0]);Check(LM.Name='Copper');Check(LM.Material.FTexture=nil);
   with LM.Material.FrontProperties do begin
    Equal(Ambient.FColor[0],0.1);Equal(Ambient.FColor[1],0.2);Equal(Ambient.FColor[2],0.3);Equal(Ambient.FColor[3],1);
    Equal(Diffuse.FColor[0],0.4);Equal(Diffuse.FColor[1],0.5);Equal(Diffuse.FColor[2],0.6);Equal(Diffuse.FColor[3],1);
    Equal(Specular.FColor[0],0.7*(1-I/32));Equal(Specular.FColor[1],0.8*(1-I/32));Equal(Specular.FColor[2],0.9*(1-I/32));Equal(Specular.FColor[3],1-I/32);
    J:=Round((1-I/32)*128);if J=0 then J:=1;Check(FShininess=J);
   end;
   Before:=ImageCalls;Check(Reader.Resolve(List,'Copper')='Copper');Check(Lib.Materials.Count=1);Check(ImageCalls=Before);Check(LM.FRequested);
   ClearLibrary(Lib.Materials);
  end;
  Packet.Texture.Map.Name:='   ';Before:=ImageCalls;Check(Reader.Resolve(List,'Copper')='Copper');Check(ImageCalls=Before);ClearLibrary(Lib.Materials);
  Packet.Texture.Map.Name:=' C:\fixture\copper.bmp ';Fault:=0;
  Check(Reader.Resolve(List,'Copper')='Copper');Check(ImageCalls=Before+1);Check(LastImage=Packet.Texture.Map.Name);
  LM:=TLibraryMaterial(Lib.Materials.Items[0]);Check(not LM.Material.Texture.Disabled);Check(LM.Material.Texture.TextureMode=ExpectedTextureMode);
  Before:=ImageCalls;Check(Reader.Resolve(List,'Copper')='Copper');Check(ImageCalls=Before);Check(Lib.Materials.GetLibMaterialIndexByName('Copper')=0);
  Check(Lib.Materials.GetLibMaterialIndexByName('missing')=-1);Check(Lib.Materials.GetLibMaterialByName('COPPER')=nil);
  Check(Reader.Resolve(List,'copper')='copper');Check(Lib.Materials.Count=2);ClearLibrary(Lib.Materials);
  Fault:=1;Owner.IgnoreMissingTextures:=True;Check(Reader.Resolve(List,'Copper')='Copper');
  LM:=TLibraryMaterial(Lib.Materials.Items[0]);Check(LM.Material.Texture.Disabled);Check(LM.Material.Texture.TextureMode=tmDecal);ClearLibrary(Lib.Materials);
  Owner.IgnoreMissingTextures:=False;Raised:=False;try S:=Reader.Resolve(List,'Copper');except on E:ETexture do Raised:=True;end;Check(Raised);ClearLibrary(Lib.Materials);
  Owner.IgnoreMissingTextures:=True;Fault:=2;Raised:=False;try S:=Reader.Resolve(List,'Copper');except on E:EAbort do Raised:=True;end;Check(Raised);ClearLibrary(Lib.Materials);
 finally
  Fault:=0;ClearLibrary(Lib.Materials);Reader.Free;Lib.Materials.Free;Lib.Free;Other.Free;Owner.Free;
  List.ClearList;List.Free;F.Free;
 end;
end;
procedure StateScenarios;
var T:TMaterialTexture;C:TMaterialColor;Face:TMaterialFace;V:TVector;I,J:Integer;
 Coord:TTestCoordinate;SM:TSurfaceMaterial;
begin
 T:=TMaterialTexture.Create(nil);C:=TMaterialColor.Create(nil);Face:=TMaterialFace.Create(nil);
 Face.Ambient:=TMaterialColor.Create(nil);Face.Diffuse:=TMaterialColor.Create(nil);Face.Specular:=TMaterialColor.Create(nil);Face.Emission:=TMaterialColor.Create(nil);
 try
  Check(Ord(High(TTextureMode))=3);Check(SizeOf(TTextureMode)=1);
  Check(Cardinal(@T.Image)-Cardinal(T)=36);Check(Cardinal(@T.EnvColor)-Cardinal(T)=212);
  Check(Cardinal(@T.NormalMapScale)-Cardinal(T)=216);Check(Cardinal(@T.Mipmap)-Cardinal(T)=220);
  Check(Cardinal(@C.FColor)-Cardinal(C)=24);Check(Cardinal(@Face.FShininess)-Cardinal(Face)=41);
  Check(Cardinal(@Face.Ambient)-Cardinal(Face)=24);Check(Cardinal(@Face.Specular)-Cardinal(Face)=32);
  Check(not T.MipmapControlEnabledStored);Check(not T.GetMipmapControlEnabled);
  Check(T.GetMipmapControlBaseLevel=0);Check(T.GetMipmapControlMaxLevel=1000);Equal(T.GetMipmapControlMinLOD,-1000);Equal(T.GetMipmapControlMaxLOD,1000);
  T.SetMipmapControlBaseLevel(7);Check(T.Mipmap=nil);
  T.SetMipmapControlEnabled(True);Check(T.GetMipmapControlEnabled);Check(tcParams in T.Changes);
  for I:=0 to 128 do begin
   T.SetMipmapControlBaseLevel(I);T.SetMipmapControlMaxLevel(128-I);T.SetMipmapControlMinLOD(I/8);T.SetMipmapControlMaxLOD(-I/8);
   Check(T.GetMipmapControlBaseLevel=I);Check(T.GetMipmapControlMaxLevel=128-I);Equal(T.GetMipmapControlMinLOD,I/8);Equal(T.GetMipmapControlMaxLOD,-I/8);
   Face.SetShininess(I);if I=0 then Check(Face.FShininess=1)else Check(Face.FShininess=I);
   for J:=0 to 3 do V[J]:=(I+J)/32;C.SetColor(V);for J:=0 to 3 do Equal(C.FColor[J],V[J]);
   C.SetVector(I,I+1,I+2,I+3);for J:=0 to 3 do Equal(C.FColor[J],I+J);
   Face.SetAmbient(C);Face.SetDiffuse(C);Face.SetSpecular(C);Face.SetEmission(C);
   for J:=0 to 3 do begin Equal(Face.Ambient.FColor[J],I+J);Equal(Face.Diffuse.FColor[J],I+J);Equal(Face.Specular.FColor[J],I+J);Equal(Face.Emission.FColor[J],I+J);end;
   Face.SetPolygonMode(I mod 3);Check(Face.PolygonMode=I mod 3);
   T.Changes:=[];T.SetMagFilter(Byte(I mod 2));if I>0 then Check(tcParams in T.Changes);
   T.SetFilteringQuality(Byte(I mod 3));Check(T.FilteringQuality=I mod 3);
   T.Format:=12;T.SetNormalMapScale(I/16);if I>0 then Check(tcImage in T.Changes);Equal(T.NormalMapScale,I/16);
  end;
  T.SetMipmapControlEnabled(False);Check(T.Mipmap=nil);T.SetMipmapControlEnabled(False);Check(T.Mipmap=nil);
  Check(T.GetEnabled=not T.FDisabled);T.NotifyImageChange;T.NotifyParamsChange;Check(T.Changes=[tcImage,tcParams]);
  Coord:=TTestCoordinate.Create;Coord.Value:=123;
  T.SCoord:=TTestCoordinate.Create;T.TCoord:=TTestCoordinate.Create;T.RCoord:=TTestCoordinate.Create;T.QCoord:=TTestCoordinate.Create;
  try
   T.SetMappingSCoordinates(Coord);T.SetMappingTCoordinates(Coord);T.SetMappingRCoordinates(Coord);T.SetMappingQCoordinates(Coord);
   Check(TTestCoordinate(T.SCoord).Value=123);Check(TTestCoordinate(T.TCoord).Value=123);Check(TTestCoordinate(T.RCoord).Value=123);Check(TTestCoordinate(T.QCoord).Value=123);
  finally Coord.Free;T.SCoord.Free;T.TCoord.Free;T.RCoord.Free;T.QCoord.Free;end;
  T.EnvColor:=TTestColor.Create(nil);try T.Changes:=[];T.SetEnvColor(C);Check(tcParams in T.Changes);for I:=0 to 3 do Equal(T.EnvColor.FColor[I],C.FColor[I]);finally T.EnvColor.Free;end;
  SM:=TSurfaceMaterial.Create(nil);SM.FrontProperties:=TTestFace.Create(nil);
  try SM.SetFrontProperties(Face);Check(SM.FrontProperties.FShininess=Face.FShininess);SM.SetBlendingMode(2);Check(SM.BlendingMode=2);SM.SetFaceCulling(1);Check(SM.FaceCulling=1);
  finally SM.FrontProperties.Free;SM.Free;end;
 finally T.Image.Free;T.Free;C.Free;FreeFace(Face);end;
end;
begin
 FixtureImageFactory:=ImageFactory;ImportScenarios;StateScenarios;RunPacketChecks(Checks);Writeln('checks ',Checks);
end.
