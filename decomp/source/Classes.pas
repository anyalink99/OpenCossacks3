unit Classes;
// Library ABI declarations: imported D7 classes, not replacement stubs.
interface
type
  TStream = class // @partial @size $04
    function GetPosition: Int64; // @addr $00427C64
    function Read(var Buffer; Count: Longint): Longint; virtual; abstract; // @slot $0C
    function Write(const Buffer; Count: Longint): Longint; virtual; abstract; // @slot $10
    procedure SetPosition(const Pos: Int64); // @addr $00427C84
    property Position: Int64 read GetPosition write SetPosition;
  end;
  TStringStream = class(TStream) // @partial @size $0C
    FDataString: AnsiString; // @offset $04
    constructor Create(const AString: AnsiString); // @addr $0042861C
    property DataString: AnsiString read FDataString;
  end;
  TNotifyEvent = procedure(Sender: TObject) of object;
  TValueType = (vaNull, vaList, vaInt8, vaInt16, vaInt32, vaExtended,
    vaString, vaIdent, vaFalse, vaTrue, vaBinary, vaSet, vaLString,
    vaNil, vaCollection, vaSingle, vaCurrency, vaDate, vaWString, vaInt64); // @size 1
  TFiler = class // @partial @size 0x28
  end;
  TReader = class(TFiler) // @partial @size 0x7C
    function NextValue: TValueType; // @addr 0x004294B0
    function ReadInteger: Longint; // @addr 0x0042A020
    function ReadString: AnsiString; // @addr 0x0042AD70
  end;
  TWriter = class(TFiler) // @partial @size 0x4C
    procedure WriteInteger(Value: Longint); overload; // @addr 0x0042C238
    procedure WriteString(const Value: AnsiString); // @addr 0x0042DA78
  end;
  TPersistent = class // @size 0x04
    destructor Destroy; override; // @addr 0x0042566C
    procedure AssignTo(Dest: TPersistent); virtual; // @slot 0x00 @addr 0x0042577C
    procedure DefineProperties(Filer: TFiler); virtual; // @slot 0x04 @addr 0x00425784
    procedure Assign(Source: TPersistent); virtual; // @slot 0x08 @addr 0x00425698
    function GetOwner: TPersistent; dynamic; // @addr 0x00425838
    function GetNamePath: AnsiString; dynamic; // @addr 0x00425788
  end;
  TList = class // @size 0x10
    FList: Pointer; // @offset 0x04
    FCount: Integer; // @offset 0x08
    FCapacity: Integer; // @offset 0x0C
    function Get(Index: Integer): Pointer; // @addr 0x00424D50
    procedure SetCapacity(NewCapacity: Integer); // @addr 0x00424F38
    procedure Clear; virtual; // @slot 0x08 @addr 0x00424BD8
    procedure Delete(Index: Integer); // @addr 0x00424BF0
    procedure Insert(Index: Integer; Item: Pointer); // @addr 0x00424DCC
    function IndexOf(Item: Pointer): Integer; // @addr 0x00424DAC
    function Add(Item: Pointer): Integer; // @addr 0x00424BA4
    function Remove(Item: Pointer): Integer; // @addr 0x00424EEC
    property Count: Integer read FCount;
    property Capacity: Integer read FCapacity write SetCapacity;
    property Items[Index: Integer]: Pointer read Get; default;
  end;
implementation
end.
