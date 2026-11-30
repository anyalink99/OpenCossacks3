unit GB00425024_G1;
{ SYM TC00422354.Assign }
{ KEEPCLASS TC00422354 }
{ BIND GB00425024_G1.TC00422354.Get=424D50 }
{ BIND GB00425024_G1.TC00422354.SetCapacity=424F38 }
{ BIND GB00425024_G1.TC00422354.Add=424BA4 }
{ BIND GB00425024_G1.TC00422354.Delete=424BF0 }
{ BIND GB00425024_G1.TC00422354.IndexOf=424DAC }
interface
uses Classes;
type
  { Classes.TList (VMT 0x4223A0, size 0x10): the Delphi 7 declaration of Source/Rtl/Common/Classes.pas.
    The class carries the name TC<VMT-76 slot> so that the checked VMT binding covers TList.Create. }
  TC00422354 = class(TObject)
  private
    FList: PPointerList;
    FCount: Integer;
    FCapacity: Integer;
  protected
    function Get(Index: Integer): Pointer;
    procedure Grow; virtual;
    procedure Put(Index: Integer; Item: Pointer);
    procedure Notify(Ptr: Pointer; Action: TListNotification); virtual;
    procedure SetCapacity(NewCapacity: Integer);
    procedure SetCount(NewCount: Integer);
  public
    destructor Destroy; override;
    function Add(Item: Pointer): Integer;
    procedure Clear; virtual;
    procedure Delete(Index: Integer);
    class procedure Error(const Msg: string; Data: Integer); overload; virtual;
    class procedure Error(Msg: PResStringRec; Data: Integer); overload;
    procedure Exchange(Index1, Index2: Integer);
    function Expand: TC00422354;
    function Extract(Item: Pointer): Pointer;
    function First: Pointer;
    function IndexOf(Item: Pointer): Integer;
    procedure Insert(Index: Integer; Item: Pointer);
    function Last: Pointer;
    procedure Move(CurIndex, NewIndex: Integer);
    function Remove(Item: Pointer): Integer;
    procedure Pack;
    procedure Sort(Compare: TListSortCompare);
    procedure Assign(ListA: TC00422354; AOperator: TListAssignOp = laCopy; ListB: TC00422354 = nil);
    property Capacity: Integer read FCapacity write SetCapacity;
    property Count: Integer read FCount write SetCount;
    property Items[Index: Integer]: Pointer read Get write Put; default;
    property List: PPointerList read FList;
  end;
  TList = TC00422354;

implementation

function TList.Get(Index: Integer): Pointer; begin Result := nil; end;
procedure TList.Grow; begin end;
procedure TList.Put(Index: Integer; Item: Pointer); begin end;
procedure TList.Notify(Ptr: Pointer; Action: TListNotification); begin end;
procedure TList.SetCapacity(NewCapacity: Integer); begin end;
procedure TList.SetCount(NewCount: Integer); begin end;
destructor TList.Destroy; begin end;
function TList.Add(Item: Pointer): Integer; begin Result := 0; end;
procedure TList.Clear; begin end;
procedure TList.Delete(Index: Integer); begin end;
class procedure TList.Error(const Msg: string; Data: Integer); begin end;
class procedure TList.Error(Msg: PResStringRec; Data: Integer); begin end;
procedure TList.Exchange(Index1, Index2: Integer); begin end;
function TList.Expand: TList; begin Result := Self; end;
function TList.Extract(Item: Pointer): Pointer; begin Result := nil; end;
function TList.First: Pointer; begin Result := nil; end;
function TList.IndexOf(Item: Pointer): Integer; begin Result := 0; end;
procedure TList.Insert(Index: Integer; Item: Pointer); begin end;
function TList.Last: Pointer; begin Result := nil; end;
procedure TList.Move(CurIndex, NewIndex: Integer); begin end;
function TList.Remove(Item: Pointer): Integer; begin Result := 0; end;
procedure TList.Pack; begin end;
procedure TList.Sort(Compare: TListSortCompare); begin end;

{ Classes.TList.Assign (0x425024), body as in Delphi 7 Source/Rtl/Common/Classes.pas }
procedure TList.Assign(ListA: TList; AOperator: TListAssignOp; ListB: TList);
var
  I: Integer;
  LTemp, LSource: TList;
begin
  // ListB given?
  if ListB <> nil then
  begin
    LSource := ListB;
    Assign(ListA);
  end
  else
    LSource := ListA;

  // on with the show
  case AOperator of

    // 12345, 346 = 346 : only those in the new list
    laCopy:
      begin
        Clear;
        Capacity := LSource.Capacity;
        for I := 0 to LSource.Count - 1 do
          Add(LSource[I]);
      end;

    // 12345, 346 = 34 : intersection of the two lists
    laAnd:
      for I := Count - 1 downto 0 do
        if LSource.IndexOf(Items[I]) = -1 then
          Delete(I);

    // 12345, 346 = 123456 : union of the two lists
    laOr:
      for I := 0 to LSource.Count - 1 do
        if IndexOf(LSource[I]) = -1 then
          Add(LSource[I]);

    // 12345, 346 = 1256 : only those not in both lists
    laXor:
      begin
        LTemp := TList.Create; // Temp holder of 4 byte values
        try
          LTemp.Capacity := LSource.Count;
          for I := 0 to LSource.Count - 1 do
            if IndexOf(LSource[I]) = -1 then
              LTemp.Add(LSource[I]);
          for I := Count - 1 downto 0 do
            if LSource.IndexOf(Items[I]) <> -1 then
              Delete(I);
          I := Count + LTemp.Count;
          if Capacity < I then
            Capacity := I;
          for I := 0 to LTemp.Count - 1 do
            Add(LTemp[I]);
        finally
          LTemp.Free;
        end;
      end;

    // 12345, 346 = 125 : only those unique to source
    laSrcUnique:
      for I := Count - 1 downto 0 do
        if LSource.IndexOf(Items[I]) <> -1 then
          Delete(I);

    // 12345, 346 = 6 : only those unique to dest
    laDestUnique:
      begin
        LTemp := TList.Create;
        try
          LTemp.Capacity := LSource.Count;
          for I := LSource.Count - 1 downto 0 do
            if IndexOf(LSource[I]) = -1 then
              LTemp.Add(LSource[I]);
          Assign(LTemp);
        finally
          LTemp.Free;
        end;
      end;
  end;
end;

end.
