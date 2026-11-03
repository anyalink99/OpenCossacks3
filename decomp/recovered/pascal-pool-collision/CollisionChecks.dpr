program CollisionChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Math,C3PoolCollision;
type TObjects=array of TObject;PInt=^Integer;PBool=^Boolean;
const ExpectedResetDirty=True;
var Checks,Cases,Live,NewCalls,FailNew,FailOp,ClearCalls,DeltaCalls,ResetCalls,TopologyCalls,MaskCalls:Integer;
 Registry:TObjects;Pool:TPool;NodeItems:array[0..1]of TListBase;
 Empty,Default:TBlock;MaskPattern:Integer;ExpectedOld:Integer;
procedure Check(B:Boolean;const Detail:string);
begin Inc(Checks);if not B then raise Exception.Create(Detail);end;
function Registered(O:TObject):Boolean;
var I:Integer;begin Result:=False;for I:=0 to High(Registry)do if Registry[I]=O then begin Result:=True;Exit;end;end;
procedure Add(O:TObject);
var N:Integer;begin Check(not Registered(O),'duplicate model allocation');N:=Length(Registry);SetLength(Registry,N+1);Registry[N]:=O;Inc(Live);Inc(NewCalls);if NewCalls=FailNew then raise Exception.Create('factory failure');end;
procedure Remove(O:TObject);
var I:Integer;begin for I:=0 to High(Registry)do if Registry[I]=O then begin Registry[I]:=nil;Dec(Live);Exit;end;end;
procedure FreeKnown(O:TObject);begin if(O<>nil)and Registered(O)then O.Free;end;
procedure PoolRelease(P:TPool);
var I,J:Integer;
begin
 for I:=0 to High(P.Cells)do for J:=0 to High(P.Cells[I])do FreeKnown(P.Cells[I,J]);
 FreeKnown(P.V24);FreeKnown(P.V28);FreeKnown(P.V2C);FreeKnown(P.V30);FreeKnown(P.V34);FreeKnown(P.V38);FreeKnown(P.V3C);
 FreeKnown(P.Singles);FreeKnown(P.Integers);FreeKnown(P.V48);FreeKnown(P.V4C);
 if(P.Context<>nil)and Registered(P.Context)then begin FreeKnown(P.Context.Mask);FreeKnown(P.Context);end;
 FreeKnown(P.Nodes);for I:=0 to 1 do begin FreeKnown(NodeItems[I]);NodeItems[I]:=nil;end;
end;
function Hook(Op:TService;Instance:Pointer;A,B:Integer;Data:Pointer):Integer;
var I,J:Integer;P:TPool;M:TMask;
begin
 Result:=0;
 if Ord(Op)=FailOp then raise Exception.Create('service failure');
 case Op of
 psListCreate:begin TListBase(Instance).Count:=0;TListBase(Instance).Flag:=True;Add(TObject(Instance));end;
 psNewVector,psNewSingle,psNewInteger,psNewMask,psNewCollision,psNewNodes:begin
 if Op=psNewMask then begin TMask(Instance).Width:=A;TMask(Instance).Height:=B;end;
 Add(TObject(Instance));end;
 psFreeList,psFreeVector,psFreeMask,psFreeCollision:Remove(TObject(Instance));
 psFreePool:PoolRelease(TPool(Instance));
 psListClear:begin Inc(ClearCalls);TListBase(Instance).Count:=0;end;
 psMaskSize:begin TMask(Instance).Width:=A;TMask(Instance).Height:=B;end;
 psMaskFill:Check((A=0)and(B=0)and PBool(Data)^,'constructor mask pixel');
 psMaskRead:begin Inc(MaskCalls);M:=TMask(Instance);
 if(A>=0)and(A<M.Height)and(B>=0)and(B<M.Width)then begin
 if MaskPattern=0 then Result:=1 else Result:=Ord((A=M.Height div 2)and(B=M.Width div 2));end;end;
 psSetMask:TCollision(Instance).Mask:=TMask(A);
 psSetPool:Check((A<>0)and(TPool(A).Context=TCollision(Instance)),'collision receiver binds pool');
 psNodeItem:begin Check((A>=0)and(A<2),'node index');Result:=Integer(NodeItems[A]);end;
 psNodeReset:TNodeSet(Instance).Count:=0;
 psTopologySize:begin Check((A=Pool.Width)and(B=Pool.Height),'topology width/height argument order');Inc(TopologyCalls);end;
 psHeightDelta:begin P:=Instance;Check((A>=0)and(A<P.Height)and(B>=0)and(B<P.Width),'delta bounds');
 if ExpectedOld<>-999 then Check(P.Cells[A,B].LabelValue=ExpectedOld,'delta before cell mutation');Inc(DeltaCalls);end;
 psResetPaths:begin P:=Instance;Inc(ResetCalls);for I:=0 to High(P.Paths)do for J:=0 to High(P.Paths[I])do P.Paths[I,J].Cost:=123;end;
 end;
end;
procedure StartCase;
begin Check(Live=0,'previous case owns no resources');Inc(Cases);NewCalls:=0;FailNew:=-1;FailOp:=-1;ClearCalls:=0;DeltaCalls:=0;ResetCalls:=0;TopologyCalls:=0;MaskCalls:=0;ExpectedOld:=-999;MaskPattern:=0;end;
procedure FinishCase;
begin Pool.Free;Pool:=nil;Check(Live=0,'model ownership balanced');SetLength(Registry,0);end;
procedure NewPool(H,W:Integer);
begin Pool:=TPool.Create(0,0);Pool.TileSize:=2;Pool.Resize(H,W);end;
procedure Layout;
var C:TCell;M:TMask;V:TVectorList;X:TCollision;P:TPool;
begin
 StartCase;C:=TCell.Create;M:=TMask.Create(1,1);V:=TVectorList.Create;X:=TCollision.Create;P:=TPool.Create(0,0);
 Check(C.InstanceSize=32,'cell full width');Check(Integer(@C.Count)-Integer(C)=12,'cell count');Check(Integer(@C.Flag)-Integer(C)=24,'cell flag');Check(Integer(@C.LabelValue)-Integer(C)=28,'cell label');
 Check(P.InstanceSize=108,'pool full width');Check(Integer(@P.Cells)-Integer(P)=12,'cells slot');Check(Integer(@P.Paths)-Integer(P)=16,'paths slot');Check(Integer(@P.Blocks)-Integer(P)=32,'blocks slot');Check(Integer(@P.Profiles)-Integer(P)=104,'profiles slot');
 Check(Integer(@P.NeedsUpdate)-Integer(P)=100,'dirty byte');Check(Integer(@P.UpdateProfiles)-Integer(P)=101,'profile callback byte');
 Check(V.InstanceSize=40,'list native width');Check(Integer(@V.Owned)-Integer(V)=25,'list flag');Check(X.InstanceSize=80,'collision native width');Check(M.InstanceSize=32,'mask native width');
 Check(Integer(@X.Options)-Integer(X)=38,'collision options');Check(Integer(@X.Mode)-Integer(X)=40,'collision mode');
 Check(SizeOf(TPath)=12,'path stride');Check(SizeOf(TBlock)=2,'block stride');Check(SizeOf(TProfile)=12,'profile stride');
 Check((not C.Flag)and(C.LabelValue=0),'cell constructor defaults');Check((P.Scale=1)and(P.TileSize=16)and(P.Limit=$7FFFFFFF),'pool constructor scalar defaults');
 Check(P.UpdateProfiles and P.Enabled and not P.Mode,'pool flags');Check(not P.V24.Owned and not P.Singles.Owned and not P.Integers.Owned,'native list flags');
 Check((P.Context.Options=DefaultOptions)and P.Context.Visible and(P.Context.Angle=90)and(P.Context.Mode=6),'collision defaults');
 P.Free;X.Free;V.Free;M.Free;C.Free;Check(Live=0,'layout teardown');SetLength(Registry,0);
end;
function OracleBlock(P:TPool;BY,BX:Integer):Boolean;
var Y,X,L:Integer;
begin Result:=False;for Y:=0 to P.TileSize-1 do for X:=0 to P.TileSize-1 do begin
 L:=P.Cells[BY*P.TileSize+Y,BX*P.TileSize+X].LabelValue;
 if(L>1)or((L<>1)and(P.Cells[BY*P.TileSize+Y,BX*P.TileSize+X].Count<>0))then Result:=True;end;end;
procedure CheckBlocks;
var I,J:Integer;
begin for I:=0 to High(Pool.Blocks)do for J:=0 to High(Pool.Blocks[I])do begin
 Check(Pool.Blocks[I,J].Blocked=OracleBlock(Pool,I,J),'cached block oracle');Check(Pool.GetBlocked(I*Pool.TileSize,J*Pool.TileSize)=OracleBlock(Pool,I,J),'world-to-block query');end;end;
procedure CollisionCases;
var Count,LabelValue,I,J,N:Integer;
begin
 for Count:=0 to 2 do for LabelValue:=-1 to 3 do begin
 StartCase;NewPool(4,6);Pool.Cells[1,2].Count:=Count;Pool.Cells[1,2].LabelValue:=LabelValue;Pool.Refresh;CheckBlocks;
 for I:=0 to 1 do for J:=0 to 2 do Check(Pool.Blocked(I,J)=OracleBlock(Pool,I,J),'block scan oracle');FinishCase;end;
 StartCase;NewPool(4,4);Pool.Cells[0,0].Count:=1;Pool.Cells[0,0].LabelValue:=4;ExpectedOld:=4;Pool.SetLabel(0,0,1);Check(Pool.Paths[0,0].Cost=$7FFF,'reserved label restores path cost');Check(not Pool.Blocks[0,0].Blocked,'reserved label ignores occupancy');
 ExpectedOld:=1;Pool.SetLabel(0,0,0);Check(not Pool.Blocks[0,0].Blocked,'zero-label update retains clear cache');Pool.Refresh;Check(Pool.Blocks[0,0].Blocked,'explicit refresh observes occupant');
 Pool.Cells[0,0].Count:=0;ExpectedOld:=0;Pool.SetLabel(0,0,0);Check(not Pool.Blocks[0,0].Blocked,'last obstruction removed');
 N:=DeltaCalls;Pool.UpdateProfiles:=False;Pool.SetLabel(1,1,5);Check(DeltaCalls=N,'disabled profile callback');Check(Pool.Blocks[0,0].Blocked,'positive label blocks');CheckBlocks;FinishCase;
 StartCase;NewPool(4,4);Pool.Cells[2,2].LabelValue:=9;Pool.RefreshRect(2,3,2,3);Check(Pool.Blocks[1,1].Blocked,'rect refresh target');Check(not Pool.Blocks[0,0].Blocked,'rect refresh untouched');
 Pool.NeedsUpdate:=False;Pool.ResetLabels;Check(Pool.NeedsUpdate=ExpectedResetDirty,'reset dirty policy');CheckBlocks;
 Pool.Cells[1,1].Count:=5;Pool.Cells[1,1].LabelValue:=6;N:=ClearCalls;Pool.Clear;Check(ClearCalls-N=16,'clear every cell');
 for I:=0 to 3 do for J:=0 to 3 do Check((Pool.Cells[I,J].Count=0)and(Pool.Cells[I,J].LabelValue=0),'clear cells');CheckBlocks;FinishCase;
end;
procedure ResizeCases;
var H,W,I,J,K,N,F,EH,EW:Integer;Topo:TTopology;
begin
 for H:=0 to 4 do for W:=0 to 4 do begin
 StartCase;NewPool(4,4);SetLength(Pool.Profiles,2);Pool.Profiles[0].Limit:=7;Pool.Profiles[1].Limit:=9;Pool.Profiles[1].Mode:=True;
 NodeItems[0]:=TListBase.Create;NodeItems[1]:=TListBase.Create;NodeItems[0].Count:=3;NodeItems[1].Count:=4;Pool.Nodes.Count:=2;
 Topo:=TTopology.Create;Pool.Topology:=Topo;Pool.Resize(2*H,2*W);Check((Pool.Height=2*H)and(Pool.Width=2*W),'new dimensions');Check(TopologyCalls=1,'topology resized once');Topo.Free;Pool.Topology:=nil;
 Check((NodeItems[0].Count=0)and(NodeItems[1].Count=0),'old nodes cleared');Check(Length(Pool.Cells)=2*H,'cell rows');Check(Length(Pool.Paths)=2*H+1,'path rows plus border');Check(Length(Pool.Blocks)=H,'block rows');
 for I:=0 to High(Pool.Cells)do begin Check(Length(Pool.Cells[I])=2*W,'cell columns');for J:=0 to High(Pool.Cells[I])do Check((Pool.Cells[I,J]<>nil)and not Pool.Cells[I,J].Flag and(Pool.Cells[I,J].LabelValue=0),'new cell constructed');end;
 for I:=0 to High(Pool.Paths)do begin Check(Length(Pool.Paths[I])=2*W+1,'path columns plus border');for J:=0 to High(Pool.Paths[I])do Check((Pool.Paths[I,J].Y=I)and(Pool.Paths[I,J].X=J),'path coordinates');end;
 Check((Pool.Profiles[0].Limit=7)and(Pool.Profiles[1].Limit=9)and Pool.Profiles[1].Mode,'profile settings preserved');
 N:=0;F:=1;while F<Max(2*H,2*W)do begin F:=F*2;Inc(N);end;if(H=0)or(W=0)then N:=0;
 for I:=0 to 1 do begin Check(Length(Pool.Profiles[I].Levels)=N,'profile level count');F:=1;
 for J:=0 to N-1 do begin F:=F*2;EH:=(2*H+F-1)div F;if EH<1 then EH:=1;EW:=(2*W+F-1)div F;if EW<1 then EW:=1;
 Check(Length(Pool.Profiles[I].Levels[J])=EH,'profile rows');for K:=0 to EH-1 do Check(Length(Pool.Profiles[I].Levels[J,K])=EW,'profile columns');end;end;
 Check(Pool.NeedsUpdate,'resize dirty');CheckBlocks;FinishCase;
 end;
end;
procedure MaskCases;
var M:TMask;I,J,AngleMode,Pattern,Expected,N:Integer;A:Single;
begin
 for Pattern:=0 to 1 do for AngleMode:=0 to 1 do begin
 StartCase;NewPool(8,8);M:=TMask.Create(2,4);MaskPattern:=Pattern;A:=0;if AngleMode=1 then A:=Pi/2;
 ExpectedOld:=0;Pool.ApplyMask(M,4,4,A,5);Check(MaskCalls>0,'mask queried');
 for I:=0 to 7 do for J:=0 to 7 do begin Expected:=0;
 if AngleMode=0 then begin
 if(Pattern=0)and(I>=3)and(I<=4)and(J>=2)and(J<=5)then Expected:=5;
 if(Pattern=1)and(I=4)and(J=4)then Expected:=5;
 end else begin
 if(Pattern=0)and(I>=2)and(I<=5)and(J>=4)and(J<=5)then Expected:=5;
 if(Pattern=1)and(I=4)and(J=4)then Expected:=5;
 end;
 Check(Pool.Cells[I,J].LabelValue=Expected,'golden rotated mask');end;
 CheckBlocks;M.Free;FinishCase;
 end;
 StartCase;NewPool(4,4);M:=TMask.Create(1,1);MaskPattern:=0;ExpectedOld:=0;Pool.ApplyMask(M,0,0,0,7);
 for I:=0 to 3 do for J:=0 to 3 do Check((Pool.Cells[I,J].LabelValue=7)=((I=0)and(J=0)),'clipped corner point mask');CheckBlocks;M.Free;FinishCase;
end;
procedure FailureCases;
var I:Integer;
begin
 for I:=1 to 22 do begin StartCase;FailNew:=I;try Pool:=TPool.Create(16,16);Check(False,'factory exception expected');except on E:Exception do Check(E.Message='factory failure','factory exception propagated');end;
 Pool:=nil;Check(Live=0,'constructor exception resource cleanup model');SetLength(Registry,0);end;
 StartCase;FailOp:=Ord(psSetPool);try Pool:=TPool.Create(16,16);Check(False,'service exception expected');except on E:Exception do Check(E.Message='service failure','service exception propagated');end;Pool:=nil;Check(Live=0,'service failure cleanup');SetLength(Registry,0);
 StartCase;PoolModels:=False;try try RoundValue(0);Check(False,'native guard required');except on E:Exception do Check(E.Message='Retained native pool boundary','guard reason');end;finally PoolModels:=True;end;Check(Live=0,'guard no ownership');
 Check((RoundValue(1.5)=2)and(RoundValue(2.5)=2)and(RoundValue(-1.5)=-2),'native nearest-even rounding');
end;
begin
 try
 SetRoundMode(rmNearest);PoolModels:=True;PoolHook:=Hook;Empty.Changed:=False;Empty.Blocked:=False;Default:=Empty;EmptyBlock:=@Empty;DefaultBlock:=@Default;
 Layout;CollisionCases;ResizeCases;MaskCases;FailureCases;
 Writeln('checks ',Checks,' models ',PoolModelCalls,' cases ',Cases,' live ',Live);
 except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;
end.
