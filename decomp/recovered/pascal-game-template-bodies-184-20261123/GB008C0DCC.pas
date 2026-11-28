unit GB008C0DCC;
interface
type
TArg = class(TObject)
  F4: string;
  F8: Integer;
end;
TItem = class(TObject)
  F4: string;
  Pad8: array[0..8] of Integer;
  F2C: Byte;
  procedure V0; virtual;
  procedure V4; virtual;
  function V8: Integer; virtual;
  procedure VC; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  function V1C: string; virtual;
end;
TArgs = class(TObject)
  function dep_00866CF0: Integer;
  function dep_00866D3C(I: Integer): TArg;
  function dep_00866E6C(I: Integer): TItem;
  function dep_00866B98(I: Integer): Pointer;
end;
TGrid = class(TObject)
  procedure dep_005EE750(Value: Integer);
  procedure dep_005F08D4(ACol, ARow: Integer; const Value: string);
end;
TF = class(TObject)
  Pad0: array[0..$2F8-5] of Byte;
  F2F8: TGrid;
  Pad2FC: array[0..$308-$2FC-1] of Byte;
  F308: TArgs;
  procedure M;
end;
function dep_0040C758(Value: Integer): string;
function dep_0040EA70(Value: Extended): string;
function dep_0040CBFC(B: Boolean; UseBoolStrs: Boolean = False): string;
implementation
procedure TItem.V0; begin end;
procedure TItem.V4; begin end;
function TItem.V8: Integer; begin Result := 0; end;
procedure TItem.VC; begin end;
procedure TItem.V10; begin end;
procedure TItem.V14; begin end;
procedure TItem.V18; begin end;
function TItem.V1C: string; begin end;
function TArgs.dep_00866CF0: Integer; begin Result := 0; end;
function TArgs.dep_00866D3C(I: Integer): TArg; begin Result := nil; end;
function TArgs.dep_00866E6C(I: Integer): TItem; begin Result := nil; end;
function TArgs.dep_00866B98(I: Integer): Pointer; begin Result := nil; end;
procedure TGrid.dep_005EE750(Value: Integer); begin end;
procedure TGrid.dep_005F08D4(ACol, ARow: Integer; const Value: string); begin end;
function dep_0040C758(Value: Integer): string; begin end;
function dep_0040EA70(Value: Extended): string; begin end;
function dep_0040CBFC(B: Boolean; UseBoolStrs: Boolean = False): string; begin end;
procedure TF.M;
var
  Data: Pointer;
  Arg: TArg;
  SName, SType, SSize, SValue: string;
  L: TArgs;
  I: Integer;
  Item: TItem;
begin
  L := F308;
  if L <> nil then
    F2F8.dep_005EE750(L.dep_00866CF0 + 1)
  else
    F2F8.dep_005EE750(1);
  F2F8.dep_005F08D4(0, 0, '');
  F2F8.dep_005F08D4(1, 0, 'key');
  F2F8.dep_005F08D4(2, 0, 'type (size)');
  F2F8.dep_005F08D4(3, 0, 'value (address)');
  L := F308;
  if L <> nil then
    for I := 0 to L.dep_00866CF0 - 1 do
    begin
      Arg := F308.dep_00866D3C(I);
      Item := F308.dep_00866E6C(I);
      if Item <> nil then
      begin
        SName := Arg.F4;
        SType := Item.F4;
        SSize := dep_0040C758(Item.V8);
        Data := F308.dep_00866B98(I);
        if Data <> nil then
          case Item.F2C of
            1: SValue := dep_0040C758(Integer(Data));
            2: if Item.V8 = 1 then
                 SValue := dep_0040C758(PByte(Data)^)
               else if Item.V8 = 2 then
                 SValue := dep_0040C758(PSmallInt(Data)^)
               else
                 SValue := dep_0040C758(PInteger(Data)^);
            3: SValue := dep_0040EA70(PSingle(Data)^);
            4: SValue := PString(Data)^;
            5: SValue := dep_0040CBFC(PBoolean(Data)^);
            6: SValue := Item.V1C + ' (' + dep_0040C758(Integer(Data)) + ')';
            7: SValue := Item.V1C + ' (' + dep_0040C758(Integer(Data)) + ')';
          end
        else
          SValue := '<null>';
      end
      else
      begin
        SName := Arg.F4;
        SType := '<undeclared>';
        SSize := dep_0040C758(Arg.F8);
        Data := F308.dep_00866B98(I);
        if Data <> nil then
          SValue := dep_0040C758(PInteger(Data)^)
        else
          SValue := '<null>';
      end;
      F2F8.dep_005F08D4(0, I + 1, dep_0040C758(I));
      F2F8.dep_005F08D4(1, I + 1, SName);
      F2F8.dep_005F08D4(2, I + 1, SType + ' (' + SSize + ')');
      F2F8.dep_005F08D4(3, I + 1, SValue);
    end;
end;
end.
