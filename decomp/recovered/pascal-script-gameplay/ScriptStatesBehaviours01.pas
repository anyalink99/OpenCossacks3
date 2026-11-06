unit ScriptStatesBehaviours01;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
function GetPFXPerlinPFXManagerTexMapSize(const managername:AnsiString):Integer;stdcall;
procedure SetPFXPerlinPFXManagerTexMapSize(const managername:AnsiString;val:Integer);stdcall;
function GetPFXPerlinPFXManagerSmoothness(const managername:AnsiString):Single;stdcall;
procedure SetPFXPerlinPFXManagerSmoothness(const managername:AnsiString;val:Single);stdcall;
function GetPFXPerlinPFXManagerBrightness(const managername:AnsiString):Single;stdcall;
procedure SetPFXPerlinPFXManagerBrightness(const managername:AnsiString;val:Single);stdcall;
function GetPFXPerlinPFXManagerGamma(const managername:AnsiString):Single;stdcall;
procedure SetPFXPerlinPFXManagerGamma(const managername:AnsiString;val:Single);stdcall;
function GetPFXPerlinPFXManagerNoiseSeed(const managername:AnsiString):Integer;stdcall;
procedure SetPFXPerlinPFXManagerNoiseSeed(const managername:AnsiString;val:Integer);stdcall;
function GetPFXPerlinPFXManagerNoiseScale(const managername:AnsiString):Integer;stdcall;
procedure SetPFXPerlinPFXManagerNoiseScale(const managername:AnsiString;val:Integer);stdcall;
function GetPFXPerlinPFXManagerNoiseAmplitude(const managername:AnsiString):Integer;stdcall;
procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername:AnsiString;val:Integer);stdcall;
function GetPFXTracerFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
function GetPFXFountainFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
function GetPFXTrailFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
function GetPFXAtmosphereFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
function GetPFXSpriteFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
function GetPFXAnimatedSpriteFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
function GetPFXThorFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
function GetPFXThorFXManagerMaxPoints(const managername:AnsiString):Integer;stdcall;
procedure SetPFXThorFXManagerMaxPoints(const managername:AnsiString;val:Integer);stdcall;
function GetPFXFireFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
function GetPFXFireFXManagerParticleCount(const managername:AnsiString):Integer;stdcall;
function GetPFXFireFXManagerMaxParticles(const managername:AnsiString):Integer;stdcall;
procedure SetPFXFireFXManagerMaxParticles(const managername:AnsiString;val:Integer);stdcall;
function GetPFXFireFXManagerParticleSize(const managername:AnsiString):Single;stdcall;
procedure SetPFXFireFXManagerParticleSize(const managername:AnsiString;val:Single);stdcall;
procedure SetPFXFireFXManagerInnerColor(const managername:AnsiString;r:Single;g:Single;b:Single;a:Single);stdcall;
procedure SetPFXFireFXManagerOuterColor(const managername:AnsiString;r:Single;g:Single;b:Single;a:Single);stdcall;
function GetPFXFireFXManagerFireDensity(const managername:AnsiString):Single;stdcall;
procedure SetPFXFireFXManagerFireDensity(const managername:AnsiString;val:Single);stdcall;
function GetPFXFireFXManagerFireEvaporation(const managername:AnsiString):Single;stdcall;
procedure SetPFXFireFXManagerFireEvaporation(const managername:AnsiString;val:Single);stdcall;
function GetPFXFireFXManagerFireCrown(const managername:AnsiString):Single;stdcall;
procedure SetPFXFireFXManagerFireCrown(const managername:AnsiString;val:Single);stdcall;
function GetPFXFireFXManagerParticleLife(const managername:AnsiString):Integer;stdcall;
procedure SetPFXFireFXManagerParticleLife(const managername:AnsiString;val:Integer);stdcall;
implementation
{ Script:  function GetPFXPerlinPFXManagerTexMapSize(const managername: String): Integer }
function GetPFXPerlinPFXManagerTexMapSize(const managername:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField108_Integer(PField10_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetPFXPerlinPFXManagerTexMapSize(const managername: String; const val: Integer) }
procedure SetPFXPerlinPFXManagerTexMapSize(const managername:AnsiString;val:Integer);stdcall;
var Obj:PBorrowed006DF404;
begin
 Obj:=PBorrowed006DF404(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Obj^.At10.Invoke(val);
end;

{ Script:  function GetPFXPerlinPFXManagerSmoothness(const managername: String): Float }
function GetPFXPerlinPFXManagerSmoothness(const managername:AnsiString):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField118_Single(PField10_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetPFXPerlinPFXManagerSmoothness(const managername: String; const val: Float) }
procedure SetPFXPerlinPFXManagerSmoothness(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PReceiver10_M0050C19C_Void_Pointer_Single(Obj)^.Value.Invoke(val);
end;

{ Script:  function GetPFXPerlinPFXManagerBrightness(const managername: String): Float }
function GetPFXPerlinPFXManagerBrightness(const managername:AnsiString):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField11C_Single(PField10_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetPFXPerlinPFXManagerBrightness(const managername: String; const val: Float) }
procedure SetPFXPerlinPFXManagerBrightness(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PReceiver10_M0050C1D8_Void_Pointer_Single(Obj)^.Value.Invoke(val);
end;

{ Script:  function GetPFXPerlinPFXManagerGamma(const managername: String): Float }
function GetPFXPerlinPFXManagerGamma(const managername:AnsiString):Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField120_Single(PField10_Pointer(Obj)^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetPFXPerlinPFXManagerGamma(const managername: String; const val: Float) }
procedure SetPFXPerlinPFXManagerGamma(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then PReceiver10_M0050C214_Void_Pointer_Single(Obj)^.Value.Invoke(val);
end;

{ Script:  function GetPFXPerlinPFXManagerNoiseSeed(const managername: String): Integer }
function GetPFXPerlinPFXManagerNoiseSeed(const managername:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField10C_Integer(PField10_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetPFXPerlinPFXManagerNoiseSeed(const managername: String; const val: Integer) }
procedure SetPFXPerlinPFXManagerNoiseSeed(const managername:AnsiString;val:Integer);stdcall;
var Obj:PBorrowed006DF628;
begin
 Obj:=PBorrowed006DF628(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Obj^.At10.Invoke(val);
end;

{ Script:  function GetPFXPerlinPFXManagerNoiseScale(const managername: String): Integer }
function GetPFXPerlinPFXManagerNoiseScale(const managername:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField110_Integer(PField10_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetPFXPerlinPFXManagerNoiseScale(const managername: String; const val: Integer) }
procedure SetPFXPerlinPFXManagerNoiseScale(const managername:AnsiString;val:Integer);stdcall;
var Obj:PBorrowed006DF6A8;
begin
 Obj:=PBorrowed006DF6A8(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Obj^.At10.Invoke(val);
end;

{ Script:  function GetPFXPerlinPFXManagerNoiseAmplitude(const managername: String): Integer }
function GetPFXPerlinPFXManagerNoiseAmplitude(const managername:AnsiString):Integer;stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Result:=PField114_Integer(PField10_Pointer(Obj)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername: String; const val: Integer) }
procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername:AnsiString;val:Integer);stdcall;
var Obj:PBorrowed006DF728;
begin
 Obj:=PBorrowed006DF728(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if (Obj<>nil) and (N0075F3C0_Byte_Pointer(Obj)=1) then Obj^.At10.Invoke(val);
end;

{ Script:  function GetPFXTracerFXManagerExisted(const managername: String): Boolean }
function GetPFXTracerFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result:=N007608C4_Boolean_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
end;

{ Script:  function GetPFXFountainFXManagerExisted(const managername: String): Boolean }
function GetPFXFountainFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result:=N00760904_Boolean_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
end;

{ Script:  function GetPFXTrailFXManagerExisted(const managername: String): Boolean }
function GetPFXTrailFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result:=N00760924_Boolean_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
end;

{ Script:  function GetPFXAtmosphereFXManagerExisted(const managername: String): Boolean }
function GetPFXAtmosphereFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result:=N00760944_Boolean_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
end;

{ Script:  function GetPFXSpriteFXManagerExisted(const managername: String): Boolean }
function GetPFXSpriteFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result:=N00760964_Boolean_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
end;

{ Script:  function GetPFXAnimatedSpriteFXManagerExisted(const managername: String): Boolean }
function GetPFXAnimatedSpriteFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result:=N00760984_Boolean_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
end;

{ Script:  function GetPFXThorFXManagerExisted(const managername: String): Boolean }
function GetPFXThorFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result:=N007608E4_Boolean_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
end;

{ Script:  function GetPFXThorFXManagerMaxPoints(const managername: String): Integer }
function GetPFXThorFXManagerMaxPoints(const managername:AnsiString):Integer;stdcall;
label Missing;
var Obj:PBorrowed006DF900;
begin
 Obj:=PBorrowed006DF900(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>4)) then goto Missing;
 Result:=PField3C_Integer(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0;
end;

{ Script: procedure SetPFXThorFXManagerMaxPoints(const managername: String; const val: Integer) }
procedure SetPFXThorFXManagerMaxPoints(const managername:AnsiString;val:Integer);stdcall;
var Obj:PBorrowed006DF940;
begin
 Obj:=PBorrowed006DF940(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>4) then begin Obj^.At10.Invoke(val); end; end;
end;

{ Script:  function GetPFXFireFXManagerExisted(const managername: String): Boolean }
function GetPFXFireFXManagerExisted(const managername:AnsiString):Boolean;stdcall;
begin

 Result:=N007608A4_Boolean_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
end;

{ Script:  function GetPFXFireFXManagerParticleCount(const managername: String): Integer }
function GetPFXFireFXManagerParticleCount(const managername:AnsiString):Integer;stdcall;
label Missing;
var Obj:PBorrowed006DF9A0;
begin
 Obj:=PBorrowed006DF9A0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField64_Integer(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0;
end;

{ Script:  function GetPFXFireFXManagerMaxParticles(const managername: String): Integer }
function GetPFXFireFXManagerMaxParticles(const managername:AnsiString):Integer;stdcall;
label Missing;
var Obj:PBorrowed006DFB88;
begin
 Obj:=PBorrowed006DFB88(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField44_Integer(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0;
end;

{ Script: procedure SetPFXFireFXManagerMaxParticles(const managername: String; const val: Integer) }
procedure SetPFXFireFXManagerMaxParticles(const managername:AnsiString;val:Integer);stdcall;
var Obj:PBorrowed006DFBC8;
begin
 Obj:=PBorrowed006DFBC8(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin Obj^.At10.Invoke(val); end; end;
end;

{ Script:  function GetPFXFireFXManagerParticleSize(const managername: String): Float }
function GetPFXFireFXManagerParticleSize(const managername:AnsiString):Single;stdcall;
label Missing;
var Obj:PBorrowed006DFC08;
begin
 Obj:=PBorrowed006DFC08(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField4C_Single(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0.0;
end;

{ Script: procedure SetPFXFireFXManagerParticleSize(const managername: String; const val: Float) }
procedure SetPFXFireFXManagerParticleSize(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField4C_Single(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script: procedure SetPFXFireFXManagerInnerColor(const managername: String; r, g, b, a: Float) }
procedure SetPFXFireFXManagerInnerColor(const managername:AnsiString;r:Single;g:Single;b:Single;a:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin N004E9BF0_Void_Pointer_Single_Single_Single_Single(PField68_Pointer(PField10_Pointer(Obj)^.Value)^.Value,r,g,b,a); end; end;
end;

{ Script: procedure SetPFXFireFXManagerOuterColor(const managername: String; r, g, b, a: Float) }
procedure SetPFXFireFXManagerOuterColor(const managername:AnsiString;r:Single;g:Single;b:Single;a:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin N004E9BF0_Void_Pointer_Single_Single_Single_Single(PField6C_Pointer(PField10_Pointer(Obj)^.Value)^.Value,r,g,b,a); end; end;
end;

{ Script:  function GetPFXFireFXManagerFireDensity(const managername: String): Float }
function GetPFXFireFXManagerFireDensity(const managername:AnsiString):Single;stdcall;
label Missing;
var Obj:PBorrowed006DFE14;
begin
 Obj:=PBorrowed006DFE14(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField50_Single(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0.0;
end;

{ Script: procedure SetPFXFireFXManagerFireDensity(const managername: String; const val: Float) }
procedure SetPFXFireFXManagerFireDensity(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField50_Single(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script:  function GetPFXFireFXManagerFireEvaporation(const managername: String): Float }
function GetPFXFireFXManagerFireEvaporation(const managername:AnsiString):Single;stdcall;
label Missing;
var Obj:PBorrowed006DFE98;
begin
 Obj:=PBorrowed006DFE98(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField54_Single(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0.0;
end;

{ Script: procedure SetPFXFireFXManagerFireEvaporation(const managername: String; const val: Float) }
procedure SetPFXFireFXManagerFireEvaporation(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField54_Single(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script:  function GetPFXFireFXManagerFireCrown(const managername: String): Float }
function GetPFXFireFXManagerFireCrown(const managername:AnsiString):Single;stdcall;
label Missing;
var Obj:PBorrowed006DFF1C;
begin
 Obj:=PBorrowed006DFF1C(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField58_Single(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0.0;
end;

{ Script: procedure SetPFXFireFXManagerFireCrown(const managername: String; const val: Float) }
procedure SetPFXFireFXManagerFireCrown(const managername:AnsiString;val:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField58_Single(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

{ Script:  function GetPFXFireFXManagerParticleLife(const managername: String): Integer }
function GetPFXFireFXManagerParticleLife(const managername:AnsiString):Integer;stdcall;
label Missing;
var Obj:PBorrowed006DFFA0;
begin
 Obj:=PBorrowed006DFFA0(N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername));
 if not (Obj<>nil) then goto Missing;
 if not (not (N0075F3C0_Byte_Pointer(Obj)<>2)) then goto Missing;
 Result:=PField48_Integer(Obj^.At10)^.Value;
 Exit;
Missing: Result:=0;
end;

{ Script: procedure SetPFXFireFXManagerParticleLife(const managername: String; const val: Integer) }
procedure SetPFXFireFXManagerParticleLife(const managername:AnsiString;val:Integer);stdcall;
var Obj:Pointer;
begin
 Obj:=N0076046C_Pointer_Pointer_AnsiString(PField88_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,managername);
 if Obj<>nil then begin if not (N0075F3C0_Byte_Pointer(Obj)<>2) then begin PField48_Integer(PField10_Pointer(Obj)^.Value)^.Value:=val; end; end;
end;

end.
