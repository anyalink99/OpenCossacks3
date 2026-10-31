unit C3TerrainMesh;
interface
uses Classes,SysUtils,C3TerrainModelState;
type
 TLevels=array[0..1,0..1]of ShortInt;
 TPoint=record X,Y:Integer;end;
 TVector4=record X,Y,Z,W:Single;end;PVector4=^TVector4;
 THeights=array of array of Single;
 TCellRecord=packed record Levels:TLevels;Flags:array[0..1,0..1]of Byte;Material:ShortInt;Variant:Byte;ReservedA,ReservedB:ShortInt;Dirty:Boolean;end;
 TCell=packed object
  Levels:TLevels;Flags:array[0..1,0..1]of Byte;Material:ShortInt;Variant:Byte;ReservedA,ReservedB:ShortInt;Dirty:Boolean;
  function MinLevel:ShortInt;function MaxLevel:ShortInt;function Height:ShortInt;function Flat:Boolean;
  procedure Normalize;function CountFlag(Value:Byte):Integer;
 end;
 TCellGrid=array of array of TCell;
 TTerrainArchive=class;TSceneRoot=class;TDefinition=class;TDefinitionLibrary=class;TMaterialLibraries=class;TPosition=class;
 TProxy=class;TWater=class;
 TCliffs=array of array of TProxy;TWaters=array of array of TWater;
 TTerrainData=class
  Width,Height,BlockSize,Unknown10:Integer;Tiles:Pointer;Heights:THeights;Blocks:Pointer;Cells:TCellGrid;
  Gap024:array[0..7]of Byte;Ready:Boolean;Pad02D:array[0..2]of Byte;Cliffs:TCliffs;Waters:TWaters;Gap038:array[0..19]of Byte;Dirty:Boolean;
  function CellValue(X,Y:Integer):TCell;procedure WriteCell(X,Y:Integer;Value:TCellRecord);function MaterialAt(X,Y:Integer):ShortInt;
  procedure ReadCell(X,Y:Integer;var Value:TCellRecord);function SplitCell(X,Y:Integer;var A,B:TPoint):Boolean;
  function HeightAt(X,Y:Integer):Single;
  function CliffAt(X,Y:Integer):TProxy;function WaterAt(X,Y:Integer):TWater;
  procedure SetCliff(X,Y:Integer;Value:TProxy);procedure SetWater(X,Y:Integer;Value:TWater);
 end;
 TTexture=class Gap004:array[0..$73]of Byte;Width:Integer;end;
 TMaterial=class Gap004:array[0..$3F]of Byte;Texture:TTexture;end;
 TDefinitionTemplate=class Gap004:array[0..$9B]of Byte;Material:TMaterial;end;
 TBatch=class Gap004:array[0..$2B]of Byte;FValue:Integer;property Value:Integer read FValue write FValue;end;
 TBatchView=record VMT:Pointer;Gap004:array[0..$2B]of Byte;Value:Integer;end;PBatchView=^TBatchView;
 TDrawState=class Gap004:array[0..$4F]of Byte;FWater:TBatch;Gap058:Integer;Cliff:TBatch;property Water:TBatch read FWater write FWater;end;
 TWaterHandler=class Gap004:array[0..$F]of Byte;FTarget:TBatch;property Target:TBatch read FTarget write FTarget;function Lifetime:Single;end;
 TDetailSettings=class procedure Commit;end;
 TDetail=class Gap004:array[0..$B]of Byte;CurrentSize:Single;function Configure(Index:Integer;Value:Single):TDetailSettings;procedure Refresh;end;
 TWaterBatches=class function Add(Handler:TWaterHandler;Slot:Integer;Flag:Boolean;Lifetime:Single;Callback:TNotifyEvent):TBatch;end;
 TCliffBatches=class function Add(Detail:TDetail;Texture:TTexture;Before,After:TNotifyEvent;Scale:Single):TBatch;end;
 TDefinition=class Gap004:array[0..$9F]of Byte;Template:TDefinitionTemplate;Gap0A8:array[0..$1F]of Byte;Shape:TVector4;Gap0D8:array[0..$17]of Byte;Name:AnsiString;Gap0F4:array[0..7]of Byte;UseCount:Integer;end;
 TPosition=class ModelVector:TVector4;procedure SetVector(const Value:TVector4);end;
 TNodeFlag=(nf0,nf1,nf2,nf3,nf4,nf5,nf6,nf7);TNodeFlags=set of TNodeFlag;
 TNodeBase=class
  Gap004:array[0..$37]of Byte;Flags3C:TNodeFlags;Gap03D:array[0..6]of Byte;Position:TPosition;Gap048:array[0..$4F]of Byte;DrawState:TDrawState;Gap09C:Integer;
  destructor Destroy;override;
 end;
 TProxyBase=class(TNodeBase)
  UnknownA0:Pointer;constructor Create(Owner:TObject);procedure SetOption(Value:Boolean);
 end;
 TWaterBase=class(TNodeBase)constructor Create(Owner:TObject);end;
 TProxy=class(TProxyBase)
  Definition:TDefinition;
  constructor Create(Owner:TObject);procedure SetDefinition(Value:TDefinition);
 end;
 TWater=class(TWaterBase)
  Terrain:TTerrainArchive;FlagA4:Boolean;Pad0A5:array[0..2]of Byte;ValueA8,ValueAC,ValueB0,ValueB4:Pointer;
  constructor Create(Owner:TObject);
 end;
 TDefinitionLibrary=class
  Gap004:array[0..$3AF]of Byte;Initialized:Boolean;Gap3B5:array[0..$16]of Byte;Counts:array[0..127]of Byte;
  procedure Initialize;function FindPattern(Name:AnsiString;Variant:Byte;const Heights:TVector4):TDefinition;function AddPattern(Name:AnsiString;Variant:Byte;const Heights:TVector4):TDefinition;
  function GetPattern(const Name:AnsiString;Variant:Byte;const Heights:TVector4):TDefinition;
  procedure Release(Value:TDefinition);
 end;
 TLibraryList=class function Item(Index:Integer):TDefinitionLibrary;end;
 TMaterialLibraries=class
  Gap004:array[0..$F]of Byte;Items:TLibraryList;Gap018:Integer;Default:TDefinitionLibrary;
  function Count:Integer;function Item(Index:Integer):TDefinitionLibrary;end;
 TSceneRoot=class
  Gap004:array[0..$19B]of Byte;WaterBatches:TWaterBatches;Gap1A4:Integer;CliffBatches:TCliffBatches;
  procedure CliffCallback(Sender:TObject);procedure WaterCallback(Sender:TObject);
  procedure V00;virtual;abstract;
  procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;
  procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;
  procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;
  procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;
  procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;
  procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;
  procedure V34;virtual;abstract;
  procedure V38;virtual;abstract;
  procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;
  procedure V44;virtual;abstract;
  procedure V48;virtual;abstract;
  procedure V4C;virtual;abstract;
  procedure V50;virtual;abstract;
  procedure V54;virtual;abstract;
  procedure V58;virtual;abstract;
  procedure V5C;virtual;abstract;
  procedure V60;virtual;abstract;
  procedure V64;virtual;abstract;
  procedure V68;virtual;abstract;
  procedure V6C;virtual;abstract;
  procedure V70;virtual;abstract;
  procedure Attach(Child:TObject);virtual;abstract;
  procedure V78;virtual;abstract;
  procedure V7C;virtual;abstract;
  procedure Remove(Child:TObject;FreeObject:Boolean);virtual;abstract;
 end;
 TProxyClass=class of TProxy;TWaterClass=class of TWater;
 THeightGrid=class
  Width,Height:Integer;Gap00C:array[0..7]of Byte;Values:THeights;
  function HeightAt(X,Y:Integer):Single;procedure SetHeight(X,Y:Integer;Value:Single);procedure Changed(X,Y:Integer;Flag:Byte);
  property Items[X,Y:Integer]:Single read HeightAt write SetHeight;
 end;
 TTerrainRender=class
  Gap004:array[0..$A3]of Byte;Layers:array[0..7]of THeightGrid;Gap0C8:array[0..$27]of Byte;FlagF0:Boolean;Gap0F1:array[0..$22]of Byte;Archive:TTerrainArchive;
  procedure RebuildMesh;
 end;
 TTerrainArchive=class
  Gap004:array[0..$C3]of Byte;Data:TTerrainData;Material:Pointer;Base:TMaterialLibraries;Width,Height:Integer;Root:TSceneRoot;WaterHandler:TWaterHandler;Detail:TDetail;
  procedure RebuildCliffs(X,Y:Integer);procedure AttachCliff(Value:TProxy);procedure AttachWater(Value:TWater);
  procedure UpdateCell(X,Y:Integer);procedure WriteCellPattern(X,Y:Integer;const Name:AnsiString);
 end;
var NativeProxyClass:TProxyClass;NativeWaterClass:TWaterClass;EmptyVector:PVector4;FixtureLibrary:TDefinitionLibrary;FixtureDefinition:TDefinition;FixtureBatches:TList;
procedure JoinHorizontal(A,B:THeightGrid);procedure JoinVertical(A,B:THeightGrid);
function MinInteger(A,B:Integer):Integer;function MaxInteger(A,B:Integer):Integer;
procedure NormalizeCell(var Cell:TCellRecord);
function CellHeight(const Cell:TCellRecord):ShortInt;function CellMin(const Cell:TCellRecord):ShortInt;
function MakeVector4(X,Y,Z,W:Single):TVector4;procedure MakeHeights(X,Y,Z,W:Single;var Value:TVector4);
function UpperPath(const Value:AnsiString):AnsiString;function SpecialIndex(const Value:AnsiString):ShortInt;
function PatternIndex(Value:AnsiString):ShortInt;function VectorEqual(A,B:PVector4):Boolean;
function FlatPattern4(Value:ShortString):Boolean;
function FlatPattern(Value:ShortString):Boolean;function SpecialPattern(const Value:AnsiString):Boolean;
function CellIsFlat(var Cell:TCellRecord):Boolean;
function CellPattern(var Levels:TLevels):AnsiString;
function WithinBounds(Value,Minimum,Maximum:Integer):Boolean;
function InRangeFloat(Value,Minimum,Maximum:Single):Boolean;
function ColorBytes(A,B,C,D:Byte):TVector4;
function MatchCorners(const A,B:TVector4;Mask:Integer):AnsiString;
function FlipIndex(Value:Byte):Byte;function CountFlags(var Cell:TCellRecord;Value:Byte):Integer;
function CombineA(A,B:Integer):Integer;function CombineB(A,B:Integer):Integer;function Compatible(A,B:Integer):Boolean;
function FlipFlag(Value:Byte):Byte;
function InRange(Value,Minimum,Maximum:Integer):Boolean;
implementation
procedure Model;begin if not C3TerrainModelState.Enabled then raise Exception.Create('Terrain models disabled');Inc(C3TerrainModelState.Calls);end;
procedure Boundary;begin raise Exception.Create('Retained native terrain mesh boundary');end;
function MinInteger(A,B:Integer):Integer;begin Model;if A<B then Result:=A else Result:=B;end;
function MaxInteger(A,B:Integer):Integer;begin Model;if A>B then Result:=A else Result:=B;end;
function InRange(Value,Minimum,Maximum:Integer):Boolean;
begin if(Minimum>Maximum)or(Minimum>Value)or(Value>Maximum)then Result:=False else Result:=True;end;
function WithinBounds(Value,Minimum,Maximum:Integer):Boolean;begin Model;Result:=InRange(Value,Minimum,Maximum);end;
function InRangeFloat(Value,Minimum,Maximum:Single):Boolean;begin Model;Result:=(Value>=Minimum)and(Value<=Maximum);end;
function ColorBytes(A,B,C,D:Byte):TVector4;begin Model;Result.X:=A;Result.Y:=B;Result.Z:=C;Result.W:=D;end;
function MatchCorners(const A,B:TVector4;Mask:Integer):AnsiString;begin Model;Result:=ModelPattern;end;
function FlipIndex(Value:Byte):Byte;begin Model;Result:=1-Value;end;
function CountFlags(var Cell:TCellRecord;Value:Byte):Integer;begin Model;Result:=TCell(Cell).CountFlag(Value);end;
function CombineA(A,B:Integer):Integer;begin Model;Result:=A or B;end;
function CombineB(A,B:Integer):Integer;begin Model;Result:=A and B;end;
function Compatible(A,B:Integer):Boolean;begin Model;Result:=CompatibleResult;end;
function FlipFlag(Value:Byte):Byte;begin Model;Result:=Byte(Value=0);end;
procedure TTerrainData.ReadCell(X,Y:Integer;var Value:TCellRecord);begin Model;Move(Cells[X,Y],Value,13);end;
function TTerrainData.SplitCell(X,Y:Integer;var A,B:TPoint):Boolean;
type PCell=^TCellRecord;
var SelfHome:TTerrainData absolute Self;XHome:Integer absolute X;YHome:Integer absolute Y;ResultHome:Boolean absolute Result;
 I,J,P,Q:Integer;PHome:Integer absolute P;QHome:Integer absolute Q;MaskA:Integer;MaskAHome:Integer absolute MaskA;MaskB:Integer;MaskBHome:Integer absolute MaskB;Cell:PCell;OtherI,OtherJ,DX,DY:Integer;
begin
 Result:=False;if WithinBounds(X,0,Width-1)and WithinBounds(Y,0,Height-1)then begin
  Cell:=PCell(@Cells[X,Y]);if Byte(CountFlags(Cell^,1))>=2 then begin
   for I:=0 to 1 do for J:=0 to 1 do if Cell.Flags[I,J]<>0 then begin P:=I;Q:=J;Break;end;
   if Cell.Flags[FlipIndex(P),FlipIndex(Q)]=0 then begin
    if Cell.Flags[P,FlipIndex(Q)]<>0 then begin OtherI:=P;OtherJ:=FlipIndex(Q);end else begin OtherI:=FlipIndex(P);OtherJ:=Q;end;
    DX:=Abs(P-OtherI);DY:=Abs(Q-OtherJ);
    if WithinBounds(X+DX,0,Width-1)and WithinBounds(Y+DY,0,Height-1)then begin
     MaskA:=CombineA(Integer(Cell.Flags),Integer(Cells[X+DX,Y+DY].Flags));MaskB:=CombineB(Integer(Cell.Flags),Integer(Cells[X+DX,Y+DY].Flags));
     if Compatible(MaskA,MaskB)then begin Result:=True;A.X:=X;A.Y:=Y;B.X:=DX+X;B.Y:=DY+Y;end;
    end;
   end;
  end;
 end;
end;
procedure TTerrainArchive.WriteCellPattern(X,Y:Integer;const Name:AnsiString);
var SelfHome:TTerrainArchive absolute Self;D:TTerrainData;DHome:TTerrainData absolute D;Heights:TVector4;HeightsHome:TVector4 absolute Heights;Cell:TCellRecord;CellHome:TCellRecord absolute Cell;
begin
 if(X>=0)and(X<Width)and(Y>=0)and(Y<Height)then begin
  D:=Data;if(not D.CellValue(X,Y).Dirty)and(not SpecialPattern(Name))then Exit;
  D.ReadCell(X,Y,Cell);Cell.Dirty:=False;D.WriteCell(X,Y,Cell);
  if D.CliffAt(X,Y)<>nil then begin Root.Remove(D.CliffAt(X,Y),False);D.CliffAt(X,Y).Destroy;D.SetCliff(X,Y,nil);end;
  if D.WaterAt(X,Y)<>nil then begin Root.Remove(D.WaterAt(X,Y),False);D.WaterAt(X,Y).Destroy;D.SetWater(X,Y,nil);end;
  if not FlatPattern4(Name)then begin
   MakeHeights(D.HeightAt(X,D.Height-Y),D.HeightAt(X+1,D.Height-Y),D.HeightAt(X,D.Height-(Y+1)),D.HeightAt(X+1,D.Height-(Y+1)),Heights);
   D.SetCliff(X,Y,NativeProxyClass.Create(Root));
   D.CliffAt(X,Y).SetDefinition(Base.Item(D.MaterialAt(X,Y)).GetPattern(Name,Cell.Variant,Heights));
   D.CliffAt(X,Y).Position.SetVector(MakeVector4(X-D.Width*0.5,D.CellValue(X,Y).MinLevel,Y-D.Height*0.5,0));AttachCliff(D.CliffAt(X,Y));
  end;
  if Cell.ReservedA>-1 then begin
   D.SetWater(X,Y,NativeWaterClass.Create(Root));D.WaterAt(X,Y).Terrain:=Self;
   D.WaterAt(X,Y).Position.SetVector(MakeVector4(X-D.Width*0.5,Cell.ReservedB,Y-D.Height*0.5,0));AttachWater(D.WaterAt(X,Y));
  end;
 end;
end;
constructor TProxyBase.Create(Owner:TObject);begin Model;inherited Create;Position:=TPosition.Create;DrawState:=TDrawState.Create;Inc(NativeCtorCalls);end;
procedure TProxyBase.SetOption(Value:Boolean);begin Model;end;
constructor TWaterBase.Create(Owner:TObject);begin Model;inherited Create;Position:=TPosition.Create;DrawState:=TDrawState.Create;Inc(NativeCtorCalls);end;
constructor TProxy.Create(Owner:TObject);begin inherited Create(Owner);SetOption(True);Flags3C:=[nf3];end;
constructor TWater.Create(Owner:TObject);begin inherited Create(Owner);Flags3C:=[nf0];Terrain:=nil;FlagA4:=False;ValueA8:=nil;ValueAC:=nil;ValueB0:=nil;ValueB4:=nil;end;
destructor TNodeBase.Destroy;begin Model;Position.Free;DrawState.Free;inherited Destroy;end;
procedure TPosition.SetVector(const Value:TVector4);begin Model;ModelVector:=Value;Inc(PositionChanges);end;
procedure TProxy.SetDefinition(Value:TDefinition);begin Model;Definition:=Value;end;
procedure TDefinitionLibrary.Release(Value:TDefinition);begin Model;end;
procedure TDefinitionLibrary.Initialize;begin Model;Initialized:=True;end;
function TDefinitionLibrary.FindPattern(Name:AnsiString;Variant:Byte;const Heights:TVector4):TDefinition;begin Model;Inc(FindCalls);Result:=FixtureDefinition;end;
function TDefinitionLibrary.AddPattern(Name:AnsiString;Variant:Byte;const Heights:TVector4):TDefinition;begin Model;Inc(AddCalls);Result:=FixtureDefinition;end;
function UpperPath(const Value:AnsiString):AnsiString;begin Model;Result:=AnsiUpperCase(Value);end;
function SpecialIndex(const Value:AnsiString):ShortInt;begin Model;Result:=SpecialResult;end;
function VectorEqual(A,B:PVector4):Boolean;begin Model;Result:=(A.X=B.X)and(A.Y=B.Y)and(A.Z=B.Z)and(A.W=B.W);end;
function PatternIndex(Value:AnsiString):ShortInt;
var I,Multiplier:Byte;
begin
 Result:=-1;if(Length(Value)=4)or(Length(Value)=5)then begin
  Value:=UpperPath(Value);for I:=1 to Length(Value)do if not(Value[I]in ['0','1','A','B','C','H','L'])then Exit;
  if(Pos('H',Value)<1)and(Pos('L',Value)<1)then begin Result:=0;Multiplier:=1;for I:=4 downto 1 do begin Inc(Result,(Ord(Value[I])-Ord('A'))*Multiplier);Multiplier:=Multiplier*3;end;end
  else begin Result:=SpecialIndex(Value);if Result>-1 then Inc(Result,81);end;
 end;
end;
function TDefinitionLibrary.GetPattern(const Name:AnsiString;Variant:Byte;const Heights:TVector4):TDefinition;
var NameHome:AnsiString absolute Name;VariantHome:Byte absolute Variant;Found:TDefinition;N:Byte;Index:Integer;
begin
 Model;Result:=nil;Index:=PatternIndex(Name);
 if Index>=0 then begin N:=Counts[Index];if N<>0 then begin
  Variant:=Variant mod N;Found:=FindPattern(Name,Variant,Heights);if Found<>nil then Result:=Found else Result:=AddPattern(Name,Variant,Heights);
  if(Result<>nil)and not VectorEqual(@Result.Shape,EmptyVector)then Inc(Result.UseCount);
 end;end;
end;
function TLibraryList.Item(Index:Integer):TDefinitionLibrary;begin Model;Result:=FixtureLibrary;end;
function TMaterialLibraries.Count:Integer;begin Model;Result:=0;end;
function TMaterialLibraries.Item(Index:Integer):TDefinitionLibrary;
begin
 if InRange(Index,0,Count-1)then begin Result:=Items.Item(Index);if Result=nil then Result:=Default;if not Result.Initialized then Result.Initialize;end else Result:=Default;
end;
procedure TSceneRoot.CliffCallback(Sender:TObject);begin Boundary;end;
procedure TSceneRoot.WaterCallback(Sender:TObject);begin Boundary;end;
function TWaterHandler.Lifetime:Single;begin Model;Result:=2.5;end;
procedure TDetailSettings.Commit;begin Model;Free;end;
function TDetail.Configure(Index:Integer;Value:Single):TDetailSettings;begin Model;CurrentSize:=Value;Result:=TDetailSettings.Create;end;
procedure TDetail.Refresh;begin Model;end;
function TWaterBatches.Add(Handler:TWaterHandler;Slot:Integer;Flag:Boolean;Lifetime:Single;Callback:TNotifyEvent):TBatch;begin Model;if(TMethod(Callback).Code=nil)or(TMethod(Callback).Data=nil)then raise Exception.Create('Missing callback pair');Result:=TBatch.Create;FixtureBatches.Add(Result);end;
function TCliffBatches.Add(Detail:TDetail;Texture:TTexture;Before,After:TNotifyEvent;Scale:Single):TBatch;begin Model;if(TMethod(Before).Code=nil)or(TMethod(Before).Data<>TMethod(After).Data)then raise Exception.Create('Missing render callback pair');Result:=TBatch.Create;FixtureBatches.Add(Result);end;
procedure TTerrainArchive.AttachCliff(Value:TProxy);
begin
 Root.Attach(Value);if Value.Definition<>nil then begin
  if Value.Definition.Template.Material.Texture.Width<>Detail.CurrentSize then begin Detail.Configure(0,Value.Definition.Template.Material.Texture.Width).Commit;Detail.Refresh;end;
  Value.DrawState.Cliff:=Root.CliffBatches.Add(Detail,Value.Definition.Template.Material.Texture,Root.CliffCallback,Root.CliffCallback,0);
 end;
end;
procedure TTerrainArchive.AttachWater(Value:TWater);
var Draw:PBatchView;
begin
 Model;Root.Attach(Value);if Value<>nil then begin
  Draw:=Pointer(Root.WaterBatches.Add(WaterHandler,0,False,WaterHandler.Lifetime,Root.WaterCallback));
  Value.DrawState.Water:=TBatch(Draw);Draw.Value:=100;WaterHandler.Target:=TBatch(Draw);
 end;
end;
function TTerrainData.CellValue(X,Y:Integer):TCell;begin Model;Move(Cells[X,Y],Result,13);end;
procedure TTerrainData.WriteCell(X,Y:Integer;Value:TCellRecord);begin Model;Move(Value,Cells[X,Y],13);Ready:=False;Dirty:=True;end;
function TTerrainData.MaterialAt(X,Y:Integer):ShortInt;
var I,J:Integer;
begin
 if WithinBounds(X,0,Width-1)and WithinBounds(Y,0,Height-1)then begin
  Result:=Cells[X,Y].Material;if Result>-1 then Exit;
  for I:=X-1 to X+1 do for J:=Y-1 to Y+1 do
   if WithinBounds(I,0,Width-1)and WithinBounds(J,0,Height-1)then if Cells[I,J].Material>-1 then begin Result:=Cells[X,Y].Material;Exit;end;
 end;
 Result:=-1;
end;
function CellHeight(const Cell:TCellRecord):ShortInt;begin Boundary;Result:=0;end;
function CellMin(const Cell:TCellRecord):ShortInt;begin Boundary;Result:=0;end;
function MakeVector4(X,Y,Z,W:Single):TVector4;begin Model;Result.X:=X;Result.Y:=Y;Result.Z:=Z;Result.W:=W;end;
procedure MakeHeights(X,Y,Z,W:Single;var Value:TVector4);begin Model;Value.X:=X;Value.Y:=Y;Value.Z:=Z;Value.W:=W;end;
function FlatPattern(Value:ShortString):Boolean;begin Result:=(not SpecialPattern(Value))and((Value[1]=Value[0])and(Value[1]=Value[2])and(Value[2]=Value[3]));end;
function FlatPattern4(Value:ShortString):Boolean;begin Result:=(not SpecialPattern(Value))and((Value[2]=Value[1])and(Value[2]=Value[3])and(Value[3]=Value[4]));end;
function SpecialPattern(const Value:AnsiString):Boolean;begin Result:=(Pos('H',Value)>0)or(Pos('L',Value)>0);end;
procedure TTerrainArchive.RebuildCliffs(X,Y:Integer);
var YHome:Integer absolute Y;Name:AnsiString;NameHome:AnsiString absolute Name;Heights:TVector4;HeightsHome:TVector4 absolute Heights;Cell:TCellRecord;CellHome:TCellRecord absolute Cell;D:TTerrainData;
begin
 if(Data<>nil)and WithinBounds(X,0,Width-1)and WithinBounds(Y,0,Height-1)and(Data.CliffAt(X,Y)<>nil)and(Data.CliffAt(X,Y).Definition<>nil)then
 if Data.CellValue(X,Y).Dirty then begin
  if Data.WaterAt(X,Y)<>nil then begin Root.Remove(Data.WaterAt(X,Y),False);Data.WaterAt(X,Y).Destroy;Data.SetWater(X,Y,nil);end;
  Dec(Data.CliffAt(X,Y).Definition.UseCount);if Data.CliffAt(X,Y).Definition.UseCount<1 then Base.Item(Cell.Material).Release(Data.CliffAt(X,Y).Definition);
  Name:=Data.CliffAt(X,Y).Definition.Name;Root.Remove(Data.CliffAt(X,Y),False);Data.CliffAt(X,Y).Destroy;Data.SetCliff(X,Y,nil);
  Data.ReadCell(X,Y,Cell);Cell.Dirty:=False;Data.WriteCell(X,Y,Cell);
  if not FlatPattern(Name)then begin
   Data.SetCliff(X,Y,NativeProxyClass.Create(Root));D:=Data;
   MakeHeights(D.HeightAt(X,D.Height-Y),D.HeightAt(X+1,D.Height-Y),D.HeightAt(X,D.Height-(Y+1)),D.HeightAt(X+1,D.Height-(Y+1)),Heights);
   Data.CliffAt(X,Y).SetDefinition(Base.Item(Data.MaterialAt(X,Y)).GetPattern(Name,Cell.Variant,Heights));
   if Cell.ReservedA>-1 then begin
    Data.SetWater(X,Y,NativeWaterClass.Create(Root));Data.WaterAt(X,Y).Terrain:=Self;
    Data.WaterAt(X,Y).Position.SetVector(MakeVector4(X-Width*0.5,Cell.ReservedB,Y-Height*0.5,0));AttachWater(Data.WaterAt(X,Y));
   end;
   if SpecialPattern(Name)then begin
    if Data.CliffAt(X,Y)<>nil then Data.CliffAt(X,Y).Position.SetVector(MakeVector4(X-Width*0.5,Data.CellValue(X,Y).MinLevel,Y-Height*0.5,0));
   end else begin
    if Data.CliffAt(X,Y)<>nil then Data.CliffAt(X,Y).Position.SetVector(MakeVector4(X-Width*0.5,Data.CellValue(X,Y).Height,Y-Height*0.5,0));
   end;
   AttachCliff(Data.CliffAt(X,Y));
  end else begin
   D:=Data;MakeHeights(D.HeightAt(X,D.Height-Y),D.HeightAt(X+1,D.Height-Y),D.HeightAt(X,D.Height-(Y+1)),D.HeightAt(X+1,D.Height-(Y+1)),Heights);
   if Cell.ReservedA>-1 then begin
    Data.SetWater(X,Y,NativeWaterClass.Create(Root));Data.WaterAt(X,Y).Terrain:=Self;
    if Data.WaterAt(X,Y)<>nil then Data.WaterAt(X,Y).Position.SetVector(MakeVector4(X-Width*0.5,Cell.ReservedB,Y-Height*0.5,0));AttachWater(Data.WaterAt(X,Y));
   end;
  end;
 end;
end;
procedure NormalizeCell(var Cell:TCellRecord);begin Model;TCell(Cell).Normalize;end;
function CellIsFlat(var Cell:TCellRecord):Boolean;begin Model;Result:=TCell(Cell).Flat;end;
function CellPattern(var Levels:TLevels):AnsiString;
var I,J:Byte;
begin Result:='';for I:=0 to 1 do for J:=0 to 1 do case Levels[J,I]of 0:Result:=Result+'A';1:Result:=Result+'B';2:Result:=Result+'C';end;end;
procedure TTerrainArchive.UpdateCell(X,Y:Integer);
var XHome:Integer absolute X;YHome:Integer absolute Y;
 I,J:Byte;A,B:TPoint;Text:ShortString;Current,CA,CB:TCellRecord;D:TTerrainData;
begin
 if(Data<>nil)and WithinBounds(X,0,Width-1)and InRangeFloat(Y,0,Height-1)then begin
  D:=Data;
  if D.SplitCell(X,Y,A,B)then begin
   D.ReadCell(A.X,A.Y,CA);D.ReadCell(B.X,B.Y,CB);
   if CellIsFlat(CA) and CellIsFlat(CB) then Exit;
   NormalizeCell(CA);NormalizeCell(CB);
   Text:=MatchCorners(ColorBytes(CA.Levels[0,0],CA.Levels[0,1],CA.Levels[1,0],CA.Levels[1,1]),ColorBytes(CB.Levels[0,0],CB.Levels[0,1],CB.Levels[1,0],CB.Levels[1,1]),Integer(CA.Flags));
   if Text=''then begin
    Text:=CellPattern(CA.Levels);WriteCellPattern(A.X,A.Y,Text);Text:=CellPattern(CB.Levels);WriteCellPattern(B.X,B.Y,Text);
   end else begin WriteCellPattern(A.X,A.Y,Text+'0');WriteCellPattern(B.X,B.Y,Text+'1');end;
  end else begin
   D.ReadCell(X,Y,Current);
   if Current.Dirty then begin
    NormalizeCell(Current);Text:='';
    for I:=0 to 1 do for J:=0 to 1 do case Current.Levels[J,I]of 0:Text:=Text+'A';1:Text:=Text+'B';2:Text:=Text+'C';end;
    if Integer(FlipFlag(Current.Flags[0,0]))+Integer(FlipFlag(Current.Flags[0,1]))+Integer(FlipFlag(Current.Flags[1,0]))+Integer(FlipFlag(Current.Flags[1,1]))=4 then Text:='';
    WriteCellPattern(X,Y,Text);
   end;
  end;
 end;
end;
procedure THeightGrid.Changed(X,Y:Integer;Flag:Byte);begin Model;Inc(HeightChanges);LastX:=X;LastY:=Y;LastFlag:=Flag;end;
function THeightGrid.HeightAt(X,Y:Integer):Single;
begin if(X>-1)and(X<Width+1)and(Y>-1)and(Y<Height+1)then Result:=Values[X,Y]else Result:=0;end;
procedure THeightGrid.SetHeight(X,Y:Integer;Value:Single);
begin if(X>-1)and(X<Width+1)and(Y>-1)and(Y<Height+1)then begin Values[X,Y]:=Value;Changed(X,Y,0);end;end;
function TTerrainData.HeightAt(X,Y:Integer):Single;
begin if(X>-1)and(X<Width+1)and(Y>-1)and(Y<Height+1)then Result:=Heights[X,Y]else Result:=0;end;
function TTerrainData.CliffAt(X,Y:Integer):TProxy;
begin if(X>-1)and(X<Width)and(Y>-1)and(Y<Height)then Result:=Cliffs[X,Y]else Result:=nil;end;
function TTerrainData.WaterAt(X,Y:Integer):TWater;
begin if(X>-1)and(X<Width)and(Y>-1)and(Y<Height)then Result:=Waters[X,Y]else Result:=nil;end;
procedure TTerrainData.SetCliff(X,Y:Integer;Value:TProxy);
begin if(X>-1)and(X<Width)and(Y>-1)and(Y<Height)then Cliffs[X,Y]:=Value;end;
procedure TTerrainData.SetWater(X,Y:Integer;Value:TWater);
begin if(X>-1)and(X<Width)and(Y>-1)and(Y<Height)then Waters[X,Y]:=Value;end;
function TCell.MinLevel:ShortInt;
var I,J:Byte;
begin Result:=Levels[0,0];for I:=0 to 1 do for J:=0 to 1 do Result:=MinInteger(Result,Levels[I,J]);end;
function TCell.MaxLevel:ShortInt;
var I,J:Byte;
begin Result:=Levels[0,0];for I:=0 to 1 do for J:=0 to 1 do Result:=MaxInteger(Result,Levels[I,J]);end;
function TCell.Height:ShortInt;begin Result:=MinLevel;end;
function TCell.Flat:Boolean;begin Result:=MaxLevel=0;end;
procedure TCell.Normalize;
var N:ShortInt;I,J:Byte;
begin N:=MinLevel;if Abs(N)>0 then for I:=0 to 1 do for J:=0 to 1 do Dec(Levels[I,J],N);end;
function TCell.CountFlag(Value:Byte):Integer;
begin Result:=0;if Flags[0,0]=Value then Inc(Result);if Flags[0,1]=Value then Inc(Result);if Flags[1,0]=Value then Inc(Result);if Flags[1,1]=Value then Inc(Result);end;
procedure JoinHorizontal(A,B:THeightGrid);
var I,Edge:Integer;Total:Single;Count:Integer;EdgeHome:Integer absolute Edge;
begin
 Edge:=A.Height;
 for I:=0 to A.Width do begin
  Total:=0;Count:=0;
  if I<>0then begin
   Total:=Total+A.HeightAt(I-1,Edge);
   Total:=Total+B.HeightAt(I-1,0);
   Total:=Total+A.HeightAt(I-1,Edge-1);
   Total:=Total+B.HeightAt(I-1,1);
   Inc(Count,4);
  end;
   Total:=Total+A.HeightAt(I,Edge);
   Total:=Total+B.HeightAt(I,0);
   Total:=Total+A.HeightAt(I,Edge-1);
   Total:=Total+B.HeightAt(I,1);
   Inc(Count,4);
  if I<>B.Width then begin
   Total:=Total+A.HeightAt(I+1,Edge);
   Total:=Total+B.HeightAt(I+1,0);
   Total:=Total+A.HeightAt(I+1,Edge-1);
   Total:=Total+B.HeightAt(I+1,1);
   Inc(Count,4);
  end;
  A.SetHeight(I,Edge,Total/Count);B.SetHeight(I,0,Total/Count);
 end;
end;
procedure JoinVertical(A,B:THeightGrid);
var AHome:THeightGrid absolute A;I,Edge:Integer;Total:Single;Count:Integer;
begin
 Edge:=A.Width;
 for I:=0 to A.Height do begin
  Total:=0;Count:=0;
  if I<>0then begin
   Total:=Total+A.HeightAt(Edge,I-1);
   Total:=Total+B.HeightAt(0,I-1);
   Total:=Total+A.HeightAt(Edge-1,I-1);
   Total:=Total+B.HeightAt(1,I-1);
   Inc(Count,4);
  end;
   Total:=Total+A.HeightAt(Edge,I);
   Total:=Total+B.HeightAt(0,I);
   Total:=Total+A.HeightAt(Edge-1,I);
   Total:=Total+B.HeightAt(1,I);
   Inc(Count,4);
  if Edge<>B.Width then begin
   Total:=Total+A.HeightAt(Edge,I+1);
   Total:=Total+B.HeightAt(0,I+1);
   Total:=Total+A.HeightAt(Edge-1,I+1);
   Total:=Total+B.HeightAt(1,I+1);
   Inc(Count,4);
  end;
  A.SetHeight(Edge,I,Total/Count);B.SetHeight(0,I,Total/Count);
 end;
end;
procedure TTerrainRender.RebuildMesh;
var X,Y:Integer;Grid:THeightGrid;
begin
 if Archive<>nil then begin
  JoinHorizontal(Layers[0],Layers[1]);JoinHorizontal(Layers[1],Layers[2]);JoinHorizontal(Layers[5],Layers[6]);JoinHorizontal(Layers[6],Layers[7]);
  JoinVertical(Layers[0],Layers[3]);JoinVertical(Layers[3],Layers[5]);JoinVertical(Layers[2],Layers[4]);JoinVertical(Layers[4],Layers[7]);
  Grid:=Layers[0];Y:=Grid.Height;X:=Grid.Width;Grid.SetHeight(X,Y,Archive.Data.HeightAt(0,Archive.Data.Height));
  Y:=0;X:=Layers[2].Width;Layers[2].SetHeight(X,Y,Archive.Data.HeightAt(Archive.Data.Width,Archive.Data.Height));
  Y:=0;X:=0;Layers[7].SetHeight(X,Y,Archive.Data.HeightAt(Archive.Data.Width,0));
  Grid:=Layers[5];Y:=Grid.Height;X:=0;Grid.SetHeight(X,Y,Archive.Data.HeightAt(0,0));
  X:=Layers[1].Width;for Y:=0 to Layers[1].Height do Layers[1].SetHeight(X,Y,Archive.Data.HeightAt(Y,Archive.Data.Height));
  X:=0;for Y:=0 to Layers[6].Height do Layers[6].SetHeight(X,Y,Archive.Data.HeightAt(Y,0));
  Y:=Layers[3].Height;for X:=0 to Layers[3].Width do Layers[3].SetHeight(X,Y,Archive.Data.HeightAt(0,Layers[3].Width-X));
  Y:=0;for X:=0 to Layers[4].Width do Layers[4].SetHeight(X,Y,Archive.Data.HeightAt(Archive.Data.Width,Layers[4].Width-X));
  FlagF0:=True;
 end;
end;
end.
