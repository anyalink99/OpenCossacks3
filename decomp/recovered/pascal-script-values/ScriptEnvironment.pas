unit ScriptEnvironment;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ValueViews,ValueNative;
procedure SetAirWindVector(x:Single;y:Single;z:Single);stdcall;
procedure GetAirWindVector(var x:Single;var y:Single;var z:Single);stdcall;
procedure SetAirWindVectorTarget(x:Single;y:Single;z:Single);stdcall;
procedure GetAirWindVectorTarget(var x:Single;var y:Single;var z:Single);stdcall;
function GetParticleCubeNameByIndex(index:Integer):AnsiString;stdcall;
function GetParticleCubeIndexByName(const name:AnsiString):Integer;stdcall;
procedure SetLensFlareFileName(filename:AnsiString);stdcall;
function GetLightPatternID(index:Integer):AnsiString;stdcall;
function WaterFieldGetIndexByName(const name:AnsiString):Integer;stdcall;
function WaterFieldGetNameByIndex(index:Integer):AnsiString;stdcall;
procedure WaterFieldSetCoord(index:Integer;tx:Single;tz:Single;bx:Single;bz:Single;offsety:Single);stdcall;
procedure WaterFieldSetName(index:Integer;const name:AnsiString);stdcall;
procedure WaterFieldSetPosition(index:Integer;x:Single;y:Single;z:Single);stdcall;
procedure WaterFieldSetOffsetY(index:Integer;offsety:Single);stdcall;
procedure WaterFieldGetOffsetY(index:Integer;var offsety:Single);stdcall;
implementation
{ procedure SetAirWindVector(x: Float; y: Float; z: Float) }
procedure SetAirWindVector(x:Single;y:Single;z:Single);stdcall;
label Missing;
var Vector0:TVector4;
begin
 if (PFieldB0_Cardinal(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 Vector0.X:=x;
 Vector0.Y:=y;
 Vector0.Z:=z;
 N0058EC10_Void_Pointer_Pointer(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,@Vector0);
 Missing:
 ;
end;

{ procedure GetAirWindVector(var x, y, z: Float) }
procedure GetAirWindVector(var x:Single;var y:Single;var z:Single);stdcall;
label Missing;
var Bits0:Integer absolute x;Bits1:Integer absolute y;Bits2:Integer absolute z;
begin
 if (PFieldB0_Cardinal(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 Bits0:=PField18_Integer(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
 Bits1:=PField1C_Integer(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
 Bits2:=PField20_Integer(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
 Missing:
 ;
end;

{ procedure SetAirWindVectorTarget(x: Float; y: Float; z: Float) }
procedure SetAirWindVectorTarget(x:Single;y:Single;z:Single);stdcall;
label Missing;
var Vector0:TVector4;
begin
 if (PFieldB0_Cardinal(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 Vector0.X:=x;
 Vector0.Y:=y;
 Vector0.Z:=z;
 N0058EC20_Void_Pointer_Pointer(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,@Vector0);
 Missing:
 ;
end;

{ procedure GetAirWindVectorTarget(var x, y, z: Float) }
procedure GetAirWindVectorTarget(var x:Single;var y:Single;var z:Single);stdcall;
label Missing;
var Bits0:Integer absolute x;Bits1:Integer absolute y;Bits2:Integer absolute z;
begin
 if (PFieldB0_Cardinal(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 Bits0:=PField28_Integer(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
 Bits1:=PField2C_Integer(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
 Bits2:=PField30_Integer(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
 Missing:
 ;
end;

{  function GetParticleCubeNameByIndex(index: Integer): String }
function GetParticleCubeNameByIndex(index:Integer):AnsiString;stdcall;
label Missing;
var Owner0:TBorrowed_Keeper_60368C_Owner0;
begin
 Result:='';
 if (PFieldC8_Cardinal(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 Owner0:=TBorrowed_Keeper_60368C_Owner0(N00596DB0_Pointer_Pointer_Integer(PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,index));
 if Owner0=nil then goto Missing;
 Result:=Owner0.FieldA0;
 Missing:
 ;
end;

{  function GetParticleCubeIndexByName(const name: String): Integer }
function GetParticleCubeIndexByName(const name:AnsiString):Integer;stdcall;
label Missing;
begin
 Result:=-1;
 if (PFieldC8_Cardinal(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value=0) then goto Missing;
 Result:=N00596DC4_Integer_Pointer_AnsiString(PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);
 Missing:
 ;
end;

{ procedure SetLensFlareFileName(filename : String) }
procedure SetLensFlareFileName(filename:AnsiString);stdcall;
label Missing;
var Value0:Pointer;
begin
 Value0:=N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if (Value0=nil) then goto Missing;
 N0059EA68_Void_Pointer_AnsiString(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs),filename);
 Missing:
 ;
end;

{  function GetLightPatternID(index : Integer) : String }
function GetLightPatternID(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Input0:Integer;
begin
 Input0:=index;
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N00425DDC_Integer_Pointer(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Result:=PFieldC_AnsiString(N007E9E34_Pointer_Pointer_Integer(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0))^.Value;
 goto Branch1;
 Missing:
 Result:='';
 Branch1:
 ;
end;

{  function WaterFieldGetIndexByName(const name : String) : Integer }
function WaterFieldGetIndexByName(const name:AnsiString):Integer;stdcall;
label Missing,Branch1;
begin
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 Result:=N0073B9A8_Integer_Pointer_AnsiString(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,name);
 goto Branch1;
 Missing:
 Result:=-1;
 Branch1:
 ;
end;

{  function WaterFieldGetNameByIndex(const index : Integer) : String }
function WaterFieldGetNameByIndex(index:Integer):AnsiString;stdcall;
label Missing,Branch1;
var Input0:Integer;
begin
 Input0:=index;
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N0073B8DC_Integer_Pointer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Result:=PFieldA0_AnsiString(N0073B9F8_Pointer_Pointer_Integer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0))^.Value;
 goto Branch1;
 Missing:
 Result:='';
 Branch1:
 ;
end;

{ procedure WaterFieldSetCoord(const index : Integer; const tx, tz, bx, bz, offsety : Float) }
procedure WaterFieldSetCoord(index:Integer;tx:Single;tz:Single;bx:Single;bz:Single;offsety:Single);stdcall;
label Missing;
var Input0:Integer;Owner1:PKeeper_603DC8_Owner1;
begin
 Input0:=index;
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N0073B8DC_Integer_Pointer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Owner1:=PKeeper_603DC8_Owner1(N0073B9F8_Pointer_Pointer_Integer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0));
 N0073B57C_Void_Pointer_Single_Single_Single_Single(Owner1,tx,tz,bx,bz);
 N0073AB50_Void_Pointer_Single(Owner1,offsety);
 Missing:
 ;
end;

{ procedure WaterFieldSetName(const index : Integer; const name : String) }
procedure WaterFieldSetName(index:Integer;const name:AnsiString);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0:=index;
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N0073B8DC_Integer_Pointer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 PFieldA0_AnsiString(N0073B9F8_Pointer_Pointer_Integer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0))^.Value:=name;
 Missing:
 ;
end;

{ procedure WaterFieldSetPosition(const index : Integer; const x, y, z : Float) }
procedure WaterFieldSetPosition(index:Integer;x:Single;y:Single;z:Single);stdcall;
label Missing;
var Input0:Integer;Owner1:TBorrowed_Keeper_603F30_Owner1;
begin
 Input0:=index;
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N0073B8DC_Integer_Pointer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 Owner1:=TBorrowed_Keeper_603F30_Owner1(N0073B9F8_Pointer_Pointer_Integer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0));
 N00890D34_Void_Pointer_Integer_Single(Owner1.Field44,0,x);
 N00890D34_Void_Pointer_Integer_Single(Owner1.Field44,1,y);
 N00890D34_Void_Pointer_Integer_Single(Owner1.Field44,2,z);
 Missing:
 ;
end;

{ procedure WaterFieldSetOffsetY(const index : Integer; const offsety : Float) }
procedure WaterFieldSetOffsetY(index:Integer;offsety:Single);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0:=index;
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N0073B8DC_Integer_Pointer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 N0073AB50_Void_Pointer_Single(N0073B9F8_Pointer_Pointer_Integer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0),offsety);
 Missing:
 ;
end;

{ procedure WaterFieldGetOffsetY(const index : Integer; var offsety : Float) }
procedure WaterFieldGetOffsetY(index:Integer;var offsety:Single);stdcall;
label Missing;
var Input0:Integer;
begin
 Input0:=index;
 if (PField4C_Cardinal(N00705944_Pointer_NoArgs)^.Value=0) then goto Missing;
 if (Input0<0) then goto Missing;
 if (Input0>=N0073B8DC_Integer_Pointer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)) then goto Missing;
 offsety:=N0073AB78_Single_Pointer(N0073B9F8_Pointer_Pointer_Integer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,Input0));
 Missing:
 ;
end;
end.
