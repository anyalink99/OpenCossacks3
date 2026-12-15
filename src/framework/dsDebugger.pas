unit dsDebugger;

interface

uses dsBase, dsProgram;

type
  TDSWatcher = class(TObject) // @size $14
  public
    StackDepth: TDSAddress; // @offset $04
    CurrentBlock: TDSProgramBlock; // @offset $08
    Line: Integer; // @offset $0C
    Column: Integer; // @offset $10
    constructor Create(Block: TDSProgramBlock; Frame: TDSAddress; ALine, AColumn: Integer); virtual; // @addr $51B6FC @slot $00
    destructor Destroy; override; // @addr $51B738
    function GetCurrentProgram: TDSProgram; // @addr $51B760
    function GetVariableByName(const Name: AnsiString): TDSBaseDataObject; // @unbound
    function WatchValue(const Name: AnsiString; var Symbol: TDSBaseObject;
      var Value: Variant): Boolean; // @addr $51B770
    function SetWatchValue(const Name: AnsiString; const Value: Variant): Boolean; // @addr $51B920
    function GetObjectAddress(Symbol: TDSBaseObject): Pointer; // @addr $51BC1C
    procedure ArrayToData(var Address: Pointer; var ValueType: TDSTypeBase;
      var Indices: AnsiString); // @addr $51BD90
    procedure DelimByArray(const Text: AnsiString; var Name, Indices: AnsiString); // @addr $51BF44
    procedure DelimByPoint(const Text: AnsiString; var Name, Member: AnsiString); // @addr $51BFD4
    function GetValueByType(Address: Pointer; var ValueType: TDSTypeBase;
      var Value: Variant): Boolean; // @addr $51C060
    function GetValueByObject(Address: Pointer; var Symbol: TDSBaseObject;
      var Value: Variant): Boolean; // @addr $51C44C
    function GetFieldByName(const Name: AnsiString; var ValueType: TDSTypeBase;
      var Value: Variant; var Address: TDSAddress): Boolean; // @addr $51C844
  end;

  IDSDebugger = interface
    procedure OnStart(Watcher: TDSWatcher);
    procedure OnEvalLine(Watcher: TDSWatcher);
    procedure OnEnd(Watcher: TDSWatcher);
  end;

procedure SetDScriptDebuger(Value: IDSDebugger); // @addr $51B69C
function DScriptDebuger: IDSDebugger; // @addr $51B6E8

implementation

uses dsCommon, x64_Types, dsTypeArray, SysUtils, Variants;

var
  DebuggerInstance: IDSDebugger; // @addr $902F64

{ @routine $51B69C SetDScriptDebuger }
procedure SetDScriptDebuger(Value: IDSDebugger);
begin
  DebuggerInstance := Value;
end;
{ @end $51B69C }

{ @routine $51B6E8 DScriptDebuger }
function DScriptDebuger: IDSDebugger;
begin
  Result := DebuggerInstance;
end;
{ @end $51B6E8 }

{ @routine $51B6FC TDSWatcher_Create }
constructor TDSWatcher.Create(Block: TDSProgramBlock; Frame: TDSAddress; ALine, AColumn: Integer);
begin
  CurrentBlock := Block;
  StackDepth := Frame;
  Line := ALine;
  Column := AColumn;
end;
{ @end $51B6FC }

{ @routine $51B738 TDSWatcher_Destroy }
destructor TDSWatcher.Destroy;
begin
  inherited Destroy;
end;
{ @end $51B738 }

{ @routine $51B760 TDSWatcher_GetCurrentProgram }
function TDSWatcher.GetCurrentProgram: TDSProgram;
begin
  if CurrentBlock = nil then
    Result := nil
  else
    Result := CurrentBlock.OwningProgram;
end;
{ @end $51B760 }

function TDSWatcher.GetVariableByName(const Name: AnsiString): TDSBaseDataObject;
begin
  Result := nil;
end;

{ @routine $51B770 TDSWatcher_WatchValue }
function TDSWatcher.WatchValue(const Name: AnsiString; var Symbol: TDSBaseObject;
  var Value: Variant): Boolean;
var
  Address: Pointer;
  FieldAddr: TDSAddress;
  BaseName, Member, Indices: AnsiString;
begin
  Result := False;
  Value := '';
  Symbol := nil;
  if Name <> '' then
    try
      DelimByPoint(Name, BaseName, Member);
      DelimByArray(BaseName, BaseName, Indices);
      Symbol := CurrentBlock.GetObjectByName(BaseName);
      if Symbol = nil then
        Exit;
      if IsConst(Symbol) then
        Value := TDSConstant(Symbol).SavedValue
      else if IsVariable(Symbol) then
      begin
        Address := GetObjectAddress(Symbol);
        if Address = nil then
          Exit;
        if IsArrayData(Symbol) then
        begin
          Symbol := TDSBaseDataObject(Symbol).ValueType;
          ArrayToData(Address, TDSTypeBase(Symbol), Indices);
          if not GetValueByType(Address, TDSTypeBase(Symbol), Value) then
            Exit;
        end
        else if IsClassData(Symbol) then
        begin
          Symbol := TDSBaseDataObject(Symbol).ValueType;
          FieldAddr := TDSAddress(Address);
          if not GetFieldByName(Member, TDSTypeBase(Symbol), Value, FieldAddr) then
            Exit;
          Address := Pointer(FieldAddr);
        end
        else if not GetValueByObject(Address, Symbol, Value) then
          Exit;
      end;
      Result := True;
    except
      Result := False;
    end;
end;
{ @end $51B770 }

{ @routine $51B920 TDSWatcher_SetWatchValue }
function TDSWatcher.SetWatchValue(const Name: AnsiString; const Value: Variant): Boolean;
type
  PShortInt = ^ShortInt;
  PSmallInt = ^SmallInt;
  PLongWord = ^LongWord;
  PInt64 = ^Int64;
  PSingle = ^Single;
  PDouble = ^Double;
  PExtended = ^Extended;
  PAnsiString = ^AnsiString;
  PBoolean = ^Boolean;
var
  FieldValue: Variant;
  Address: Pointer;
  FieldAddr: TDSAddress;
  Symbol: TDSBaseObject;
  BaseName, Member, Indices: AnsiString;
begin
  Result := False;
  if Name <> '' then
    try
      DelimByPoint(Name, BaseName, Member);
      DelimByArray(BaseName, BaseName, Indices);
      Symbol := CurrentBlock.GetObjectByName(BaseName);
      if Symbol = nil then
        Exit;
      if IsVariable(Symbol) then
      begin
        Address := GetObjectAddress(Symbol);
        Symbol := TDSBaseDataObject(Symbol).ValueType;
        if Address = nil then
          Exit;
        if IsArrayType(Symbol) then
          ArrayToData(Address, TDSTypeBase(Symbol), Indices)
        else if IsClassType(Symbol) then
        begin
          FieldAddr := TDSAddress(Address);
          if not GetFieldByName(Member, TDSTypeBase(Symbol), FieldValue, FieldAddr) then
            Exit;
          Address := Pointer(FieldAddr);
        end;
        if IsIntegerType(Symbol) then
        begin
          if IsSigned(Symbol) then
            case x64_BytesToSize(Symbol.GetSize) of
              x64size_8: PShortInt(Address)^ := Value;
              x64size_16: PSmallInt(Address)^ := Value;
              x64size_32: PInteger(Address)^ := Value;
              x64size_64: PInt64(Address)^ := Value;
            else
              Exit;
            end
          else
            case x64_BytesToSize(Symbol.GetSize) of
              x64size_8: PByte(Address)^ := Value;
              x64size_16: PWord(Address)^ := Value;
              x64size_32: PLongWord(Address)^ := Value;
              x64size_64: PInt64(Address)^ := Value;
            else
              Exit;
            end;
        end
        else if IsFloatType(Symbol) then
          case x64_BytesToSize(Symbol.GetSize) of
            x64size_32: PSingle(Address)^ := Value;
            x64size_64: PDouble(Address)^ := Value;
            x64size_80: PExtended(Address)^ := Value;
          else
            Exit;
          end
        else if IsStringType(Symbol) then
          PAnsiString(Address)^ := Value
        else if IsBooleanType(Symbol) then
          PBoolean(Address)^ := Value;
      end;
      Result := True;
    except
      Result := False;
    end;
end;
{ @end $51B920 }

{ @routine $51BC1C TDSWatcher_GetObjectAddress }
function TDSWatcher.GetObjectAddress(Symbol: TDSBaseObject): Pointer;
type
  PDSAddress = ^TDSAddress;
var
  Address: TDSAddress;
  Depth: Integer;
begin
  Result := nil;
  Address := 0;
  if Symbol <> nil then
    try
      if IsVariable(Symbol) then
      begin
        if dsoGlobal in Symbol.Flags then
          Address := TDSAddress(Symbol.Address)
        else if dsoProgramStack in Symbol.Flags then
        begin
          if TDSVariable(Symbol).StorageLocation.Y >= Line then
            Exit;
          if GetCurrentProgram.GetLevel <> Symbol.GetLevel then
          begin
            if GetCurrentProgram.GetLevel < Symbol.GetLevel then
              Exit;
            Depth := GetCurrentProgram.GetLevel - Symbol.GetLevel + 1;
            if IsClassType(GetCurrentProgram.ReturnType) or IsStringType(GetCurrentProgram.ReturnType) or
              IsArrayType(GetCurrentProgram.ReturnType) then
              Depth := Depth + 1;
            Address := StackDepth + Depth * SizeOf(Pointer);
            Address := PDSAddress(Address)^;
            Address := Address + TDSAddress(Symbol.Address);
          end
          else
            Address := StackDepth + TDSAddress(Symbol.Address);
        end
        else
          Exit;
        if Address = 0 then
          Exit;
        for Depth := Symbol.Indirection - 1 downto 0 do
          Address := PDSAddress(Address)^;
      end;
      Result := Pointer(Address);
    except
      Result := nil;
    end;
end;
{ @end $51BC1C }

{ @routine $51BD90 TDSWatcher_ArrayToData }
procedure TDSWatcher.ArrayToData(var Address: Pointer; var ValueType: TDSTypeBase;
  var Indices: AnsiString);
var
  Part: AnsiString;
  Index: Integer;
begin
  if IsArrayType(ValueType) and (Indices <> '') then
  begin
    Indices := StringReplace(Indices, '][', ',', [rfReplaceAll]);
    Indices := StringReplace(Indices, '[', '', [rfReplaceAll]);
    Indices := StringReplace(Indices, ']', '', [rfReplaceAll]);
    ValueType := TDSTypeArray(ValueType).ElementType;
    repeat
      Part := Indices;
      if Pos(',', Indices) > 0 then
      begin
        Delete(Part, Pos(',', Part), Length(Part));
        Delete(Indices, 1, Pos(',', Indices));
      end
      else
        Indices := '';
      Index := StrToIntDef(Part, 0);
      Address := Pointer(PAnsiChar(Address) + ValueType.GetSize * Index);
      if ValueType is TDSTypeArray then
        ValueType := TDSTypeArray(ValueType).ElementType;
    until Length(Indices) = 0;
  end;
end;
{ @end $51BD90 }

{ @routine $51BF44 TDSWatcher_DelimByArray }
procedure TDSWatcher.DelimByArray(const Text: AnsiString; var Name, Indices: AnsiString);
begin
  if Pos('[', Text) > 0 then
  begin
    Name := Text;
    Indices := Text;
    Delete(Name, Pos('[', Name), Length(Name));
    Delete(Indices, 1, Pos('[', Indices) - 1);
  end
  else
  begin
    Name := Text;
    Indices := '';
  end;
end;
{ @end $51BF44 }

{ @routine $51BFD4 TDSWatcher_DelimByPoint }
procedure TDSWatcher.DelimByPoint(const Text: AnsiString; var Name, Member: AnsiString);
begin
  if Pos('.', Text) > 0 then
  begin
    Name := Text;
    Member := Text;
    Delete(Member, 1, Pos('.', Member));
    Delete(Name, Pos('.', Name), Length(Name));
  end
  else
  begin
    Name := Text;
    Member := '';
  end;
end;
{ @end $51BFD4 }

{ @routine $51C060 TDSWatcher_GetValueByType }
function TDSWatcher.GetValueByType(Address: Pointer; var ValueType: TDSTypeBase;
  var Value: Variant): Boolean;
type
  PShortInt = ^ShortInt;
  PSmallInt = ^SmallInt;
  PLongWord = ^LongWord;
  PInt64 = ^Int64;
  PSingle = ^Single;
  PDouble = ^Double;
  PExtended = ^Extended;
  PAnsiString = ^AnsiString;
  PBoolean = ^Boolean;
var
  FirstValue, LastValue: Variant;
  CurrentAddress: Pointer;
  ElementType: TDSTypeBase;
  Prefix, FirstText, LastText: AnsiString;
  Index: Integer;
begin
  Result := False;
  if IsIntegerType(ValueType) then
  begin
    if IsSigned(ValueType) then
      case x64_BytesToSize(ValueType.GetSize) of
        x64size_8: Value := PShortInt(Address)^;
        x64size_16: Value := PSmallInt(Address)^;
        x64size_32: Value := PInteger(Address)^;
        x64size_64: Value := PInt64(Address)^;
      else
        Exit;
      end
    else
      case x64_BytesToSize(ValueType.GetSize) of
        x64size_8: Value := PByte(Address)^;
        x64size_16: Value := PWord(Address)^;
        x64size_32: Value := PLongWord(Address)^;
        x64size_64: Value := PInt64(Address)^;
      else
        Exit;
      end;
  end
  else if IsFloatType(ValueType) then
    case x64_BytesToSize(ValueType.GetSize) of
      x64size_32: Value := PSingle(Address)^;
      x64size_64: Value := PDouble(Address)^;
      x64size_80: Value := PExtended(Address)^;
    else
      Exit;
    end
  else if IsStringType(ValueType) then
    Value := PAnsiString(Address)^
  else if IsBooleanType(ValueType) then
    Value := PBoolean(Address)^
  else if IsClassType(ValueType) then
  begin
    CurrentAddress := Address;
    Prefix := Value;
    for Index := 0 to TDSTypeCompileBase(ValueType).GetVariablesCount - 1 do
    begin
      ElementType := TDSTypeCompileBase(ValueType).GetVariableByIndex(Index).ValueType;
      CurrentAddress := Pointer(TDSAddress(CurrentAddress) + TDSAddress(TDSTypeCompileBase(ValueType).GetVariableByIndex(Index).Address));
      if not GetValueByType(CurrentAddress, ElementType, FirstValue) then
        Break;
      FirstText := FirstValue;
      LastText := LastText + FirstText;
      FirstValue := '';
      if Index < TDSTypeCompileBase(ValueType).GetVariablesCount - 1 then
        LastText := LastText + ';';
    end;
    Value := Prefix + '{' + LastText + '}';
  end
  else if IsArrayType(ValueType) then
  begin
    ElementType := TDSTypeArray(ValueType).ElementType;
    if not GetValueByType(Address, ElementType, FirstValue) then
      Exit;
    CurrentAddress := Pointer(PAnsiChar(Address) +
      (TDSTypeArray(ValueType).UpperBound - TDSTypeArray(ValueType).LowerBound) * ElementType.GetSize);
    if not GetValueByType(CurrentAddress, ElementType, LastValue) then
      Exit;
    Prefix := Value;
    FirstText := FirstValue;
    LastText := LastValue;
    if IsArrayType(ElementType) then
      Prefix := Prefix + FirstText + LastText
    else
      Prefix := Prefix + '{' + FirstText + '..' + LastText + '}';
    Value := Prefix;
  end
  else
    Exit;
  Result := True;
end;
{ @end $51C060 }

{ @routine $51C44C TDSWatcher_GetValueByObject }
function TDSWatcher.GetValueByObject(Address: Pointer; var Symbol: TDSBaseObject;
  var Value: Variant): Boolean;
type
  PShortInt = ^ShortInt;
  PSmallInt = ^SmallInt;
  PLongWord = ^LongWord;
  PInt64 = ^Int64;
  PSingle = ^Single;
  PDouble = ^Double;
  PExtended = ^Extended;
  PAnsiString = ^AnsiString;
  PBoolean = ^Boolean;
var
  FirstValue, LastValue: Variant;
  CurrentAddress: Pointer;
  ElementType: TDSTypeBase;
  Prefix, FirstText, LastText: AnsiString;
  Index: Integer;
  StorageType: TDSTypeBase;
begin
  Result := False;
  if IsIntegerData(Symbol) then
  begin
    if IsSigned(Symbol) then
      case x64_BytesToSize(TDSBaseDataObject(Symbol).ValueType.GetSize) of
        x64size_8: Value := PShortInt(Address)^;
        x64size_16: Value := PSmallInt(Address)^;
        x64size_32: Value := PInteger(Address)^;
        x64size_64: Value := PInt64(Address)^;
      else
        Exit;
      end
    else
      case x64_BytesToSize(TDSBaseDataObject(Symbol).ValueType.GetSize) of
        x64size_8: Value := PByte(Address)^;
        x64size_16: Value := PWord(Address)^;
        x64size_32: Value := PLongWord(Address)^;
        x64size_64: Value := PInt64(Address)^;
      else
        Exit;
      end;
  end
  else if IsFloatData(Symbol) then
    case x64_BytesToSize(TDSBaseDataObject(Symbol).ValueType.GetSize) of
      x64size_32: Value := PSingle(Address)^;
      x64size_64: Value := PDouble(Address)^;
      x64size_80: Value := PExtended(Address)^;
    else
      Exit;
    end
  else if IsStringData(Symbol) then
    Value := PAnsiString(Address)^
  else if IsBooleanData(Symbol) then
    Value := PBoolean(Address)^
  else if IsClassData(Symbol) then
  begin
    CurrentAddress := Address;
    Prefix := Value;
    StorageType := TDSBaseDataObject(Symbol).ValueType;
    for Index := 0 to TDSTypeCompileBase(StorageType).GetVariablesCount - 1 do
    begin
      ElementType := TDSTypeCompileBase(StorageType).GetVariableByIndex(Index).ValueType;
      CurrentAddress := Pointer(TDSAddress(CurrentAddress) + TDSAddress(TDSTypeCompileBase(StorageType).GetVariableByIndex(Index).Address));
      if not GetValueByType(CurrentAddress, ElementType, FirstValue) then
        Break;
      FirstText := FirstValue;
      LastText := LastText + FirstText;
      FirstValue := '';
      if Index < TDSTypeCompileBase(StorageType).GetVariablesCount - 1 then
        LastText := LastText + ';';
    end;
    Value := Prefix + '{' + LastText + '}';
  end
  else if IsArrayData(Symbol) then
  begin
    StorageType := TDSBaseDataObject(Symbol).ValueType;
    ElementType := TDSTypeArray(StorageType).ElementType;
    if not GetValueByType(Address, ElementType, FirstValue) then
      Exit;
    CurrentAddress := Pointer(PAnsiChar(Address) +
      (TDSTypeArray(StorageType).UpperBound - TDSTypeArray(StorageType).LowerBound) * ElementType.GetSize);
    if not GetValueByType(CurrentAddress, ElementType, LastValue) then
      Exit;
    Prefix := Value;
    FirstText := FirstValue;
    LastText := LastValue;
    if IsArrayType(ElementType) then
      Prefix := Prefix + FirstText + LastText
    else
      Prefix := Prefix + '{' + FirstText + '..' + LastText + '}';
    Value := Prefix;
  end
  else
    Exit;
  Result := True;
end;
{ @end $51C44C }

{ @routine $51C844 TDSWatcher_GetFieldByName }
function TDSWatcher.GetFieldByName(const Name: AnsiString; var ValueType: TDSTypeBase;
  var Value: Variant; var Address: TDSAddress): Boolean;
var
  Unused: TVarData;
  Index: Integer;
  FieldName, Member, Indices: AnsiString;
  Field: TDSVariable;
  ArrPtr: Pointer;
begin
  Result := False;
  Value := '';
  Field := nil;
  if IsClassType(ValueType) then
  begin
    DelimByPoint(Name, FieldName, Member);
    DelimByArray(FieldName, FieldName, Indices);
    for Index := 0 to TDSTypeCompileBase(ValueType).GetVariablesCount - 1 do
    begin
      Field := TDSTypeCompileBase(ValueType).GetVariableByIndex(Index);
      if SameText(Field.Name, FieldName) then
      begin
        Address := TDSAddress(Field.Address) + Address;
        ValueType := Field.ValueType;
        if IsArrayData(Field) then
        begin
          ArrPtr := Pointer(Address);
          ArrayToData(ArrPtr, ValueType, Indices);
          Address := TDSAddress(ArrPtr);
        end;
        Break;
      end;
    end;
    if IsClassType(ValueType) and (Member <> '') then
      Result := GetFieldByName(Member, ValueType, Value, Address)
    else
      Result := GetValueByType(Pointer(Address), ValueType, Value);
  end;
end;
{ @end $51C844 }

// @unit-initialization $51C9BC
// @unit-finalization $51C978
initialization
  DebuggerInstance := nil;
finalization
  DebuggerInstance := nil;
end.
