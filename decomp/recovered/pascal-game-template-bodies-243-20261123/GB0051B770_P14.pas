unit GB0051B770_P14;
{ _Unit185.TDSWatcher: evaluates a watch expression of the debugger. The name is split into the
  symbol and its member path, the symbol is looked up in the watcher's symbol table and a
  constant gives its value directly; for a variable the frame address is resolved and the value
  read as a record member, an array element or a plain variable. Any exception makes the watch
  fail (Result False); the three string locals are finalized by the implicit try/finally. }
interface
type
  { dsBase.TDSBaseObject: script symbols (type at 18h, constant value at 30h) }
  TDSBaseObject = class(TObject)
  private
    F4, F8, FC, F10, F14: Integer;
    FType: TDSBaseObject;
    F1C, F20, F24, F28, F2C: Integer;
    FValue: Variant;
  public
    function dep_0051F21C: Boolean;   { is a constant }
    function dep_0051F254: Boolean;   { is a variable }
    function dep_0051F3C8: Boolean;   { is a record type }
    function dep_0051F3F4: Boolean;   { is an array type }
  end;
  TDSBaseObjectList = class(TObject)
  public
    function dep_0051FCA4(const Name: string): TDSBaseObject;   { find by name }
  end;
  TDSWatcher = class(TObject)
  private
    F4: Integer;
    FSymbols: TDSBaseObjectList;
    procedure dep_0051BFD4(const Expr: string; var Name, Members: string);
    procedure dep_0051BF44(const S: string; var Name, Index: string);
    function dep_0051BC1C(Symbol: TDSBaseObject): Pointer;
    procedure dep_0051BD90(var Data: Pointer; var Symbol: TDSBaseObject; var Index: string);
    function dep_0051C060(Data: Pointer; var Symbol: TDSBaseObject; var Value: Variant): Boolean;
    function dep_0051C844(const Members: string; var Symbol: TDSBaseObject; var Value: Variant; var Data: Pointer): Boolean;
    function dep_0051C44C(Data: Pointer; var Symbol: TDSBaseObject; var Value: Variant): Boolean;
  public
    function Evaluate(const Expr: string; var Symbol: TDSBaseObject; var Value: Variant): Boolean;
  end;
implementation
function TDSBaseObject.dep_0051F21C: Boolean; begin Result := False; end;
function TDSBaseObject.dep_0051F254: Boolean; begin Result := False; end;
function TDSBaseObject.dep_0051F3C8: Boolean; begin Result := False; end;
function TDSBaseObject.dep_0051F3F4: Boolean; begin Result := False; end;
function TDSBaseObjectList.dep_0051FCA4(const Name: string): TDSBaseObject; begin Result := nil; end;
procedure TDSWatcher.dep_0051BFD4(const Expr: string; var Name, Members: string); begin end;
procedure TDSWatcher.dep_0051BF44(const S: string; var Name, Index: string); begin end;
function TDSWatcher.dep_0051BC1C(Symbol: TDSBaseObject): Pointer; begin Result := nil; end;
procedure TDSWatcher.dep_0051BD90(var Data: Pointer; var Symbol: TDSBaseObject; var Index: string); begin end;
function TDSWatcher.dep_0051C060(Data: Pointer; var Symbol: TDSBaseObject; var Value: Variant): Boolean; begin Result := False; end;
function TDSWatcher.dep_0051C844(const Members: string; var Symbol: TDSBaseObject; var Value: Variant; var Data: Pointer): Boolean; begin Result := False; end;
function TDSWatcher.dep_0051C44C(Data: Pointer; var Symbol: TDSBaseObject; var Value: Variant): Boolean; begin Result := False; end;
function TDSWatcher.Evaluate(const Expr: string; var Symbol: TDSBaseObject; var Value: Variant): Boolean;
var
  Data: Pointer;
  Name, Members, Index: string;
begin
  Result := False;
  Value := '';
  Symbol := nil;
  if Expr = '' then
    Exit;
  try
    dep_0051BFD4(Expr, Name, Members);
    dep_0051BF44(Name, Name, Index);
    Symbol := FSymbols.dep_0051FCA4(Name);
    if Symbol = nil then
      Exit;
    if Symbol.dep_0051F21C then
      Value := Symbol.FValue
    else if Symbol.dep_0051F254 then
    begin
      Data := dep_0051BC1C(Symbol);
      if Data = nil then
        Exit;
      if Symbol.dep_0051F3C8 then
      begin
        Symbol := Symbol.FType;
        dep_0051BD90(Data, Symbol, Index);
        if not dep_0051C060(Data, Symbol, Value) then
          Exit;
      end
      else if Symbol.dep_0051F3F4 then
      begin
        Symbol := Symbol.FType;
        if not dep_0051C844(Members, Symbol, Value, Data) then
          Exit;
      end
      else if not dep_0051C44C(Data, Symbol, Value) then
        Exit;
    end;
    Result := True;
  except
    Result := False;
  end;
end;
end.
