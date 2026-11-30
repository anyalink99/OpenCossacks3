unit GB007A4B94_G5;
{ _Unit319.TXScenarioList: the scenario at the current index, or nil when the index is out of range.
  The hard cast of the list's TObject item to TXScenario is what keeps Self in ebx and FCurrent in esi. }
interface
uses Classes;
type
  { OSW port of GLScene PersistentClasses (TPersistentObjectList VMT 0x89D228) }
  TPointerObjectList = array [0..MaxInt shr 3] of TObject;
  PPointerObjectList = ^TPointerObjectList;
  TPersistentObject = class(TPersistent, IInterface)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  end;
  TPersistentObjectList = class(TPersistentObject)
  private
    FList: PPointerObjectList;
    FCount: Integer;
    FCapacity: Integer;
    FGrowthDelta: Integer;
  protected
    function dep_0089DF30(Index: Integer): TObject;  { Get }
  public
    property Items[Index: Integer]: TObject read dep_0089DF30; default;
    property Count: Integer read FCount;
  end;

  { _Unit319.TXScenario (VMT 0x7A2668, Create 0x7A48D0): only the type is needed here }
  TXScenario = class(TObject)
  end;

  { _Unit323.TXStateMachine (VMT 0x8624A8, Create 0x862740) }
  TXStateMachine = class(TObject)
  end;

  { _Unit319.TXScenarioList (VMT 0x7A26D4, Create 0x7A4DAC): fields as its constructor sets them }
  TXScenarioList = class(TObject)
  private
    FScenarios: TPersistentObjectList;   // 04
    FOwner: TObject;                     // 08
    FStateMachine: TXStateMachine;       // 0C
    FCurrent: Integer;                   // 10 (-1: none)
  public
    function GetCurrent: TXScenario;
  end;

implementation

function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
function TPersistentObjectList.dep_0089DF30(Index: Integer): TObject; begin Result := FList^[Index]; end;

function TXScenarioList.GetCurrent: TXScenario;
begin
  if (FCurrent >= 0) and (FCurrent < FScenarios.Count) then
    Result := TXScenario(FScenarios[FCurrent])
  else
    Result := nil;
end;

end.
