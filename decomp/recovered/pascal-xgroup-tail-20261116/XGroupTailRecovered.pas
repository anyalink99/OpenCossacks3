unit XGroupTailRecovered;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
  TMemberList = class
    function CountNative: Integer;
  end;
  TGroup = class
    Gap004: array[0..11] of Byte;
    Members: TMemberList;
    function MemberCount: Integer;
  end;
function SignedUnit(Value: Single): Single;
implementation
function TMemberList.CountNative: Integer;
begin Result := 0; end;
function TGroup.MemberCount: Integer;
begin Result := Members.CountNative; end;
function SignedUnit(Value: Single): Single;
begin
  if Value < 0.0 then Result := -1.0 else Result := 1.0;
end;
end.
