unit GB00864AEC_P14;
{ _Unit323.TXDWSState: the virtual method in slot 2 runs the state's script function. Without
  arguments it uses the function's own call (0051D464); otherwise every argument of the integer
  list is converted by the script engine's converter and pushed (last argument first) by inline
  asm before the function's code pointer is called. }
interface
type
  { OSWVectorLists.TIntegerList (GLScene VectorLists): only the count and the item getter are used }
  TIntegerList = class(TObject)
  private
    FIntf: Pointer;          { IPersistentObject table of TPersistentObject }
    FCount: Integer;
  public
    function dep_004AA618(Index: Integer): Integer;   { Get }
    property Count: Integer read FCount;
    property Items[Index: Integer]: Integer read dep_004AA618; default;
  end;
  { compiled script function: the entry point of its code at 14h }
  TXScriptFunction = class(TObject)
  private
    F4, F8, FC, F10: Integer;
    FCode: Pointer;
  public
    procedure dep_0051D464;  { calls FCode without arguments }
    property Code: Pointer read FCode;
  end;
  { argument marshalling of the state machine (16-byte instances) }
  TXStateMachineArgs = class(TObject)
  public
    function dep_00866BB4(Value: Integer): Integer;
  end;
  TXStateMachine = class(TObject)
  public
    function dep_0086457C: TXStateMachineArgs;  { created on first use }
  end;
  { XDMScript.TXDMScript (a TDSManager); the bytes before 50h are its inherited fields }
  TXDMScript = class(TObject)
  private
    FInherited: array[4..$4F] of Byte;
    FStateMachine: TXStateMachine;
  end;
  TXBaseState = class(TObject)
  private
    F4: Integer;
    FName: string;
    FC: string;
    F10: Boolean;
    FCompiled: Boolean;
    F14: string;
    F18: Integer;
    F1C: Integer;
  public
    procedure dep_008647A4; virtual;
    procedure dep_00864850; virtual;
    procedure Execute; virtual; abstract;
    procedure V0C; virtual; abstract;
    procedure V10; virtual; abstract;
    procedure V14; virtual; abstract;
    procedure V18; virtual; abstract;
    procedure V1C; virtual; abstract;
    procedure Compile; virtual; abstract;
    procedure V24; virtual; abstract;
    procedure V28; virtual; abstract;
    procedure dep_00864890; virtual;
    procedure dep_00864894; virtual;
    procedure dep_00864898; virtual;
  end;
  TXDWSState = class(TXBaseState)
  private
    F20: Integer;
    FFunc: TXScriptFunction;
    F28: Pointer;
    FArgs: TIntegerList;
  public
    procedure Execute; override;
  end;
function dep_00705944: TXDMScript;  { the script manager singleton }
implementation
function TIntegerList.dep_004AA618(Index: Integer): Integer; begin Result := Index; end;
procedure TXScriptFunction.dep_0051D464; begin end;
function TXStateMachineArgs.dep_00866BB4(Value: Integer): Integer; begin Result := Value; end;
function TXStateMachine.dep_0086457C: TXStateMachineArgs; begin Result := nil; end;
function dep_00705944: TXDMScript; begin Result := nil; end;
procedure TXBaseState.dep_008647A4; begin end;
procedure TXBaseState.dep_00864850; begin end;
procedure TXBaseState.dep_00864890; begin end;
procedure TXBaseState.dep_00864894; begin end;
procedure TXBaseState.dep_00864898; begin end;
procedure TXDWSState.Execute;
var
  Proc: procedure;
  Arg: Integer;
  Converter: TXStateMachineArgs;
  I: Integer;
begin
  if not FCompiled then
    Compile;
  if FFunc <> nil then
    if (FArgs = nil) or (FArgs.Count = 0) then
      FFunc.dep_0051D464
    else if FFunc.Code <> nil then
    begin
      @Proc := FFunc.Code;
      Converter := dep_00705944.FStateMachine.dep_0086457C;
      for I := FArgs.Count - 1 downto 0 do
      begin
        Arg := Converter.dep_00866BB4(FArgs[I]);
        asm
          push Arg              { argument for the script function }
        end;
      end;
      Proc;
    end;
end;
end.
