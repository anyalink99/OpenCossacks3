unit BehaviourFilers76;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes,Effects76;
type TMovementPathView=class
 procedure WriteState(Writer:TWriter);
 procedure ReadState(Reader:TReader);
 end;
 TMovementPathsView=class
 function GetCount:Integer;
 function GetPath(Index:Integer):TMovementPathView;
 property Count:Integer read GetCount;
 end;
 TMovementView=class(TStateView)
 public Paths:TMovementPathsView;AutoStartNextPath:Boolean;R011:array[17..19]of Byte;ActivePathIndex:Integer;R018:array[24..47]of Byte;
 procedure ClearPaths;
 function AddPath:TMovementPathView;
 procedure WriteState(Writer:TWriter);
 procedure ReadState(Reader:TReader);
 end;
 TConditionStateView=class procedure WriteState(Writer:TWriter);end;
 TConditionBehaviourView=class(TStateView)
 public Unknown0C,I010,I014:Integer;Value018:Single;Flag01C:Boolean;R01D:array[29..31]of Byte;State:TConditionStateView;Unknown024:Integer;Time028:Double;
 function GetName:AnsiString;
 procedure WriteState(Writer:TWriter);
 end;
 TNameRegistryView=class function Find(const Name:AnsiString):Pointer;end;
 TBehaviourOwnerView=class function GetRegistry:TNameRegistryView;end;
 TProgressBehaviourView=class(TStateView)
 public R00C:array[12..19]of Byte;Index014:Integer;R018:array[24..27]of Byte;Primary,Flag01D:Boolean;R01E:array[30..39]of Byte;
 function GetOwner:TBehaviourOwnerView;
 procedure SetPrimary(Value:Pointer);
 procedure SetSecondary(Value:Pointer);
 procedure SetStateName(const Value:AnsiString);
 procedure ReadState(Reader:TReader);
 end;
implementation
uses SysUtils;
procedure Boundary;begin raise Exception.Create('Uninstalled native behaviour boundary');end;
procedure TMovementPathView.WriteState(Writer:TWriter);begin Boundary;end;
procedure TMovementPathView.ReadState(Reader:TReader);begin Boundary;end;
function TMovementPathsView.GetCount:Integer;begin Boundary;Result:=0;end;
function TMovementPathsView.GetPath(Index:Integer):TMovementPathView;begin Boundary;Result:=nil;end;
procedure TMovementView.ClearPaths;begin Boundary;end;
function TMovementView.AddPath:TMovementPathView;begin Boundary;Result:=nil;end;
procedure TConditionStateView.WriteState(Writer:TWriter);begin Boundary;end;
function TConditionBehaviourView.GetName:AnsiString;begin Boundary;Result:='';end;
function TProgressBehaviourView.GetOwner:TBehaviourOwnerView;begin Boundary;Result:=nil;end;
function TBehaviourOwnerView.GetRegistry:TNameRegistryView;begin Boundary;Result:=nil;end;
function TNameRegistryView.Find(const Name:AnsiString):Pointer;begin Boundary;Result:=nil;end;
procedure TProgressBehaviourView.SetPrimary(Value:Pointer);begin Boundary;end;
procedure TProgressBehaviourView.SetSecondary(Value:Pointer);begin Boundary;end;
procedure TProgressBehaviourView.SetStateName(const Value:AnsiString);begin Boundary;end;
procedure TMovementView.WriteState(Writer:TWriter);
var I:Integer;HasData:Boolean;
begin inherited;Writer.WriteInteger(0);HasData:=(Paths.Count>0)or not AutoStartNextPath or(ActivePathIndex<>-1);
Writer.WriteBoolean(HasData);if HasData then begin Writer.WriteBoolean(AutoStartNextPath);Writer.WriteInteger(ActivePathIndex);Writer.WriteInteger(Paths.Count);
for I:=0 to Paths.Count-1 do Paths.GetPath(I).WriteState(Writer);end;end;
procedure TMovementView.ReadState(Reader:TReader);
var I:Integer;
begin inherited;ClearPaths;Reader.ReadInteger;
if Reader.ReadBoolean then begin AutoStartNextPath:=Reader.ReadBoolean;ActivePathIndex:=Reader.ReadInteger;
for I:=0 to Reader.ReadInteger-1 do AddPath.ReadState(Reader);
end else begin AutoStartNextPath:=True;ActivePathIndex:=-1;end;end;
procedure TConditionBehaviourView.WriteState(Writer:TWriter);
begin inherited;Writer.WriteInteger(0);Writer.WriteInteger(I010);Writer.WriteString(GetName);Writer.WriteInteger(I014);Writer.WriteSingle(Value018);Writer.WriteBoolean(Flag01C);Writer.WriteSingle(Time028);State.WriteState(Writer);end;
procedure TProgressBehaviourView.ReadState(Reader:TReader);
var Name,StateName:AnsiString;
begin inherited;Reader.ReadInteger;Primary:=Reader.ReadBoolean;Name:=Reader.ReadString;
if GetOwner<>nil then begin if Primary then SetPrimary(GetOwner.GetRegistry.Find(Name))else SetSecondary(GetOwner.GetRegistry.Find(Name));end;
StateName:=Reader.ReadString;SetStateName(StateName);Index014:=Reader.ReadInteger;Flag01D:=Reader.ReadBoolean;end;
end.
