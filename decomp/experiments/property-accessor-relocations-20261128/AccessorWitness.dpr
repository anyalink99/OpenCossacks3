program AccessorWitness;
{$M+}
type
  TAccessorWitness = class
  private
    FValue: Integer;
    function ReadValue: Integer;
    procedure WriteValue(AValue: Integer);
    function IsStored: Boolean;
  published
    property Value: Integer read ReadValue write WriteValue stored IsStored;
  end;
function TAccessorWitness.ReadValue: Integer;
begin Result := FValue end;
procedure TAccessorWitness.WriteValue(AValue: Integer);
begin FValue := AValue end;
function TAccessorWitness.IsStored: Boolean;
begin Result := FValue <> 0 end;
begin
  if TAccessorWitness.ClassInfo = nil then Halt(1);
end.
