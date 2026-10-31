unit C3TerrainDeps;
interface
uses C3TerrainOSWModels,Classes,SysUtils,C3TerrainMesh;
type
 TInt4=object X,Y,Z,W:Integer;function CornerBits:Integer;end;TMask=packed record A,B,C,D:Byte;end;
 TGridEvent=procedure(Sender:TObject;X,Y:Integer;Flag:Byte)of object;
 TGrid=class Gap004:array[0..$1B]of Byte;OnChanged:TGridEvent;procedure Changed(X,Y:Integer;Flag:Byte);end;
 TDetailSetting=class;TSettingArray=array[0..MaxInt div 4-1]of TDetailSetting;PSettingArray=^TSettingArray;
 TNativeList=class Gap004:Integer;Data:PSettingArray;Count:Integer;end;
 TBound=record MinX,MinXValue,MaxX,MaxXValue,MinY,MinYValue,MaxY,MaxYValue:Single;end;
 TDetailSetting=class Gap004:array[0..$F]of Byte;Bounds:TBound;
 procedure SetDistance(Value:Single);end;
 TDetail=class Items:TNativeList;Bounds:TBound;function Item(Index:Integer):TDetailSetting;procedure Refresh;end;
 TProxy=class(C3TerrainMesh.TProxy)procedure SetDefinition(Value:TDefinition);end;
function ColorBytes(A,B,C,D:ShortInt):TInt4;
function Compatible(A,B:TMask):Boolean;
function CombineA(A,B:TMask):TMask;function CombineB(A,B:TMask):TMask;
function MaskWeight(Value:TMask):Integer;
function WithinBounds(Value,Minimum,Maximum:Integer):Boolean;
function MakeVector4(X,Y,Z,W:Single):TVector4;
procedure MakeHeights(X,Y,Z,W:Single;var Value:TVector4);
procedure MatchCorners(const A,B:TInt4;Mask:TMask;var Value:AnsiString);
function FlipCorner(Value:TMask):Byte;
function SpecialIndex(Value:AnsiString):Integer;
procedure UnregisterDefinition(Value:TDefinition;User:TObject);procedure RegisterDefinition(Value:TDefinition;User:TObject);
type TDefinitionMethods=class(C3TerrainMesh.TDefinition)
 procedure Reset;procedure SetResource(Value:TObject);procedure SetName(const Value:AnsiString);
 end;
 TDefinitionArray=array[0..MaxInt div 4-1]of TDefinitionMethods;PDefinitionArray=^TDefinitionArray;
 TDefinitionStore=class
 Unknown004:Integer;Patterns:array[0..112]of PDefinitionArray;Gap1CC:array[0..$1DB]of Byte;Resource:TObject;Gap3AC:array[0..7]of Byte;Initialized:Boolean;Gap3B5:array[0..$16]of Byte;Counts:array[0..112]of Byte;
 function BuildName:AnsiString;procedure Initialize;
 end;
implementation
procedure Boundary;begin raise Exception.Create('Retained terrain dependency boundary');end;
procedure TDefinitionMethods.Reset;begin Hit(3,Self,nil,0);end;
procedure TDefinitionMethods.SetResource(Value:TObject);begin Hit(4,Self,Value,0);end;
procedure TDefinitionMethods.SetName(const Value:AnsiString);begin Hit(5,Self,nil,0);Name:=Value;end;
function TDefinitionStore.BuildName:AnsiString;begin Hit(6,Self,nil,0);Result:=C3TerrainOSWModels.PatternName;end;
procedure TDefinitionStore.Initialize;
var I,J:Integer;
begin Initialized:=True;for I:=0 to 112 do for J:=0 to Counts[I]-1 do begin Patterns[I]^[J].Reset;Patterns[I]^[J].SetResource(Resource);Patterns[I]^[J].SetName(BuildName);end;end;
function MaskWeight(Value:TMask):Integer;begin Result:=0;if Value.A<>0 then Inc(Result);if Value.B<>0 then Inc(Result);if Value.C<>0 then Inc(Result);if Value.D<>0 then Inc(Result);end;
procedure UnregisterDefinition(Value:TDefinition;User:TObject);begin Hit(1,Value,User,0);end;
procedure RegisterDefinition(Value:TDefinition;User:TObject);begin Hit(2,Value,User,0);end;
function ColorBytes(A,B,C,D:ShortInt):TInt4;
var V:TInt4;begin V.X:=A;V.Y:=B;V.Z:=C;V.W:=D;Result:=V;end;
function Compatible(A,B:TMask):Boolean;
begin if((A.A<>B.A)and(A.A<>0))or((A.B<>B.B)and(A.B<>0))or((A.C<>B.C)and(A.C<>0))or((A.D<>B.D)and(A.D<>0))then Result:=False else Result:=True;end;
function CombineA(A,B:TMask):TMask;
begin if Byte(MaskWeight(A))<Byte(MaskWeight(B))then Result:=A else Result:=B;end;
function CombineB(A,B:TMask):TMask;
begin if Byte(MaskWeight(A))>Byte(MaskWeight(B))then Result:=A else Result:=B;end;
function WithinBounds(Value,Minimum,Maximum:Integer):Boolean;
begin if(Minimum>Maximum)or(Minimum>Value)or(Value>Maximum)then Result:=False else Result:=True;end;
function MakeVector4(X,Y,Z,W:Single):TVector4;begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;Result.W:=W;end;
procedure MakeHeights(X,Y,Z,W:Single;var Value:TVector4);begin Value.X:=X;Value.Y:=Y;Value.Z:=Z;Value.W:=W;end;
procedure TGrid.Changed(X,Y:Integer;Flag:Byte);begin if Assigned(OnChanged)then OnChanged(Self,X,Y,Flag);end;
procedure TProxy.SetDefinition(Value:TDefinition);
begin if Value<>Definition then begin if Definition<>nil then UnregisterDefinition(Definition,Self);Definition:=Value;if Definition<>nil then RegisterDefinition(Definition,Self);end;end;
procedure TDetailSetting.SetDistance(Value:Single);
begin if Value<>Bounds.MaxX then begin Bounds.MaxX:=Value;Bounds.MaxXValue:=Sqr(Value);end;end;
function TDetail.Item(Index:Integer):TDetailSetting;begin Result:=TDetailSetting(Items.Data^[Index]);end;
procedure TDetail.Refresh;
var I:Integer;
begin
 if Items.Count>0 then begin Bounds.MinX:=TDetailSetting(Items.Data^[0]).Bounds.MinX;Bounds.MinXValue:=TDetailSetting(Items.Data^[0]).Bounds.MinXValue;Bounds.MaxX:=TDetailSetting(Items.Data^[0]).Bounds.MaxX;Bounds.MaxXValue:=TDetailSetting(Items.Data^[0]).Bounds.MaxXValue;Bounds.MinY:=TDetailSetting(Items.Data^[0]).Bounds.MinY;Bounds.MinYValue:=TDetailSetting(Items.Data^[0]).Bounds.MinYValue;Bounds.MaxY:=TDetailSetting(Items.Data^[0]).Bounds.MaxY;Bounds.MaxYValue:=TDetailSetting(Items.Data^[0]).Bounds.MaxYValue;
 for I:=Items.Count-1 downto 0 do begin
 if TDetailSetting(Items.Data^[I]).Bounds.MinX<Bounds.MinX then begin Bounds.MinX:=TDetailSetting(Items.Data^[I]).Bounds.MinX;Bounds.MinXValue:=TDetailSetting(Items.Data^[I]).Bounds.MinXValue;end;
 if TDetailSetting(Items.Data^[I]).Bounds.MaxX>Bounds.MaxX then begin Bounds.MaxX:=TDetailSetting(Items.Data^[I]).Bounds.MaxX;Bounds.MaxXValue:=TDetailSetting(Items.Data^[I]).Bounds.MaxXValue;end;
 if TDetailSetting(Items.Data^[I]).Bounds.MinY<Bounds.MinY then begin Bounds.MinY:=TDetailSetting(Items.Data^[I]).Bounds.MinY;Bounds.MinYValue:=TDetailSetting(Items.Data^[I]).Bounds.MinYValue;end;
 if TDetailSetting(Items.Data^[I]).Bounds.MaxY>Bounds.MaxY then begin Bounds.MaxY:=TDetailSetting(Items.Data^[I]).Bounds.MaxY;Bounds.MaxYValue:=TDetailSetting(Items.Data^[I]).Bounds.MaxYValue;end;
 end;end else begin Bounds.MinX:=0;Bounds.MinXValue:=0;Bounds.MaxX:=0;Bounds.MaxXValue:=0;Bounds.MinY:=0;Bounds.MinYValue:=0;Bounds.MaxY:=0;Bounds.MaxYValue:=0;end
;
end;
function TInt4.CornerBits:Integer;var N:Byte;begin Result:=0;N:=1;if W=1 then Inc(Result,N);N:=N*2;if Y=1 then Inc(Result,N);N:=N*2;if Z=1 then Inc(Result,N);N:=N*2;if X=1 then Inc(Result,N);end;
function FlipCorner(Value:TMask):Byte;begin if(Value.A<>0)and(Value.C<>0)then Result:=0;if(Value.B<>0)and(Value.D<>0)then Result:=1;if(Value.A<>0)and(Value.B<>0)then Result:=2;if(Value.C<>0)and(Value.D<>0)then Result:=3;end;
procedure MatchCorners(const A,B:TInt4;Mask:TMask;var Value:AnsiString);
var X,Y:Byte;
begin X:=A.CornerBits;Y:=B.CornerBits;Value:='';
 case FlipCorner(Mask)of
 0:if(X=8)and(Y=0)then Value:='HLAA'else if(X=0)and(Y=4)then Value:='LHAA'else if(X=10)and(Y=0)then Value:='HLBA'else if(X=0)and(Y=5)then Value:='LHAB';
 1:if(X=2)and(Y=0)then Value:='AAHL'else if(X=0)and(Y=1)then Value:='AALH'else if(X=10)and(Y=0)then Value:='BAHL'else if(X=0)and(Y=5)then Value:='ABLH';
 2:if(X=8)and(Y=0)then Value:='HALA'else if(X=0)and(Y=2)then Value:='LAHA'else if(X=12)and(Y=0)then Value:='HBLA'else if(X=0)and(Y=3)then Value:='LAHB';
 3:if(X=4)and(Y=0)then Value:='AHAL'else if(X=0)and(Y=1)then Value:='ALAH'else if(X=12)and(Y=0)then Value:='BHAL'else if(X=0)and(Y=3)then Value:='ALBH';
 end;end;
function SpecialIndex(Value:AnsiString):Integer;
var C:Char;
begin Result:=-1;if Length(Value)=5 then begin C:=Value[5];Delete(Value,5,1);if(C='0')or(C='1')then begin
 if Value='HLAA'then Result:=0 else if Value='LHAA'then Result:=1 else if Value='HLBA'then Result:=2 else if Value='LHAB'then Result:=3
 else if Value='AAHL'then Result:=4 else if Value='AALH'then Result:=5 else if Value='BAHL'then Result:=6 else if Value='ABLH'then Result:=7
 else if Value='HALA'then Result:=8 else if Value='LAHA'then Result:=9 else if Value='HBLA'then Result:=10 else if Value='LAHB'then Result:=11
 else if Value='AHAL'then Result:=12 else if Value='ALAH'then Result:=13 else if Value='BHAL'then Result:=14 else if Value='ALBH'then Result:=15;
 if Result>-1 then begin Result:=Result+Result;if C='1'then Inc(Result);end;
 end;end;end;
end.
