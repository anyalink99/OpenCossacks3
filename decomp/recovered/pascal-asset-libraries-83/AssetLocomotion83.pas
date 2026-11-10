unit AssetLocomotion83;
{$C-}{$R-}{$Q-}{$B-}
interface
uses AssetRead83;
type
 TLocomotionItemView=class(TObject)procedure Load(Node:TAssetNodeView);end;
 TLocomotionProfileView=class(TObject)
  Items:Pointer;Name:AnsiString;
  MaxTurnAngle,MaxStrafeDist,StrafeMoveStep,MinMoveStep,MaxMoveStep:Single;
  ZeroStart:Boolean;Reserved021:array[0..2]of Byte;SlowSpeedDist:Single;
  AnimIdleTurnLeft:AnsiString;IdleTurnLeftIndex:Integer;
  AnimIdleTurnRight:AnsiString;IdleTurnRightIndex:Integer;
  AnimIdle:AnsiString;IdleIndex:Integer;
  AnimIdleStop:AnsiString;IdleStopIndex:Integer;
  AnimForward:AnsiString;ForwardIndex:Integer;
  AnimBackward:AnsiString;BackwardIndex:Integer;
  AnimLeft:AnsiString;LeftIndex:Integer;
  AnimRight:AnsiString;RightIndex:Integer;
  procedure Clear;
  procedure Sort;
  function AddNew:TLocomotionItemView;
  procedure SetAnimIdleTurnLeft(const Value:AnsiString);
  procedure SetAnimIdleTurnRight(const Value:AnsiString);
  procedure SetAnimIdle(const Value:AnsiString);
  procedure SetAnimIdleStop(const Value:AnsiString);
  procedure SetAnimForward(const Value:AnsiString);
  procedure SetAnimBackward(const Value:AnsiString);
  procedure SetAnimLeft(const Value:AnsiString);
  procedure SetAnimRight(const Value:AnsiString);
 end;
procedure KeepLocomotion83;
implementation
uses SysUtils;
procedure TLocomotionItemView.Load(Node:TAssetNodeView);begin raise Exception.Create('Retained native boundary');end;
procedure TLocomotionProfileView.Clear;begin raise Exception.Create('Retained native boundary');end;
procedure TLocomotionProfileView.Sort;begin raise Exception.Create('Retained native boundary');end;
function TLocomotionProfileView.AddNew:TLocomotionItemView;begin raise Exception.Create('Retained native boundary');end;
procedure TLocomotionProfileView.SetAnimIdleTurnLeft(const Value:AnsiString);
begin AnimIdleTurnLeft:=Value;IdleTurnLeftIndex:=-1;end;
procedure TLocomotionProfileView.SetAnimIdleTurnRight(const Value:AnsiString);
begin AnimIdleTurnRight:=Value;IdleTurnRightIndex:=-1;end;
procedure TLocomotionProfileView.SetAnimIdle(const Value:AnsiString);
begin AnimIdle:=Value;IdleIndex:=-1;end;
procedure TLocomotionProfileView.SetAnimIdleStop(const Value:AnsiString);
begin AnimIdleStop:=Value;IdleStopIndex:=-1;end;
procedure TLocomotionProfileView.SetAnimForward(const Value:AnsiString);
begin AnimForward:=Value;ForwardIndex:=-1;end;
procedure TLocomotionProfileView.SetAnimBackward(const Value:AnsiString);
begin AnimBackward:=Value;BackwardIndex:=-1;end;
procedure TLocomotionProfileView.SetAnimLeft(const Value:AnsiString);
begin AnimLeft:=Value;LeftIndex:=-1;end;
procedure TLocomotionProfileView.SetAnimRight(const Value:AnsiString);
begin AnimRight:=Value;RightIndex:=-1;end;var Profile:TLocomotionProfileView;Node:TAssetNodeView;
procedure KeepLocomotion83;begin Profile.SetAnimIdleTurnLeft('');Profile.SetAnimIdleTurnRight('');Profile.SetAnimIdle('');Profile.SetAnimIdleStop('');Profile.SetAnimForward('');Profile.SetAnimBackward('');Profile.SetAnimLeft('');Profile.SetAnimRight('');end;end.
