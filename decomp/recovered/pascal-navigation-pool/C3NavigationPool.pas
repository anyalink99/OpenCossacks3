unit C3NavigationPool;
interface
uses SysUtils,Math,C3TopologyGrid;
{ All classes below are borrowed native prefixes. Only owned CPU fixtures may
  construct them. Native allocation, managed lifetime and VMT inheritance remain
  in the engine; retained/model methods are never installed as recovered source. }
type
 TQuad=record Materials:array[0..3]of Byte;Other:array[0..19]of Byte;end;
 { Retained sampler scalar scratch: 10-byte Extended in a 12-byte D7 stack slot.
   Update never reads it; the callback remains a native boundary. }
 TPoint=Extended;
 TVector4=record X,Y,Z,W:Single;end;
 TSample=procedure(X,Y:Single;var Height:Single;var Normal:TVector4;var Point:TPoint)of object;
 TTerrain=class Width,Height:Integer;function Quad(X,Y:Integer):TQuad;end;
 TDimensions=class Width,Height:Integer;end;
 TRenderer=class Gap004:array[0..155]of Byte;Dimensions:TDimensions;Gap0A4:array[0..19]of Byte;Sample:TSample;end;
 TMaterial=class Gap004:array[0..19]of Byte;Name:AnsiString;end;
 TMaterials=class function Item(Index:Integer):TMaterial;end;
 TMaterialLabels=class function Resolve(Material:AnsiString):Integer;end;
 TSlopeLabels=class function LabelFor(Angle:Single):Integer;function Contains(Value:Integer):Boolean;end;
 TMapRoot=class Gap004:array[0..27]of Byte;Materials:TMaterials;Gap024:array[0..235]of Byte;MaterialLabels:TMaterialLabels;Gap114:array[0..3]of Byte;SlopeLabels:TSlopeLabels;end;
 TMapData=class Gap004:array[0..195]of Byte;Terrain:TTerrain;Renderer:TRenderer;end;
 TMap=class function Data:TMapData;function Root:TMapRoot;end;
 TPool=class(C3TopologyGrid.TWorld)
 procedure Summarize(X,Y:Integer;var Cardinal,Total,OpenX,OpenY:Integer);
 procedure Cleanup(Map:TObject);
 procedure Update(Map:TObject);procedure Refresh;
 end;
type TService=(psData,psRoot,psQuad,psItem,psResolve,psSlope,psContains,psSummary,psRefresh);
 TServiceHook=function(Operation:TService;Instance:Pointer;A,B:Integer;Data:Pointer):Integer;
 PInteger=^Integer;
 TNeighborOutputs=record Cardinal,Total,OpenX,OpenY:PInteger;end;
var MapClass:TClass;PoolModels:Boolean=False;PoolHook:TServiceHook;PoolModelCalls:Integer;
procedure Normalize(var V:TVector);
procedure Cross(const A,B:TVector;var V:TVector);
function ArcCosValue(Value:Single):Single;
function Degrees(Value:Single):Single;
function Maximum(A,B:Single):Single;
implementation
procedure Gate;begin if not PoolModels then raise Exception.Create('Retained native navigation boundary');Inc(PoolModelCalls);end;
function Model(Operation:TService;Instance:Pointer;A,B:Integer;Data:Pointer):Integer;
begin Gate;if not Assigned(PoolHook)then raise Exception.Create('Missing navigation model');Result:=PoolHook(Operation,Instance,A,B,Data);end;
function TMap.Data:TMapData;begin Result:=TMapData(Model(psData,Self,0,0,nil));end;
procedure TPool.Summarize(X,Y:Integer;var Cardinal,Total,OpenX,OpenY:Integer);
var OutValues:TNeighborOutputs;begin OutValues.Cardinal:=@Cardinal;OutValues.Total:=@Total;OutValues.OpenX:=@OpenX;OutValues.OpenY:=@OpenY;Model(psSummary,Self,X,Y,@OutValues);end;
function TTerrain.Quad(X,Y:Integer):TQuad;begin Model(psQuad,Self,X,Y,@Result);end;
function TMap.Root:TMapRoot;begin Result:=TMapRoot(Model(psRoot,Self,0,0,nil));end;
function TMaterials.Item(Index:Integer):TMaterial;begin Result:=TMaterial(Model(psItem,Self,Index,0,nil));end;
function TMaterialLabels.Resolve(Material:AnsiString):Integer;begin Result:=Model(psResolve,Self,0,0,@Material);end;
function TSlopeLabels.LabelFor(Angle:Single):Integer;begin Result:=Model(psSlope,Self,0,0,@Angle);end;
function TSlopeLabels.Contains(Value:Integer):Boolean;begin Result:=Model(psContains,Self,Value,0,nil)<>0;end;
procedure Normalize(var V:TVector);var L:Single;begin Gate;L:=Sqrt(V.X*V.X+V.Y*V.Y+V.Z*V.Z);if L<>0 then begin V.X:=V.X/L;V.Y:=V.Y/L;V.Z:=V.Z/L;end;end;
procedure Cross(const A,B:TVector;var V:TVector);begin Gate;V.X:=A.Y*B.Z-A.Z*B.Y;V.Y:=A.Z*B.X-A.X*B.Z;V.Z:=A.X*B.Y-A.Y*B.X;end;
function ArcCosValue(Value:Single):Single;begin Gate;Result:=ArcCos(Value);end;
function Degrees(Value:Single):Single;begin Gate;Result:=Value*(180/Pi);end;
function Maximum(A,B:Single):Single;begin Gate;if A>B then Result:=A else Result:=B;end;
procedure TPool.Refresh;begin Model(psRefresh,Self,0,0,nil);end;
procedure TPool.Cleanup(Map:TObject);
var I,J,WalkX,OpenX,OpenY,WalkY,LabelValue,Cardinal,Total,W,H:Integer;
 { Preserve the original unused word at ESP+20; no generated instructions. }
 M:TMap;Found:Boolean;Reserved:Integer;DX,DY,EX,EY,K:Integer;
begin
 if Map is MapClass then begin
 M:=TMap(Map);H:=M.Data.Terrain.Height;W:=M.Data.Terrain.Width;
 for I:=1 to 2*H-2 do for J:=1 to 2*W-2 do begin
 if Cells[I,J].Height>1 then
 if
 (Cells[I-1,J-1].Height<1)and(Cells[I-1,J].Height<1)and(Cells[I-1,J+1].Height<1)and
 (Cells[I,J-1].Height<1)and(Cells[I,J+1].Height<1)and
 (Cells[I+1,J-1].Height<1)and(Cells[I+1,J].Height<1)and(Cells[I+1,J+1].Height<1)then Cells[I,J].Height:=0;
 if(Cells[I,J].Height>1)and(Cells[I+1,J+1].Height>1)and(Cells[I+1,J].Height<1)and(Cells[I,J+1].Height<1)then begin
 Cells[I+1,J].Height:=Cells[I,J].Height;Cells[I,J+1].Height:=Cells[I,J].Height;end;
 if(Cells[I,J+1].Height>1)and(Cells[I+1,J].Height>1)and(Cells[I,J].Height<1)and(Cells[I+1,J+1].Height<1)then begin
 Cells[I,J].Height:=Cells[I,J+1].Height;Cells[I+1,J+1].Height:=Cells[I,J+1].Height;end;
 if Cells[I,J].Height<1 then begin
 Cardinal:=0;Total:=0;
 if Cells[I+1,J].Height>1 then begin Inc(Cardinal);LabelValue:=Cells[I+1,J].Height;end else begin OpenX:=I+1;OpenY:=J;end;
 if Cells[I-1,J].Height>1 then begin Inc(Cardinal);LabelValue:=Cells[I-1,J].Height;end else begin OpenX:=I-1;OpenY:=J;end;
 if Cells[I,J+1].Height>1 then begin Inc(Cardinal);LabelValue:=Cells[I,J+1].Height;end else begin OpenX:=I;OpenY:=J+1;end;
 if Cells[I,J-1].Height>1 then begin Inc(Cardinal);LabelValue:=Cells[I,J-1].Height;end else begin OpenX:=I;OpenY:=J-1;end;
 Total:=Cardinal;
 if Cells[I+1,J+1].Height>1 then Inc(Total);
 if Cells[I-1,J+1].Height>1 then Inc(Total);
 if Cells[I+1,J-1].Height>1 then Inc(Total);
 if Cells[I-1,J-1].Height>1 then Inc(Total);
 if Cardinal=3 then begin
 Cells[I,J].Height:=LabelValue;WalkX:=I;WalkY:=J;
 while(Cardinal=3)and FloatInRange(OpenX,1,2*H-2)and FloatInRange(OpenY,1,2*W-2)and(Cells[WalkX,WalkY].Height<1)do begin
 WalkX:=OpenX;WalkY:=OpenY;Summarize(WalkX,WalkY,Cardinal,Total,OpenX,OpenY);
 if Cardinal=3 then if Cells[WalkX,WalkY].Height<1 then Cells[WalkX,WalkY].Height:=LabelValue;
 end;end;end;
 if FloatInRange(I,2,2*H-3)and FloatInRange(J,2,2*W-3)then begin
 Summarize(I,J,Cardinal,Total,OpenX,OpenY);
 if(Cardinal=1)and(Total=1)then begin
 if Cells[I+1,J].Height>1 then begin DX:=1;DY:=0;LabelValue:=Cells[I+1,J].Height;end;
 if Cells[I-1,J].Height>1 then begin DX:=-1;DY:=0;LabelValue:=Cells[I-1,J].Height;end;
 if Cells[I,J+1].Height>1 then begin DX:=0;DY:=1;LabelValue:=Cells[I,J+1].Height;end;
 if Cells[I,J-1].Height>1 then begin DX:=0;DY:=-1;LabelValue:=Cells[I,J-1].Height;end;
 Found:=False;
 if Abs(DX)=0 then begin
 if(Cells[I-1,J].Height<1)and(Cells[I-2,J].Height>1)then begin EX:=-1;EY:=0;Found:=True;end
 else if(Cells[I+1,J].Height<1)and(Cells[I+2,J].Height>1)then begin EX:=1;EY:=0;Found:=True;end;
 end else begin
 if(Cells[I,J-1].Height<1)and(Cells[I,J-2].Height>1)then begin EX:=0;EY:=-1;Found:=True;end
 else if(Cells[I,J+1].Height<1)and(Cells[I,J+2].Height>1)then begin EX:=0;EY:=1;Found:=True;end;
 end;
 if Found then begin WalkX:=I+DX;WalkY:=J+DY;
 while FloatInRange(WalkX,2,2*H-3)and FloatInRange(WalkY,2,2*W-3)do begin
 Summarize(WalkX,WalkY,Cardinal,Total,OpenX,OpenY);
 if(Cardinal<>2)or(Total<>2)or(Cells[WalkX+EX,WalkY+EY].Height>=1)or(Cells[WalkX+2*EX,WalkY+2*EY].Height<=1)then Break;
 Inc(WalkX,DX);Inc(WalkY,DY);end;
 for K:=0 to Abs(I-WalkX)+Abs(J-WalkY)do
 if Cells[I+K*DX+EX,J+K*DY+EY].Height<>1 then Cells[I+K*DX+EX,J+K*DY+EY].Height:=LabelValue;
 end;end;
 if(Cardinal=1)and(Cells[I,J].Height>1)then begin
 if Cells[I,J+1].Height>1 then begin Summarize(I,J+1,Cardinal,Total,OpenX,OpenY);
 if Cardinal=1 then begin Cells[I,J].Height:=0;Cells[I,J+1].Height:=0;end;end;
 if Cells[I+1,J].Height>1 then begin Summarize(I+1,J,Cardinal,Total,OpenX,OpenY);
 if Cardinal=1 then begin Cells[I,J].Height:=0;Cells[I+1,J].Height:=0;end;end;
 end;end;end;
 NeedsUpdate:=True;
 end;
end;
procedure TPool.Update(Map:TObject);
var M:TMap;Material:AnsiString;AngleA,AngleB,H0,H1,H2,H3:Single;LabelA,LabelB:Integer;
 Point:TPoint;MH,MW,I,J:Integer;A,B,N:TVector;Normal:TVector4;
begin
 if Map is MapClass then begin M:=TMap(Map);
 MH:=M.Data.Renderer.Dimensions.Height;MW:=M.Data.Renderer.Dimensions.Width;
 for I:=0 to M.Data.Terrain.Height-1 do for J:=0 to M.Data.Terrain.Width-1 do begin
 M.Data.Renderer.Sample(J-MW div 2,MH div 2-I-1,H0,Normal,Point);
 M.Data.Renderer.Sample(J-MW div 2,MH div 2-I,H1,Normal,Point);
 A.X:=0;A.Y:=H0-H1;A.Z:=1;Normalize(A);
 M.Data.Renderer.Sample(J-MW div 2,MH div 2-I-1,H2,Normal,Point);
 M.Data.Renderer.Sample(J+1-MW div 2,MH div 2-I-1,H3,Normal,Point);
 B.X:=1;B.Y:=H2-H3;B.Z:=0;Normalize(B);Cross(A,B,N);Normalize(N);
 AngleA:=Degrees(ArcCosValue(N.Y));LabelA:=M.Root.SlopeLabels.LabelFor(AngleA);
 if M.Root.SlopeLabels.Contains(Cells[2*I+1,2*J].Height)or M.Root.SlopeLabels.Contains(Cells[2*I+1,2*J].Height)or(Cells[2*I+1,2*J].Height=0)then Cells[2*I+1,2*J].Height:=LabelA;
 M.Data.Renderer.Sample(J+1-MW div 2,MH div 2-I,H0,Normal,Point);
 M.Data.Renderer.Sample(J+1-MW div 2,MH div 2-I-1,H1,Normal,Point);
 A.X:=0;A.Y:=H0-H1;A.Z:=-1;Normalize(A);
 M.Data.Renderer.Sample(J+1-MW div 2,MH div 2-I,H2,Normal,Point);
 M.Data.Renderer.Sample(J-MW div 2,MH div 2-I,H3,Normal,Point);
 B.X:=-1;B.Y:=H2-H3;B.Z:=0;Normalize(B);Cross(A,B,N);Normalize(N);
 AngleB:=Degrees(ArcCosValue(N.Y));LabelB:=M.Root.SlopeLabels.LabelFor(AngleB);
 if M.Root.SlopeLabels.Contains(Cells[2*I,2*J+1].Height)or(Cells[2*I,2*J+1].Height=0)then Cells[2*I,2*J+1].Height:=LabelB;
 AngleA:=Maximum(AngleA,AngleB);LabelA:=M.Root.SlopeLabels.LabelFor(AngleA);
 if M.Root.SlopeLabels.Contains(Cells[2*I,2*J].Height)or(Cells[2*I,2*J].Height=0)then Cells[2*I,2*J].Height:=LabelA;
 LabelA:=M.Root.SlopeLabels.LabelFor(AngleA);
 if M.Root.SlopeLabels.Contains(Cells[2*I+1,2*J+1].Height)or(Cells[2*I+1,2*J+1].Height=0)then Cells[2*I+1,2*J+1].Height:=LabelA;
 end;
 for I:=0 to M.Data.Terrain.Height-1 do for J:=0 to M.Data.Terrain.Width-1 do begin
 Material:=M.Root.Materials.Item(M.Data.Terrain.Quad(J,I).Materials[0]).Name;
 if Cells[2*I,2*J].Height=0 then Cells[2*I,2*J].Height:=M.Root.MaterialLabels.Resolve(Material);
 Material:=M.Root.Materials.Item(M.Data.Terrain.Quad(J,I).Materials[1]).Name;
 if Cells[2*I+1,2*J].Height=0 then Cells[2*I+1,2*J].Height:=M.Root.MaterialLabels.Resolve(Material);
 Material:=M.Root.Materials.Item(M.Data.Terrain.Quad(J,I).Materials[2]).Name;
 if Cells[2*I,2*J+1].Height=0 then Cells[2*I,2*J+1].Height:=M.Root.MaterialLabels.Resolve(Material);
 Material:=M.Root.Materials.Item(M.Data.Terrain.Quad(J,I).Materials[3]).Name;
 if Cells[2*I+1,2*J+1].Height=0 then Cells[2*I+1,2*J+1].Height:=M.Root.MaterialLabels.Resolve(Material);
 end;
 Cleanup(Map);Refresh;NeedsUpdate:=True;
 end;
end;
end.
