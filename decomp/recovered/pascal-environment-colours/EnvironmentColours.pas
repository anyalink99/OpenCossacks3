unit EnvironmentColours;
{$C-}{$R-}{$Q-}{$B-}{$A8}
interface
uses Classes,SysUtils,EnvironmentNative;
type
 TRGBA8=packed record case Byte of
  0:(R,G,B,A:Byte);
  1:(Value:Cardinal);
 end;
 TEnvironmentColourItemView=class(TObject)
 public
 SkyDomeHorizon:TRGBA8;
 SkyDomeTop:TRGBA8;
 Fog:TRGBA8;
 Ambient:TRGBA8;
 CloudFogColor:TRGBA8;
 CloudColor:TRGBA8;
 LSAmbient:TRGBA8;
 LSDiffuse:TRGBA8;
 LSSpecular:TRGBA8;
 MoonAmbient:TRGBA8;
 MoonDiffuse:TRGBA8;
 MoonSpecular:TRGBA8;
 ShadowBlendingDiffuse:TRGBA8;
 FogStart:Word;
 FogEnd:Word;
 FogMode:Byte;
 HFogStart:Word;
 HFogMode:Byte;
 FogBack:TRGBA8;
 FogDepthFactor:Single;
 CloudFogBackColor:TRGBA8;
 SpaceHeightScale:Single;
 FogExpDepthFactor:Single;
 Name:AnsiString;
 procedure LoadFromValues(Values:TOpaqueNativeValueMap);
 procedure Initialise(
 ASkyDomeTopR:Byte;
 ASkyDomeTopG:Byte;
 ASkyDomeTopB:Byte;
 ASkyDomeTopA:Byte;
 ASkyDomeHorizonR:Byte;
 ASkyDomeHorizonG:Byte;
 ASkyDomeHorizonB:Byte;
 ASkyDomeHorizonA:Byte;
 AFogR:Byte;
 AFogG:Byte;
 AFogB:Byte;
 AFogA:Byte;
 AAmbientR:Byte;
 AAmbientG:Byte;
 AAmbientB:Byte;
 AAmbientA:Byte;
 ACloudFogColorR:Byte;
 ACloudFogColorG:Byte;
 ACloudFogColorB:Byte;
 ACloudFogColorA:Byte;
 ACloudColorR:Byte;
 ACloudColorG:Byte;
 ACloudColorB:Byte;
 ACloudColorA:Byte;
 ALSAmbientR:Byte;
 ALSAmbientG:Byte;
 ALSAmbientB:Byte;
 ALSAmbientA:Byte;
 ALSDiffuseR:Byte;
 ALSDiffuseG:Byte;
 ALSDiffuseB:Byte;
 ALSDiffuseA:Byte;
 ALSSpecularR:Byte;
 ALSSpecularG:Byte;
 ALSSpecularB:Byte;
 ALSSpecularA:Byte;
 AMoonAmbientR:Byte;
 AMoonAmbientG:Byte;
 AMoonAmbientB:Byte;
 AMoonAmbientA:Byte;
 AMoonDiffuseR:Byte;
 AMoonDiffuseG:Byte;
 AMoonDiffuseB:Byte;
 AMoonDiffuseA:Byte;
 AMoonSpecularR:Byte;
 AMoonSpecularG:Byte;
 AMoonSpecularB:Byte;
 AMoonSpecularA:Byte;
 AShadowBlendingDiffuseR:Byte;
 AShadowBlendingDiffuseG:Byte;
 AShadowBlendingDiffuseB:Byte;
 AShadowBlendingDiffuseA:Byte;
 AFogStart:Word;
 AFogEnd:Word;
 AFogMode:Byte;
 AHFogStart:Word;
 AHFogMode:Byte;
 AFogDepthFactor:Single;
 AFogBackR:Byte;
 AFogBackG:Byte;
 AFogBackB:Byte;
 AFogBackA:Byte;
 ACloudFogBackColorR:Byte;
 ACloudFogBackColorG:Byte;
 ACloudFogBackColorB:Byte;
 ACloudFogBackColorA:Byte;
 ASpaceHeightScale:Single;
 AFogExpDepthFactor:Single);
 end;
 TEnvironmentColourTableView=class(TObject)
 public
 Name:AnsiString;
 Items:array[0..23]of TEnvironmentColourItemView;
 function ItemForHour(Hour:Integer):TEnvironmentColourItemView;
 procedure ResetDefaults;
 procedure LoadFromResource(const FileName:AnsiString);
 end;
function MakeRGBA(R,G,B,A:Byte):TRGBA8;
implementation
function MakeRGBA(R,G,B,A:Byte):TRGBA8;
begin Result.R:=R;Result.G:=G;Result.B:=B;Result.A:=A;end;
procedure TEnvironmentColourItemView.Initialise(
 ASkyDomeTopR:Byte;
 ASkyDomeTopG:Byte;
 ASkyDomeTopB:Byte;
 ASkyDomeTopA:Byte;
 ASkyDomeHorizonR:Byte;
 ASkyDomeHorizonG:Byte;
 ASkyDomeHorizonB:Byte;
 ASkyDomeHorizonA:Byte;
 AFogR:Byte;
 AFogG:Byte;
 AFogB:Byte;
 AFogA:Byte;
 AAmbientR:Byte;
 AAmbientG:Byte;
 AAmbientB:Byte;
 AAmbientA:Byte;
 ACloudFogColorR:Byte;
 ACloudFogColorG:Byte;
 ACloudFogColorB:Byte;
 ACloudFogColorA:Byte;
 ACloudColorR:Byte;
 ACloudColorG:Byte;
 ACloudColorB:Byte;
 ACloudColorA:Byte;
 ALSAmbientR:Byte;
 ALSAmbientG:Byte;
 ALSAmbientB:Byte;
 ALSAmbientA:Byte;
 ALSDiffuseR:Byte;
 ALSDiffuseG:Byte;
 ALSDiffuseB:Byte;
 ALSDiffuseA:Byte;
 ALSSpecularR:Byte;
 ALSSpecularG:Byte;
 ALSSpecularB:Byte;
 ALSSpecularA:Byte;
 AMoonAmbientR:Byte;
 AMoonAmbientG:Byte;
 AMoonAmbientB:Byte;
 AMoonAmbientA:Byte;
 AMoonDiffuseR:Byte;
 AMoonDiffuseG:Byte;
 AMoonDiffuseB:Byte;
 AMoonDiffuseA:Byte;
 AMoonSpecularR:Byte;
 AMoonSpecularG:Byte;
 AMoonSpecularB:Byte;
 AMoonSpecularA:Byte;
 AShadowBlendingDiffuseR:Byte;
 AShadowBlendingDiffuseG:Byte;
 AShadowBlendingDiffuseB:Byte;
 AShadowBlendingDiffuseA:Byte;
 AFogStart:Word;
 AFogEnd:Word;
 AFogMode:Byte;
 AHFogStart:Word;
 AHFogMode:Byte;
 AFogDepthFactor:Single;
 AFogBackR:Byte;
 AFogBackG:Byte;
 AFogBackB:Byte;
 AFogBackA:Byte;
 ACloudFogBackColorR:Byte;
 ACloudFogBackColorG:Byte;
 ACloudFogBackColorB:Byte;
 ACloudFogBackColorA:Byte;
 ASpaceHeightScale:Single;
 AFogExpDepthFactor:Single);
begin
 SkyDomeTop:=MakeRGBA(ASkyDomeTopR,ASkyDomeTopG,ASkyDomeTopB,ASkyDomeTopA);
 SkyDomeHorizon:=MakeRGBA(ASkyDomeHorizonR,ASkyDomeHorizonG,ASkyDomeHorizonB,ASkyDomeHorizonA);
 Fog:=MakeRGBA(AFogR,AFogG,AFogB,AFogA);
 Ambient:=MakeRGBA(AAmbientR,AAmbientG,AAmbientB,AAmbientA);
 CloudFogColor:=MakeRGBA(ACloudFogColorR,ACloudFogColorG,ACloudFogColorB,ACloudFogColorA);
 CloudColor:=MakeRGBA(ACloudColorR,ACloudColorG,ACloudColorB,ACloudColorA);
 LSAmbient:=MakeRGBA(ALSAmbientR,ALSAmbientG,ALSAmbientB,ALSAmbientA);
 LSDiffuse:=MakeRGBA(ALSDiffuseR,ALSDiffuseG,ALSDiffuseB,ALSDiffuseA);
 LSSpecular:=MakeRGBA(ALSSpecularR,ALSSpecularG,ALSSpecularB,ALSSpecularA);
 MoonAmbient:=MakeRGBA(AMoonAmbientR,AMoonAmbientG,AMoonAmbientB,AMoonAmbientA);
 MoonDiffuse:=MakeRGBA(AMoonDiffuseR,AMoonDiffuseG,AMoonDiffuseB,AMoonDiffuseA);
 MoonSpecular:=MakeRGBA(AMoonSpecularR,AMoonSpecularG,AMoonSpecularB,AMoonSpecularA);
 ShadowBlendingDiffuse:=MakeRGBA(AShadowBlendingDiffuseR,AShadowBlendingDiffuseG,AShadowBlendingDiffuseB,AShadowBlendingDiffuseA);
 FogStart:=AFogStart;
 FogEnd:=AFogEnd;
 FogMode:=AFogMode;
 HFogStart:=AHFogStart;
 HFogMode:=AHFogMode;
 FogDepthFactor:=AFogDepthFactor;
 FogBack:=MakeRGBA(AFogBackR,AFogBackG,AFogBackB,AFogBackA);
 CloudFogBackColor:=MakeRGBA(ACloudFogBackColorR,ACloudFogBackColorG,ACloudFogBackColorB,ACloudFogBackColorA);
 SpaceHeightScale:=ASpaceHeightScale;
 FogExpDepthFactor:=AFogExpDepthFactor;
end;
function TEnvironmentColourTableView.ItemForHour(Hour:Integer):TEnvironmentColourItemView;
begin Result:=Items[Hour mod 24];end;
procedure TEnvironmentColourTableView.ResetDefaults;
begin
 { Hour 00 }
 ItemForHour(0).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 01 }
 ItemForHour(1).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 02 }
 ItemForHour(2).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 03 }
 ItemForHour(3).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 04 }
 ItemForHour(4).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 05 }
 ItemForHour(5).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 06 }
 ItemForHour(6).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 07 }
 ItemForHour(7).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 08 }
 ItemForHour(8).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 09 }
 ItemForHour(9).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 10 }
 ItemForHour(10).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 11 }
 ItemForHour(11).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 12 }
 ItemForHour(12).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 13 }
 ItemForHour(13).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 14 }
 ItemForHour(14).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 15 }
 ItemForHour(15).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 16 }
 ItemForHour(16).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 17 }
 ItemForHour(17).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 18 }
 ItemForHour(18).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 19 }
 ItemForHour(19).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 20 }
 ItemForHour(20).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 21 }
 ItemForHour(21).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 22 }
 ItemForHour(22).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 { Hour 23 }
 ItemForHour(23).Initialise(
  255,255,255,255,49,126,206,255,
  140,160,180,3,128,128,128,255,
  255,255,255,255,255,255,255,255,
  0,0,0,255,255,255,255,255,
  0,0,0,255,0,0,0,255,
  255,255,255,255,0,0,0,255,
  128,128,128,255,20,50,0,20,
  0,1.0,140,160,180,3,255,255,
  255,255,1.0,1.0);
 Name:='';
end;
procedure TEnvironmentColourItemView.LoadFromValues(Values:TOpaqueNativeValueMap);
var Parts:TStringList;
begin
 if Values<>nil then begin
  Parts:=TStringList.Create;
  Parts.CommaText:=NativeReadText(Values,'SkyDomeHorizon','');
  if Parts.Count>=4 then
   SkyDomeHorizon:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'SkyDomeTop','');
  if Parts.Count>=4 then
   SkyDomeTop:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'Fog','');
  if Parts.Count>=4 then
   Fog:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'Ambient','');
  if Parts.Count>=4 then
   Ambient:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'CloudFogColor','');
  if Parts.Count>=4 then
   CloudFogColor:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'CloudColor','');
  if Parts.Count>=4 then
   CloudColor:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'LSAmbient','');
  if Parts.Count>=4 then
   LSAmbient:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'LSDiffuse','');
  if Parts.Count>=4 then
   LSDiffuse:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'LSSpecular','');
  if Parts.Count>=4 then
   LSSpecular:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'MoonAmbient','');
  if Parts.Count>=4 then
   MoonAmbient:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'MoonDiffuse','');
  if Parts.Count>=4 then
   MoonDiffuse:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'MoonSpecular','');
  if Parts.Count>=4 then
   MoonSpecular:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'ShadowBlendingDiffuse','');
  if Parts.Count>=4 then
   ShadowBlendingDiffuse:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  FogStart:=NativeReadWord(Values,'FogStart',0);
  FogEnd:=NativeReadWord(Values,'FogEnd',0);
  FogMode:=NativeReadByte(Values,'FogMode',0);
  HFogStart:=NativeReadWord(Values,'HFogStart',0);
  HFogMode:=NativeReadByte(Values,'HFogMode',0);
  Name:=NativeReadText(Values,'Name','');
  FogDepthFactor:=NativeReadSingle(Values,'FogDepthFactor',0.800000011920929);
  Parts.CommaText:=NativeReadText(Values,'FogBack','');
  if Parts.Count>=4 then
   FogBack:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  Parts.CommaText:=NativeReadText(Values,'CloudFogBackColor','');
  if Parts.Count>=4 then
   CloudFogBackColor:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
  SpaceHeightScale:=NativeReadSingle(Values,'SpaceHeightScale',1.0);
  FogExpDepthFactor:=NativeReadSingle(Values,'FogExpDepthFactor',1.0);
  Parts.Free;
 end;
end;
procedure TEnvironmentColourTableView.LoadFromResource(const FileName:AnsiString);
var Stream:TStream;Lines,Parts:TStringList;Hour:Integer;
begin
 if NativeResourceExists(FileName)then begin
  Name:=FileName;
  Lines:=TStringList.Create;
  Parts:=TStringList.Create;
  Stream:=NativeOpenResource(FileName,0,0);
  if Stream<>nil then Lines.LoadFromStream(Stream);
  for Hour:=0 to Lines.Count-1 do
   if Hour<24 then begin
    Parts.Clear;
    Parts.CommaText:=Lines[Hour];
   if Parts.Count>=4 then
    ItemForHour(Hour).SkyDomeHorizon:=MakeRGBA(StrToInt(Parts[0]),StrToInt(Parts[1]),StrToInt(Parts[2]),StrToInt(Parts[3]));
   if Parts.Count>=8 then
    ItemForHour(Hour).SkyDomeTop:=MakeRGBA(StrToInt(Parts[4]),StrToInt(Parts[5]),StrToInt(Parts[6]),StrToInt(Parts[7]));
   if Parts.Count>=12 then
    ItemForHour(Hour).Fog:=MakeRGBA(StrToInt(Parts[8]),StrToInt(Parts[9]),StrToInt(Parts[10]),StrToInt(Parts[11]));
   if Parts.Count>=16 then
    ItemForHour(Hour).Ambient:=MakeRGBA(StrToInt(Parts[12]),StrToInt(Parts[13]),StrToInt(Parts[14]),StrToInt(Parts[15]));
   if Parts.Count>=20 then
    ItemForHour(Hour).CloudFogColor:=MakeRGBA(StrToInt(Parts[16]),StrToInt(Parts[17]),StrToInt(Parts[18]),StrToInt(Parts[19]));
   if Parts.Count>=24 then
    ItemForHour(Hour).CloudColor:=MakeRGBA(StrToInt(Parts[20]),StrToInt(Parts[21]),StrToInt(Parts[22]),StrToInt(Parts[23]));
   if Parts.Count>=28 then
    ItemForHour(Hour).LSAmbient:=MakeRGBA(StrToInt(Parts[24]),StrToInt(Parts[25]),StrToInt(Parts[26]),StrToInt(Parts[27]));
   if Parts.Count>=32 then
    ItemForHour(Hour).LSDiffuse:=MakeRGBA(StrToInt(Parts[28]),StrToInt(Parts[29]),StrToInt(Parts[30]),StrToInt(Parts[31]));
   if Parts.Count>=36 then
    ItemForHour(Hour).LSSpecular:=MakeRGBA(StrToInt(Parts[32]),StrToInt(Parts[33]),StrToInt(Parts[34]),StrToInt(Parts[35]));
   if Parts.Count>=40 then
    ItemForHour(Hour).MoonAmbient:=MakeRGBA(StrToInt(Parts[36]),StrToInt(Parts[37]),StrToInt(Parts[38]),StrToInt(Parts[27]));
   if Parts.Count>=44 then
    ItemForHour(Hour).MoonDiffuse:=MakeRGBA(StrToInt(Parts[40]),StrToInt(Parts[41]),StrToInt(Parts[42]),StrToInt(Parts[43]));
   if Parts.Count>=48 then
    ItemForHour(Hour).MoonSpecular:=MakeRGBA(StrToInt(Parts[44]),StrToInt(Parts[45]),StrToInt(Parts[46]),StrToInt(Parts[47]));
   if Parts.Count>=52 then
    ItemForHour(Hour).ShadowBlendingDiffuse:=MakeRGBA(StrToInt(Parts[48]),StrToInt(Parts[49]),StrToInt(Parts[50]),StrToInt(Parts[51]));
   if Parts.Count>=53 then
    ItemForHour(Hour).FogStart:=StrToInt(Parts[52]);
   if Parts.Count>=54 then
    ItemForHour(Hour).FogEnd:=StrToInt(Parts[53]);
   if Parts.Count>=55 then
    ItemForHour(Hour).FogMode:=StrToInt(Parts[54]);
   if Parts.Count>=56 then
    ItemForHour(Hour).HFogStart:=StrToInt(Parts[55]);
   if Parts.Count>=57 then
    ItemForHour(Hour).HFogMode:=StrToInt(Parts[56]);
   if Parts.Count>=58 then
    ItemForHour(Hour).FogDepthFactor:=NativeTextToFloat(Parts[57],0.8)
   else ItemForHour(Hour).FogDepthFactor:=0.8;
   if Parts.Count>=62 then
    ItemForHour(Hour).FogBack:=MakeRGBA(StrToInt(Parts[58]),StrToInt(Parts[59]),StrToInt(Parts[60]),StrToInt(Parts[61]))
   else ItemForHour(Hour).FogBack:=ItemForHour(Hour).Fog;
   if Parts.Count>=66 then
    ItemForHour(Hour).CloudFogBackColor:=MakeRGBA(StrToInt(Parts[62]),StrToInt(Parts[63]),StrToInt(Parts[64]),StrToInt(Parts[65]))
   else ItemForHour(Hour).CloudFogBackColor:=ItemForHour(Hour).CloudFogColor;
   if Parts.Count>=67 then
    ItemForHour(Hour).SpaceHeightScale:=NativeTextToFloat(Parts[66],1.0)
   else ItemForHour(Hour).SpaceHeightScale:=1.0;
   if Parts.Count>=68 then
    ItemForHour(Hour).FogExpDepthFactor:=NativeTextToFloat(Parts[67],1.0)
   else ItemForHour(Hour).FogExpDepthFactor:=1.0;
   end;
  Lines.Free;
  Parts.Free;
  Stream.Free;
 end;
end;
end.
