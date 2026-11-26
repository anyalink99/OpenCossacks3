program SchemaWitness;
uses Classes, TypInfo;
type
  TParentWitness = class(TPersistent)
  private
    FValue: Integer;
    function GetIndexed(I: Integer): Integer;
    procedure SetIndexed(I, Value: Integer);
  published
    property Value: Integer read FValue write FValue stored False default 7;
    property Indexed: Integer index 3 read GetIndexed write SetIndexed;
  end;
  TChildWitness = class(TParentWitness)
  protected
    function GetVirtual: Integer; virtual;
    procedure SetVirtual(I: Integer); virtual;
    function StoredVirtual: Boolean; virtual;
  published
    property VirtualValue: Integer read GetVirtual write SetVirtual stored StoredVirtual;
    property ReadOnlyValue: Integer read GetVirtual;
  end;
function TParentWitness.GetIndexed(I: Integer): Integer;
begin Result := FValue+I end;
procedure TParentWitness.SetIndexed(I, Value: Integer);
begin FValue := Value-I end;
function TChildWitness.GetVirtual: Integer;
begin Result := Value end;
procedure TChildWitness.SetVirtual(I: Integer);
begin Value := I end;
function TChildWitness.StoredVirtual: Boolean;
begin Result := Value<>0 end;
begin
  if TChildWitness.ClassInfo=nil then Halt(1);
end.
