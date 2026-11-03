program NavigationChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Math,C3TopologyGrid,C3NavigationPool;
type PQuad=^TQuad;POutputs=^TNeighborOutputs;PString=^AnsiString;
 TSampler=class procedure Sample(X,Y:Single;var Height:Single;var Normal:TVector4;var Scratch:TPoint);end;
const ExpectedCleanupDirty=True;
var Checks,Cases,Refreshes,Samples,Quads,Resolves,SlopeCalls,ContainsCalls:Integer;
 W,H,Seed,FailOperation,FailSample,ProtectMode:Integer;Slope:Single;
 Pool:TPool;Map:TMap;MapData:TMapData;Root:TMapRoot;Sampler:TSampler;
 Materials:array[0..3]of TMaterial;CallCounts:array[TService]of Integer;
procedure Check(Condition:Boolean;const Detail:string);
begin Inc(Checks);if not Condition then raise Exception.Create(Detail);end;
function RefCount(const S:AnsiString):Integer;
begin if Pointer(S)=nil then Result:=0 else Result:=PInteger(Integer(Pointer(S))-8)^;end;
procedure TSampler.Sample(X,Y:Single;var Height:Single;var Normal:TVector4;var Scratch:TPoint);
const CX:array[0..7]of Integer=(0,0,0,1,1,1,1,0);CY:array[0..7]of Integer=(-1,0,-1,-1,0,-1,0,0);
var Tile,TX,TY,K:Integer;
begin
 Tile:=Samples div 8;TX:=Tile mod W;TY:=Tile div W;K:=Samples mod 8;
 Check(Abs(X-(TX+CX[K]-MapData.Renderer.Dimensions.Width div 2))<0.00001,'sample x');
 Check(Abs(Y-(MapData.Renderer.Dimensions.Height div 2-TY+CY[K]))<0.00001,'sample y');
 Inc(Samples);if Samples=FailSample then raise Exception.Create('sample failure');
 Height:=Slope*X;FillChar(Normal,SizeOf(Normal),0);Scratch:=0;
end;
function Hook(Operation:TService;Instance:Pointer;A,B:Integer;Data:Pointer):Integer;
const DX:array[0..7]of Integer=(1,-1,0,0,1,-1,1,-1);DY:array[0..7]of Integer=(0,0,1,-1,1,1,-1,-1);
var I,Value:Integer;OutValues:POutputs;Name:AnsiString;
begin
 Inc(CallCounts[Operation]);Result:=0;
 if Ord(Operation)=FailOperation then begin if Operation=psResolve then Check(RefCount(PString(Data)^)=3,'live managed argument refs');raise Exception.Create('service failure');end;
 case Operation of
 psData:begin Check(Instance=Pointer(Map),'data receiver');Result:=Integer(MapData);end;
 psRoot:begin Check(Instance=Pointer(Map),'root receiver');Result:=Integer(Root);end;
 psQuad:begin Check(Instance=Pointer(MapData.Terrain),'quad receiver');Check((A>=0)and(A<W)and(B>=0)and(B<H),'quad bounds');
 FillChar(PQuad(Data)^,SizeOf(TQuad),$AA);for I:=0 to 3 do PQuad(Data)^.Materials[I]:=(A+2*B+Seed+I)mod 4;Inc(Quads);end;
 psItem:begin Check(Instance=Pointer(Root.Materials),'materials receiver');Check((A>=0)and(A<4),'material index');Result:=Integer(Materials[A]);end;
 psResolve:begin Check(Instance=Pointer(Root.MaterialLabels),'resolve receiver');Name:=PString(Data)^;Check(Length(Name)>0,'material value');Result:=10+StrToInt(Name);Inc(Resolves);end;
 psSlope:begin Check(Instance=Pointer(Root.SlopeLabels),'slope receiver');Check(Abs(PSingle(Data)^-RadToDeg(ArcTan(Abs(Slope))))<0.05,'slope angle');
 if PSingle(Data)^>45 then Result:=6;Inc(SlopeCalls);end;
 psContains:begin Check(Instance=Pointer(Root.SlopeLabels),'contains receiver');Result:=Ord(A=6);Inc(ContainsCalls);end;
 psSummary:begin Check(Instance=Pointer(Pool),'summary receiver');OutValues:=Data;OutValues^.Cardinal^:=0;OutValues^.Total^:=0;
 for I:=0 to 7 do begin Value:=Pool.Cells[A+DX[I],B+DY[I]].Height;
 if Value>1 then begin Inc(OutValues^.Total^);if I<4 then Inc(OutValues^.Cardinal^);end
 else if I<4 then begin OutValues^.OpenX^:=A+DX[I];OutValues^.OpenY^:=B+DY[I];end;end;end;
 psRefresh:begin Check(Instance=Pointer(Pool),'refresh receiver');Inc(Refreshes);end;
 end;
end;
procedure Reset(AWidth,AHeight:Integer);
var I,J:Integer;
begin
 for I:=0 to High(Pool.Cells)do for J:=0 to High(Pool.Cells[I])do Pool.Cells[I,J].Free;
 W:=AWidth;H:=AHeight;SetLength(Pool.Cells,2*H);for I:=0 to 2*H-1 do begin SetLength(Pool.Cells[I],2*W);for J:=0 to 2*W-1 do Pool.Cells[I,J]:=TCell.Create;end;
 MapData.Terrain.Width:=W;MapData.Terrain.Height:=H;MapData.Renderer.Dimensions.Width:=W+5;MapData.Renderer.Dimensions.Height:=H+3;
 Pool.NeedsUpdate:=False;Samples:=0;Quads:=0;Resolves:=0;SlopeCalls:=0;ContainsCalls:=0;Refreshes:=0;FailOperation:=-1;FailSample:=-1;
 FillChar(CallCounts,SizeOf(CallCounts),0);Inc(Cases);
end;
procedure Layout;
var Cell:TCell;
begin Cell:=TCell.Create;try
 Check(Integer(@Cell.Height)-Integer(Cell)=$1C,'cell label offset');
 Check(Integer(@Pool.Cells)-Integer(Pool)=$0C,'pool cells offset');Check(Integer(@Pool.NeedsUpdate)-Integer(Pool)=$64,'pool dirty offset');
 Check(Integer(@MapData.Terrain)-Integer(MapData)=$C8,'terrain link');Check(Integer(@MapData.Renderer)-Integer(MapData)=$CC,'renderer link');
 Check(Integer(@MapData.Renderer.Dimensions)-Integer(MapData.Renderer)=$A0,'dimensions link');Check(PInteger(Integer(MapData.Renderer)+$B8)^=Integer(TMethod(MapData.Renderer.Sample).Code),'method code slot');Check(PInteger(Integer(MapData.Renderer)+$BC)^=Integer(Sampler),'method data slot');
 Check(Integer(@Root.Materials)-Integer(Root)=$20,'materials link');Check(Integer(@Root.MaterialLabels)-Integer(Root)=$110,'material resolver');Check(Integer(@Root.SlopeLabels)-Integer(Root)=$118,'slope resolver');
 Check(Integer(@Materials[0].Name)-Integer(Materials[0])=$18,'managed name');Check(SizeOf(TQuad)=24,'quad width');Check(SizeOf(TSample)=8,'callback pair');Check(SizeOf(TPoint)=10,'scalar scratch width');
 finally Cell.Free;end;
end;
procedure CleanupCases;
var I,J:Integer;Other:TObject;
begin
 Reset(3,3);Pool.Cells[2,2].Height:=3;Pool.Cleanup(Map);for I:=0 to 5 do for J:=0 to 5 do Check(Pool.Cells[I,J].Height=0,'isolated label removed');Check(Pool.NeedsUpdate=ExpectedCleanupDirty,'cleanup dirty');
 Reset(3,3);Pool.Cells[2,2].Height:=1;Pool.Cleanup(Map);Check(Pool.Cells[2,2].Height=1,'reserved one retained');
 Reset(3,3);Pool.Cells[2,2].Height:=3;Pool.Cells[3,3].Height:=3;Pool.Cleanup(Map);for I:=0 to 5 do for J:=0 to 5 do Check((Pool.Cells[I,J].Height=3)=((I in[2,3])and(J in[2,3])),'diagonal bridge square');
 Reset(3,3);Pool.Cells[2,2].Height:=3;Pool.Cells[2,3].Height:=3;Pool.Cleanup(Map);for I:=0 to 5 do for J:=0 to 5 do Check(Pool.Cells[I,J].Height=0,'two-cell spur removed');
 Reset(0,0);Pool.Cleanup(Map);Check(Pool.NeedsUpdate=ExpectedCleanupDirty,'empty cleanup dirty');
 Reset(1,1);Pool.Cleanup(nil);Check(not Pool.NeedsUpdate,'nil cleanup ignored');Other:=TObject.Create;try Pool.Cleanup(Other);Pool.Update(Other);Check(not Pool.NeedsUpdate,'wrong map ignored');finally Other.Free;end;
 Reset(1,1);PoolModels:=False;try try Pool.Cleanup(Map);Check(False,'guard missing');except on E:Exception do Check(E.Message='Retained native navigation boundary','guard reason');end;finally PoolModels:=True;end;
end;
procedure UpdateCases;
var Width,Height,Mode,I,J,K,Expected:Integer;
begin
 for Width:=1 to 4 do for Height:=1 to 4 do for Mode:=0 to 3 do begin
 Reset(Width,Height);Seed:=Mode;Slope:=0;if Mode=1 then Slope:=0.25;if Mode=2 then Slope:=2;
 if Mode=3 then begin Pool.Cells[0,0].Height:=1;Pool.Cells[2*H-1,2*W-1].Height:=7;end;
 if Mode=1 then Pool.Cells[0,0].Height:=6;
 Pool.Update(Map);Check(Samples=8*W*H,'eight samples per tile');Check(Quads=4*W*H,'four quad reads per tile');Check(SlopeCalls=4*W*H,'four slope lookups per tile');
 Check(Refreshes=1,'one refresh');Check(Pool.NeedsUpdate,'update dirty');Check((Mode=2)=(Resolves=0),'nonzero slopes skip material resolving');
 for I:=0 to 2*H-1 do for J:=0 to 2*W-1 do begin
 K:=(I mod 2)+2*(J mod 2);Expected:=10+((J div 2)+2*(I div 2)+Seed+K)mod 4;if Mode=2 then Expected:=6;
 if(Mode=3)and(I=0)and(J=0)then Expected:=1;if(Mode=3)and(I=2*H-1)and(J=2*W-1)then Expected:=7;
 Check(Pool.Cells[I,J].Height=Expected,'golden cell label');end;
 end;
 Reset(0,0);Pool.Update(Map);Check((Samples=0)and(Quads=0)and(Refreshes=1)and Pool.NeedsUpdate,'empty update');
 Reset(2,2);Slope:=0;FailSample:=1;try Pool.Update(Map);Check(False,'sample exception expected');except on E:Exception do Check(E.Message='sample failure','sample exception');end;
 Check(not Pool.NeedsUpdate,'failed update remains clean');Check(Refreshes=0,'failed update no refresh');
 Reset(1,1);Seed:=0;FailOperation:=Ord(psResolve);Expected:=RefCount(Materials[0].Name);try Pool.Update(Map);Check(False,'resolver exception expected');except on E:Exception do Check(E.Message='service failure','resolver exception');end;
 Check(RefCount(Materials[0].Name)=Expected,'managed local cleared on exception');Check(not Pool.NeedsUpdate,'resolver failure dirty');
end;
var I:Integer;
begin
 try
 Pool:=TPool.Create;Map:=TMap.Create;MapData:=TMapData.Create;Root:=TMapRoot.Create;Sampler:=TSampler.Create;
 MapData.Terrain:=TTerrain.Create;MapData.Renderer:=TRenderer.Create;MapData.Renderer.Dimensions:=TDimensions.Create;MapData.Renderer.Sample:=Sampler.Sample;
 Root.Materials:=TMaterials.Create;Root.MaterialLabels:=TMaterialLabels.Create;Root.SlopeLabels:=TSlopeLabels.Create;
 for I:=0 to 3 do begin Materials[I]:=TMaterial.Create;Materials[I].Name:=IntToStr(I);end;
 MapClass:=TMap;PoolModels:=True;PoolHook:=Hook;GridModels:=True;
 Layout;CleanupCases;UpdateCases;
 Writeln('checks ',Checks,' models ',PoolModelCalls,' cases ',Cases);
 Reset(0,0);Pool.Free;Map.Free;MapData.Terrain.Free;MapData.Renderer.Dimensions.Free;MapData.Renderer.Free;MapData.Free;
 Root.Materials.Free;Root.MaterialLabels.Free;Root.SlopeLabels.Free;Root.Free;Sampler.Free;for I:=0 to 3 do Materials[I].Free;
 except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
