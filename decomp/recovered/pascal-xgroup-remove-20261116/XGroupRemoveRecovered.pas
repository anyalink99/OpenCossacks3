unit XGroupRemoveRecovered;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
  TGroup = class;
  TVisual = class
    Gap004: array[0..67] of Byte;
    Flag: Byte;
  end;
  TMember = class
    Gap004: array[0..167] of Byte;
    Owner: TGroup;
    Gap0B0: array[0..27] of Byte;
    Visual: TVisual;
    Gap0D0: array[0..135] of Byte;
    Weight: Integer;
  end;
  TMemberArray = array[0..0] of TMember;
  PMemberArray = ^TMemberArray;
  TMemberList = class
    Gap004: Integer;
    Items: PMemberArray;
    Count: Integer;
    procedure DeleteNative(Index: Integer);
  end;
  TFormation = class
    procedure RemoveNative(Member: TMember);
  end;
  TWorldContext = class
    procedure UnregisterNative(Member: TMember);
  end;
  TGameRoot = class
    Gap004: array[0..219] of Byte;
    CurrentTime: Double;
    function ContextNative: TWorldContext;
  end;
  TGroup = class
    Gap004: array[0..11] of Byte;
    Members: TMemberList;
    Formation: TFormation;
    Gap018: array[0..303] of Byte;
    ActiveCount: Integer;
    LastTime: Single;
    Gap150: array[0..19] of Byte;
    Flagman: TMember;
    Gap168: array[0..31] of Byte;
    SelectedA, SelectedB: TMember;
    Gap190: array[0..11] of Byte;
    TotalWeight: Integer;
    Gap1A0: array[0..15] of Byte;
    procedure ResetMemberNative(Member: TMember);
    procedure RemoveMember(Index: Integer);
  end;
var GameRootRef: ^TGameRoot;
implementation
procedure TMemberList.DeleteNative(Index: Integer);
begin end;
procedure TFormation.RemoveNative(Member: TMember);
begin end;
procedure TWorldContext.UnregisterNative(Member: TMember);
begin end;
function TGameRoot.ContextNative: TWorldContext;
begin Result := nil; end;
procedure TGroup.ResetMemberNative(Member: TMember);
begin end;
procedure TGroup.RemoveMember(Index: Integer);
var Member: TMember;
begin
  if (Index >= 0) and (Index < Members.Count) then begin
    Member := Members.Items^[Index];
    if Member = Flagman then Flagman := nil;
    if Member = SelectedA then SelectedA := nil;
    if Member = SelectedB then SelectedB := nil;
    GameRootRef^.ContextNative.UnregisterNative(Member);
    Formation.RemoveNative(Member);
    Members.DeleteNative(Index);
    Member.Owner := nil;
    Dec(TotalWeight, Member.Weight);
    if (ActiveCount > 0) and (Member.Visual <> nil) and
       (Member.Visual.Flag <> 0) then begin
      Dec(ActiveCount);
      if ActiveCount = 0 then LastTime := GameRootRef^.CurrentTime;
    end;
    ResetMemberNative(Member);
  end;
end;
end.
