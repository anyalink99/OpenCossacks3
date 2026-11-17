unit XGroupOpsRecovered;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
  TVector3 = array[0..2] of Single;
  TGroup = class;
  TMember = class
    Gap004: array[0..167] of Byte;
    Owner: TGroup;
    Gap0B0: array[0..27] of Byte;
    Visual: Pointer;
    Gap0D0: array[0..135] of Byte;
    Weight: Integer;
    function ObjectNative: Pointer;
  end;
  TMemberArray = array[0..0] of TMember;
  PMemberArray = ^TMemberArray;
  TMemberList = class
    Gap004: array[0..3] of Byte;
    Items: PMemberArray;
    Count: Integer;
    function IndexOfNative(Item: TMember): Integer;
    procedure AddNative(Item: TMember);
  end;
  TFormation = class
    procedure ClearNative;
  end;
  TVectorHolder = class
    procedure SetValue(const Value: TVector3);
  end;
  TStateMachine = class
    procedure SetValue(Value: Pointer);
    procedure ResetNative;
    procedure ActivateNative;
  end;
  TArmy = class
    procedure BindGroup(Group: Pointer);
    procedure FinalizeNative;
  end;
  TPlayer = class
    function CheckNative: Byte;
    function ArmyNative: TArmy;
  end;
  TCommandList = class
    procedure ClearNative;
    procedure AddNative(Value: Pointer);
  end;
  TVisual = class
    Gap004: array[0..67] of Byte;
    Flag: Byte;
  end;
  TGroup = class
    Gap004: array[0..11] of Byte;
    Members: TMemberList;
    Formation: TFormation;
    StateMachine: TStateMachine;
    Gap01C: array[0..23] of Byte;
    STO: Pointer;
    PositionRef: TVectorHolder;
    Gap03C: array[0..107] of Byte;
    AddedCount: Integer;
    Gap0AC: array[0..31] of Byte;
    Commands: TCommandList;
    Gap0D0: array[0..119] of Byte;
    ActiveCount: Integer;
    LastTime: Single;
    Gap150: array[0..75] of Byte;
    TotalWeight: Integer;
    Gap1A0: array[0..11] of Byte;
    NoRebuild: Byte;
    Gap1AD: array[0..2] of Byte;
    function MemberCount: Integer;
    function MemberIndex(Member: TMember): Integer;
    procedure RemoveMember(Index: Integer);
    procedure RebuildCommands;
    procedure ClearMembers;
    procedure SetSTO(Value: Pointer);
    procedure SetGroupState(State, Owner: Pointer; Location: TVector3);
    function PlayerNative: TPlayer;
    procedure UpdateStateMachine;
    procedure ResetState;
    procedure ExecuteState;
    procedure ExecuteAlternateState;
    procedure RemoveMemberWithRebuild(Member: TMember);
    procedure AddMember(Member: TMember);
  end;
implementation
function TMember.ObjectNative: Pointer;
begin Result := nil; end;
function TMemberList.IndexOfNative(Item: TMember): Integer;
begin Result := -1; end;
procedure TMemberList.AddNative(Item: TMember);
begin end;
procedure TFormation.ClearNative;
begin end;
procedure TVectorHolder.SetValue(const Value: TVector3);
begin end;
procedure TStateMachine.SetValue(Value: Pointer);
begin end;
procedure TStateMachine.ResetNative;
begin end;
procedure TStateMachine.ActivateNative;
begin end;
procedure TArmy.BindGroup(Group: Pointer);
begin end;
procedure TArmy.FinalizeNative;
begin end;
function TPlayer.CheckNative: Byte;
begin Result := 0; end;
function TPlayer.ArmyNative: TArmy;
begin Result := nil; end;
procedure TCommandList.ClearNative;
begin end;
procedure TCommandList.AddNative(Value: Pointer);
begin end;
function TGroup.MemberCount: Integer;
begin Result := 0; end;
function TGroup.MemberIndex(Member: TMember): Integer;
begin Result := Members.IndexOfNative(Member); end;
procedure TGroup.RemoveMember(Index: Integer);
begin end;
procedure TGroup.SetSTO(Value: Pointer);
begin STO := Value; end;
procedure TGroup.ClearMembers;
begin
  while MemberCount > 0 do RemoveMember(0);
  Formation.ClearNative;
  RebuildCommands;
end;
procedure TGroup.SetGroupState(State, Owner: Pointer; Location: TVector3);
begin
  SetSTO(Owner);
  PositionRef.SetValue(Location);
  StateMachine.SetValue(State);
end;
procedure TGroup.RebuildCommands;
var I, Count: Integer; Value: Pointer;
begin
  if NoRebuild = 0 then begin
    Commands.ClearNative;
    Count := MemberCount;
    for I := 0 to Count - 1 do begin
      Value := Members.Items^[I].ObjectNative;
      if Value <> nil then Commands.AddNative(Members.Items^[I].ObjectNative);
    end;
  end;
end;
function TGroup.PlayerNative: TPlayer;
begin Result := nil; end;
procedure TGroup.UpdateStateMachine;
begin end;
procedure TGroup.ResetState;
begin StateMachine.ResetNative; end;
procedure TGroup.ExecuteState;
var WasCurrent: Boolean;
begin
  StateMachine.ResetNative;
  WasCurrent := PlayerNative.CheckNative = 1;
  if WasCurrent then PlayerNative.ArmyNative.BindGroup(Self);
  UpdateStateMachine;
  if WasCurrent then PlayerNative.ArmyNative.FinalizeNative;
end;
procedure TGroup.ExecuteAlternateState;
var WasCurrent: Boolean;
begin
  StateMachine.ActivateNative;
  WasCurrent := PlayerNative.CheckNative = 1;
  if WasCurrent then PlayerNative.ArmyNative.BindGroup(Self);
  UpdateStateMachine;
  if WasCurrent then PlayerNative.ArmyNative.FinalizeNative;
end;
procedure TGroup.RemoveMemberWithRebuild(Member: TMember);
begin end;
procedure TGroup.AddMember(Member: TMember);
begin
  if Member <> nil then begin
    if Member.Owner <> nil then Member.Owner.RemoveMemberWithRebuild(Member);
    Members.AddNative(Member);
    Member.Owner := Self;
    if TVisual(Member.Visual).Flag <> 0 then Inc(ActiveCount);
    Inc(AddedCount);
    Inc(TotalWeight, Member.Weight);
    RebuildCommands;
  end;
end;
end.
