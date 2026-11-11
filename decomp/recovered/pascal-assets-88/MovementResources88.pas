unit MovementResources88;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,AssetLocomotion83,AssetRead83,MovementAnimation64,ReaderNative64,MaterialDefinitions88;
type
 TMovementInfoResourceView=class;TMovementPresetResourceView=class;
 TAnimationNameIndexView=class(TObject)
  function FindIndex(const Name:AnsiString):Integer;
 end;
 TAnimationResolveContextView=class(TObject)
  Reserved004:array[0..283]of Byte;Animations:TAnimationNameIndexView;
 end;
 TAnimationResolveOwnerView=class(TObject)
  function AnimationContext:TAnimationResolveContextView;
 end;
 TStepUpperBound=packed record case Integer of 0:(Value:Single);1:(Bits:Cardinal);end;
 TMovementInfoResourceView=class(TObject)
  Owner:TMovementPresetResourceView;Index:Integer;
  MoveStep,TurnRadius,IntervalMin,IntervalMax,AccelStart,AccelStop,MaxTurnAngle:Single;
  NextMoveStep:TStepUpperBound;
  AnimCycle:AnsiString;CycleIndex:Integer;AnimStart:AnsiString;StartIndex:Integer;
  AnimStop:AnsiString;StopIndex:Integer;AnimInc:AnsiString;IncIndex:Integer;
  AnimDec:AnsiString;DecIndex:Integer;AnimTLeft:AnsiString;TLeftIndex:Integer;
  AnimTRight:AnsiString;TRightIndex:Integer;
  constructor Create(AOwner:TMovementPresetResourceView);
  function Next:TMovementInfoResourceView;function Previous:TMovementInfoResourceView;
  function ResolveCycle(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveDec(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveInc(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveStart(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveStop(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveTLeft(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveTRight(Actor:TAnimationResolveOwnerView):Integer;
 end;
 TMovementInfoArray=array[0..65535]of TMovementInfoResourceView;PMovementInfoArray=^TMovementInfoArray;
 TMovementItemsView=class(TObject)
  Reserved004:Integer;Values:PMovementInfoArray;Count:Integer;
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
  procedure Clear;virtual;abstract;
  function Add(Item:TObject):Integer;
  procedure Exchange(A,B:Integer);
  function Last:TMovementInfoResourceView;
 end;
 TMovementPresetResourceView=class(TLocomotionProfileView)
  constructor Create;
  procedure Clear;procedure Sort;
  function Count:Integer;function Item(Index:Cardinal):TMovementInfoResourceView;
  function AddNew:TMovementInfoResourceView;
  function HasPoints:Boolean;
  procedure ReadNode(Node:TDefinitionNode);
  function ResolveIdle(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveIdleStop(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveIdleTurnLeft(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveIdleTurnRight(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveForward(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveBackward(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveLeft(Actor:TAnimationResolveOwnerView):Integer;
  function ResolveRight(Actor:TAnimationResolveOwnerView):Integer;
 end;
 TMovementProfileLibraryView=class(TObject)
  Items:TMovementItemsView;FileName:AnsiString;
  function Count:Integer;procedure Clear;
  function Item(Index:Cardinal):TMovementPresetResourceView;
  function Add:TMovementPresetResourceView;
  function Find(const Name:AnsiString):TMovementPresetResourceView;
  procedure ReadNode(Node:TDefinitionNode);
  procedure LoadFromFile(const Name:AnsiString);
 end;
implementation
constructor TMovementPresetResourceView.Create;begin raise Exception.Create('Native owning movement preset factory');end;
function TMovementProfileLibraryView.Count:Integer;begin raise Exception.Create('Native movement preset count');end;
function TAnimationNameIndexView.FindIndex(const Name:AnsiString):Integer;begin raise Exception.Create('Native actor animation name index');end;
function TAnimationResolveOwnerView.AnimationContext:TAnimationResolveContextView;begin raise Exception.Create('Native actor animation context');end;
constructor TMovementInfoResourceView.Create(AOwner:TMovementPresetResourceView);begin raise Exception.Create('Native owning movement point factory');end;
function TMovementItemsView.Add(Item:TObject):Integer;begin raise Exception.Create('Native owning movement list insertion');end;
procedure TMovementItemsView.Exchange(A,B:Integer);begin raise Exception.Create('Native movement list exchange');end;
function TMovementItemsView.Last:TMovementInfoResourceView;begin raise Exception.Create('Native movement list last element');end;
function TMovementPresetResourceView.Count:Integer;begin raise Exception.Create('Native movement point count');end;
function TMovementPresetResourceView.Item(Index:Cardinal):TMovementInfoResourceView;
begin if Index<TMovementItemsView(Items).Count then Result:=TMovementItemsView(Items).Values^[Index]else Result:=nil;end;
function TMovementPresetResourceView.AddNew:TMovementInfoResourceView;
begin Result:=TMovementInfoResourceView.Create(Self);TMovementItemsView(Items).Add(Result);end;
procedure TMovementPresetResourceView.Clear;begin TMovementItemsView(Items).Clear;end;
function TMovementPresetResourceView.HasPoints:Boolean;begin Result:=TMovementItemsView(Items).Count>0;end;
function TMovementInfoResourceView.Next:TMovementInfoResourceView;
begin if(Owner<>nil)and(Owner.Count-1>Index)then Result:=Owner.Item(Index+1)else Result:=Self;end;
function TMovementInfoResourceView.Previous:TMovementInfoResourceView;
begin if(Owner<>nil)and(Index>0)then Result:=Owner.Item(Index-1)else Result:=Self;end;
procedure TMovementPresetResourceView.Sort;
var I,J:Integer;Current,Prior:TMovementInfoResourceView;
begin
 for I:=Count-1 downto 1 do begin
  Current:=TMovementItemsView(Items).Values^[I];
  for J:=I-1 downto 0 do begin Prior:=TMovementItemsView(Items).Values^[J];
   if Current.MoveStep<Prior.MoveStep then begin TMovementItemsView(Items).Exchange(I,J);Current:=Prior;end;
  end;
 end;
 for I:=0 to Count-2 do begin Current:=TMovementItemsView(Items).Values^[I];Prior:=TMovementItemsView(Items).Values^[I+1];Current.NextMoveStep.Value:=Prior.MoveStep;Current.Index:=I;end;
 if Count>0 then begin TMovementItemsView(Items).Last.NextMoveStep.Bits:=$7F800000;TMovementItemsView(Items).Last.Index:=Count-1;end;
end;
procedure TMovementPresetResourceView.ReadNode(Node:TDefinitionNode);
var I:Integer;
begin
 Clear;if Node<>nil then begin
  Name:=Node.ReadString('Name',Name);
  MaxTurnAngle:=Node.ReadFloat('MaxTurnAngle',MaxTurnAngle);
  MaxStrafeDist:=Node.ReadFloat('MaxStrafeDist',MaxStrafeDist);
  StrafeMoveStep:=Node.ReadFloat('StrafeMoveStep',StrafeMoveStep);
  MinMoveStep:=Node.ReadFloat('MinMoveStep',MinMoveStep);MaxMoveStep:=Node.ReadFloat('MaxMoveStep',MaxMoveStep);
  ZeroStart:=Node.ReadBoolean('ZeroStart',ZeroStart);SlowSpeedDist:=Node.ReadFloat('SlowSpeedDist',SlowSpeedDist);
  SetAnimIdleTurnLeft(Node.ReadString('AnimIdleTurnLeft',AnimIdleTurnLeft));
  SetAnimIdleTurnRight(Node.ReadString('AnimIdleTurnRight',AnimIdleTurnRight));
  SetAnimIdle(Node.ReadString('AnimIdle',AnimIdle));SetAnimIdleStop(Node.ReadString('AnimIdleStop',AnimIdleStop));
  SetAnimForward(Node.ReadString('AnimForward',AnimForward));SetAnimBackward(Node.ReadString('AnimBackward',AnimBackward));
  SetAnimLeft(Node.ReadString('AnimLeft',AnimLeft));SetAnimRight(Node.ReadString('AnimRight',AnimRight));
  Node:=Node.FindChild('Items');if Node<>nil then for I:=0 to Node.Count-1 do
   TMovementAnimationProfileView(AddNew).LoadFromValues(TOpaqueValueMap(Node.Item(I)));
 Sort;end;
end;
function TMovementInfoResourceView.ResolveCycle(Actor:TAnimationResolveOwnerView):Integer;
begin if(CycleIndex<0)and(AnimCycle<>'')then CycleIndex:=Actor.AnimationContext.Animations.FindIndex(AnimCycle);Result:=CycleIndex;end;
function TMovementInfoResourceView.ResolveDec(Actor:TAnimationResolveOwnerView):Integer;
begin if(DecIndex<0)and(AnimDec<>'')then DecIndex:=Actor.AnimationContext.Animations.FindIndex(AnimDec);Result:=DecIndex;end;
function TMovementInfoResourceView.ResolveInc(Actor:TAnimationResolveOwnerView):Integer;
begin if(IncIndex<0)and(AnimInc<>'')then IncIndex:=Actor.AnimationContext.Animations.FindIndex(AnimInc);Result:=IncIndex;end;
function TMovementInfoResourceView.ResolveStart(Actor:TAnimationResolveOwnerView):Integer;
begin if(StartIndex<0)and(AnimStart<>'')then StartIndex:=Actor.AnimationContext.Animations.FindIndex(AnimStart);Result:=StartIndex;end;
function TMovementInfoResourceView.ResolveStop(Actor:TAnimationResolveOwnerView):Integer;
begin if(StopIndex<0)and(AnimStop<>'')then StopIndex:=Actor.AnimationContext.Animations.FindIndex(AnimStop);Result:=StopIndex;end;
function TMovementInfoResourceView.ResolveTLeft(Actor:TAnimationResolveOwnerView):Integer;
begin if(TLeftIndex<0)and(AnimTLeft<>'')then TLeftIndex:=Actor.AnimationContext.Animations.FindIndex(AnimTLeft);Result:=TLeftIndex;end;
function TMovementInfoResourceView.ResolveTRight(Actor:TAnimationResolveOwnerView):Integer;
begin if(TRightIndex<0)and(AnimTRight<>'')then TRightIndex:=Actor.AnimationContext.Animations.FindIndex(AnimTRight);Result:=TRightIndex;end;
function TMovementPresetResourceView.ResolveIdle(Actor:TAnimationResolveOwnerView):Integer;
begin if(IdleIndex<0)and(AnimIdle<>'')then IdleIndex:=Actor.AnimationContext.Animations.FindIndex(AnimIdle);Result:=IdleIndex;end;
function TMovementPresetResourceView.ResolveIdleStop(Actor:TAnimationResolveOwnerView):Integer;
begin if(IdleStopIndex<0)and(AnimIdleStop<>'')then IdleStopIndex:=Actor.AnimationContext.Animations.FindIndex(AnimIdleStop);Result:=IdleStopIndex;end;
function TMovementPresetResourceView.ResolveIdleTurnLeft(Actor:TAnimationResolveOwnerView):Integer;
begin if(IdleTurnLeftIndex<0)and(AnimIdleTurnLeft<>'')then IdleTurnLeftIndex:=Actor.AnimationContext.Animations.FindIndex(AnimIdleTurnLeft);Result:=IdleTurnLeftIndex;end;
function TMovementPresetResourceView.ResolveIdleTurnRight(Actor:TAnimationResolveOwnerView):Integer;
begin if(IdleTurnRightIndex<0)and(AnimIdleTurnRight<>'')then IdleTurnRightIndex:=Actor.AnimationContext.Animations.FindIndex(AnimIdleTurnRight);Result:=IdleTurnRightIndex;end;
function TMovementPresetResourceView.ResolveForward(Actor:TAnimationResolveOwnerView):Integer;
begin if(ForwardIndex<0)and(AnimForward<>'')then ForwardIndex:=Actor.AnimationContext.Animations.FindIndex(AnimForward);Result:=ForwardIndex;end;
function TMovementPresetResourceView.ResolveBackward(Actor:TAnimationResolveOwnerView):Integer;
begin if(BackwardIndex<0)and(AnimBackward<>'')then BackwardIndex:=Actor.AnimationContext.Animations.FindIndex(AnimBackward);Result:=BackwardIndex;end;
function TMovementPresetResourceView.ResolveLeft(Actor:TAnimationResolveOwnerView):Integer;
begin if(LeftIndex<0)and(AnimLeft<>'')then LeftIndex:=Actor.AnimationContext.Animations.FindIndex(AnimLeft);Result:=LeftIndex;end;
function TMovementPresetResourceView.ResolveRight(Actor:TAnimationResolveOwnerView):Integer;
begin if(RightIndex<0)and(AnimRight<>'')then RightIndex:=Actor.AnimationContext.Animations.FindIndex(AnimRight);Result:=RightIndex;end;
procedure TMovementProfileLibraryView.Clear;begin Items.Clear;end;
function TMovementProfileLibraryView.Item(Index:Cardinal):TMovementPresetResourceView;
begin if Index<Items.Count then Result:=TMovementPresetResourceView(Items.Values^[Index])else Result:=nil;end;
function TMovementProfileLibraryView.Add:TMovementPresetResourceView;
begin Result:=TMovementPresetResourceView.Create;Items.Add(Result);end;
function TMovementProfileLibraryView.Find(const Name:AnsiString):TMovementPresetResourceView;
var I:Integer;
begin for I:=Count-1 downto 0 do begin Result:=Item(I);if SameText(Result.Name,Name)then Exit;end;Result:=nil;end;
procedure TMovementProfileLibraryView.ReadNode(Node:TDefinitionNode);
var I:Integer;
begin Clear;if Node<>nil then for I:=0 to Node.Count-1 do Add.ReadNode(Node.Item(I));end;
procedure TMovementProfileLibraryView.LoadFromFile(const Name:AnsiString);
var Doc:TDefinitionDocument;
begin FileName:=Name;Doc:=TDefinitionDocument.Create;Doc.LoadFromFile(Name);ReadNode(Doc.Item(0));Doc.Free;end;

end.
