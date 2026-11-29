unit GB00616DD8_P9;

{ XBehaviours: evaluates one condition of a condition machine: a variable of the
  target object (integer, float, byte or string) or an integer of the owner object
  is compared with the condition's value, then combined with the child conditions
  (and/or) and optionally negated. }
// {TAIL 16} the index entry ends at the finally block's ret; the handler tail follows

interface

type
  TXConditionKind = (ckAlways, ckVariable, ckOwnerValue);
  TXValueType = (vtInteger, vtFloat, vtByte, vtString);
  TXCompareOp = (coEqual, coGreaterEqual, coLessEqual, coGreater, coLess, coNotEqual);
  TXCombine = (cbAnd, cbOr);

  { _Unit323 variable container (only the members used here) }
  TXVariables = class(TObject)
  public
    function dep_00864210(const Name: AnsiString): AnsiString;
    function dep_00864238(const Name: AnsiString): Single;
    function dep_008642F8(const Name: AnsiString): Integer;
    function dep_008643A8(const Name: AnsiString): Byte;
  end;

  { owner object read by ckOwnerValue (only the members used here) }
  TXConditionOwner = class(TObject)
  private
    FUnknown04: array[$04..$AF] of Byte;
    FValue: Integer;
  public
    property Value: Integer read FValue;
  end;

  { XBehaviours child condition list (only the members used here) }
  TXConditionList = class(TObject)
  public
    function dep_00617D90: Boolean;  { all/any child condition holds }
    function dep_00617E80: Integer;  { Count }
  end;

  TXCondition = class(TObject)
  private
    FKind: TXConditionKind;
    FValueType: TXValueType;
    FOp: TXCompareOp;
    FNegate: Byte;
    F8: Byte;
    FCombine: TXCombine;
    FUnknown0A: array[$0A..$0F] of Byte;
    FName: AnsiString;
    FIntValue: Integer;
    FFloatValue: Single;
    FByteValue: Byte;
    FStrValue: AnsiString;
    FOwner: TObject;
    FChildren: TXConditionList;
  public
    function dep_006160B0: TXConditionOwner;
    function dep_006160C4: TXVariables;
    function sub_00616DD8: Boolean;
  end;

implementation

function TXVariables.dep_00864210(const Name: AnsiString): AnsiString;
begin
  Result := '';
end;

function TXVariables.dep_00864238(const Name: AnsiString): Single;
begin
  Result := 0;
end;

function TXVariables.dep_008642F8(const Name: AnsiString): Integer;
begin
  Result := 0;
end;

function TXVariables.dep_008643A8(const Name: AnsiString): Byte;
begin
  Result := 0;
end;

function TXConditionList.dep_00617D90: Boolean;
begin
  Result := False;
end;

function TXConditionList.dep_00617E80: Integer;
begin
  Result := 0;
end;

function TXCondition.dep_006160B0: TXConditionOwner;
begin
  Result := nil;
end;

function TXCondition.dep_006160C4: TXVariables;
begin
  Result := nil;
end;

function TXCondition.sub_00616DD8: Boolean;
var
  Variables: TXVariables;
  Owner: TXConditionOwner;
begin
  if FKind = ckAlways then
    Result := True
  else if FKind = ckVariable then
  begin
    Variables := dep_006160C4;
    if Variables <> nil then
    begin
      case FValueType of
        vtInteger:
          case FOp of
            coEqual: Result := Variables.dep_008642F8(FName) = FIntValue;
            coGreaterEqual: Result := Variables.dep_008642F8(FName) >= FIntValue;
            coLessEqual: Result := Variables.dep_008642F8(FName) <= FIntValue;
            coGreater: Result := Variables.dep_008642F8(FName) > FIntValue;
            coLess: Result := Variables.dep_008642F8(FName) < FIntValue;
            coNotEqual: Result := Variables.dep_008642F8(FName) <> FIntValue;
          end;
        vtFloat:
          case FOp of
            coEqual: Result := Variables.dep_00864238(FName) = FFloatValue;
            coGreaterEqual: Result := Variables.dep_00864238(FName) >= FFloatValue;
            coLessEqual: Result := Variables.dep_00864238(FName) <= FFloatValue;
            coGreater: Result := Variables.dep_00864238(FName) > FFloatValue;
            coLess: Result := Variables.dep_00864238(FName) < FFloatValue;
            coNotEqual: Result := Variables.dep_00864238(FName) <> FFloatValue;
          end;
        vtByte:
          case FOp of
            coEqual: Result := Variables.dep_008643A8(FName) = FByteValue;
            coGreaterEqual: Result := Variables.dep_008643A8(FName) >= FByteValue;
            coLessEqual: Result := Variables.dep_008643A8(FName) <= FByteValue;
            coGreater: Result := Variables.dep_008643A8(FName) > FByteValue;
            coLess: Result := Variables.dep_008643A8(FName) < FByteValue;
            coNotEqual: Result := Variables.dep_008643A8(FName) <> FByteValue;
          end;
        vtString:
          case FOp of
            coEqual: Result := FStrValue = Variables.dep_00864210(FName);
            coGreaterEqual: Result := FStrValue <= Variables.dep_00864210(FName);
            coLessEqual: Result := FStrValue >= Variables.dep_00864210(FName);
            coGreater: Result := FStrValue < Variables.dep_00864210(FName);
            coLess: Result := FStrValue > Variables.dep_00864210(FName);
            coNotEqual: Result := FStrValue <> Variables.dep_00864210(FName);
          end;
      end;
      if FChildren.dep_00617E80 > 0 then
        case FCombine of
          cbAnd: Result := Result and FChildren.dep_00617D90;
          cbOr: Result := Result or FChildren.dep_00617D90;
        end;
      if FNegate = 1 then
        Result := not Result;
    end
    else
      Result := False;
  end
  else if FKind = ckOwnerValue then
  begin
    Owner := dep_006160B0;
    if Owner <> nil then
    begin
      case FOp of
        coEqual: Result := Owner.Value = FIntValue;
        coGreaterEqual: Result := Owner.Value >= FIntValue;
        coLessEqual: Result := Owner.Value <= FIntValue;
        coGreater: Result := Owner.Value > FIntValue;
        coLess: Result := Owner.Value < FIntValue;
        coNotEqual: Result := Owner.Value <> FIntValue;
      end;
      if FChildren.dep_00617E80 > 0 then
        case FCombine of
          cbAnd: Result := Result and FChildren.dep_00617D90;
          cbOr: Result := Result or FChildren.dep_00617D90;
        end;
      if FNegate = 1 then
        Result := not Result;
    end
    else
      Result := False;
  end;
end;

end.
