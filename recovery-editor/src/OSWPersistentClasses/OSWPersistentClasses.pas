unit OSWPersistentClasses;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes;

type
  TVirtualReader = class;
  TVirtualWriter = class;
  TPersistentObject = class;
  TPersistentObjectList = class;
  TBinaryReader = class;
  TBinaryWriter = class;
  EInvalidFileSignature = class;
  PPointerObjectList = ^TPointerObjectList;
  TVirtualWriterClass = class of TVirtualWriter;
  TVirtualReaderClass = class of TVirtualReader;

  IPersistentObject = interface(IInterface)
    procedure WriteToFiler(Writer: TVirtualWriter);
    procedure ReadFromFiler(Reader: TVirtualReader);
  end;

  TPointerObjectList = array[0..268435455] of TObject;
  TObjectListSortCompare = function(item1: TObject; item2: TObject): Integer;

  { InstanceSize 8 }
  TVirtualReader = class(TObject)
  public
    FStream: TStream; // +4
    procedure VirtualSlot0; virtual; // @00A1F5E0 ?
    procedure Read(var Buf; Count: Integer); virtual; abstract;
    function NextValue: TValueType; virtual; abstract;
    function ReadInteger: Integer; virtual; abstract;
    function ReadBoolean: Boolean; virtual; abstract;
    function ReadString: string; virtual; abstract;
    function ReadFloat: Extended; virtual; abstract;
    procedure ReadListBegin; virtual; abstract;
    procedure ReadListEnd; virtual; abstract;
    function EndOfList: Boolean; virtual; abstract;
    procedure ReadTypeError; // @00A1F604
    property Stream: TStream read FStream write FStream;
  end;

  { InstanceSize 8 }
  TVirtualWriter = class(TObject)
  public
    FStream: TStream; // +4
    procedure VirtualSlot0; virtual; // @00A1F664 ?
    procedure Write(const Buf; Count: Integer); virtual; abstract;
    procedure WriteInteger(Value: Integer); virtual; abstract;
    procedure WriteBoolean(Value: Boolean); virtual; abstract;
    procedure WriteString(const Value: string); virtual; abstract;
    procedure WriteFloat(const Value: Extended); virtual; abstract;
    procedure WriteListBegin; virtual; abstract;
    procedure WriteListEnd; virtual; abstract;
    property Stream: TStream read FStream write FStream;
  end;

  { InstanceSize 8 }
  TPersistentObject = class(TPersistent, IPersistentObject)
  public
    constructor Create; virtual; // @00A1F688
    constructor CreateClone; virtual; // @00A1F778
    function FileSignature: string; virtual; // @00A1F798
    function FileVirtualWriter: TVirtualWriterClass; virtual; // @00A1F7A4
    function FileVirtualReader: TVirtualReaderClass; virtual; // @00A1F7AC
    procedure WriteToFiler(Writer: TVirtualWriter); virtual; // @00A1F7B4
    procedure ReadFromFiler(Reader: TVirtualReader); virtual; // @00A1F7B8
    procedure SaveToStream(Stream: TStream; AValue: TVirtualWriterClass); virtual; // @00A1F8D0
    procedure LoadFromStream(Stream: TStream; AValue: TVirtualReaderClass); virtual; // @00A1F99C
    procedure SaveToFile(const S: string; AValue: TVirtualWriterClass); virtual; // @00A1FAC4
    procedure LoadFromFile(const S: string; AValue: TVirtualReaderClass); virtual; // @00A1FB2C
    function SaveToString(AValue: TVirtualWriterClass): string; virtual; // @00A1FB94
    procedure LoadFromString(const S: string; AValue: TVirtualReaderClass); virtual; // @00A1FC00
    procedure Assign(Source: TPersistent); override; // @00A1F6E8
    destructor Destroy; override; // @00A1F6C0
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall; // @00A1F890
    function _AddRef: Integer; stdcall; // @00A1F8B8
    function _Release: Integer; stdcall; // @00A1F8C4
    procedure RaiseFilerException(ArchiveVersion: Integer); // @00A1F7BC
  end;

  { InstanceSize 28 }
  TPersistentObjectList = class(TPersistentObject)
  public
    FList: PPointerObjectList; // +8
    FCount: Integer; // +C
    FCapacity: Integer; // +10
    FGrowthDelta: Integer; // +14
    FOwnsItems: Boolean; // +18
    procedure Error; virtual; // @00A1FE28
    procedure AfterObjectCreatedByReader(Sender: TObject); virtual; // @00A204A0
    procedure Clear; virtual; // @00A1FD78
    procedure Clean; virtual; // @00A200EC
    procedure Assign(Source: TPersistent); override; // @00A2011C
    constructor Create; override; // @00A1FC58
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @00A20174
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @00A20490
    destructor Destroy; override; // @00A1FC98
    function Add(Item: TObject): Integer; // @00A1FCDC
    procedure AddNils(NbVals: Cardinal); // @00A1FD08
    function AddObjects(ObjectList: TPersistentObjectList): Integer; // @00A1FD40
    procedure Delete(Index: Integer); // @00A1FDA0
    procedure DeleteItems(Index: Integer; NbVals: Cardinal); // @00A1FDD0
    procedure Exchange(Index1, Index2: Integer); // @00A1FE0C
    function GetFirst: TObject; // @00A1FE20
    function Get(Index: Integer): TObject; // @00A1FE7C
    function IndexOf(Item: TObject): Integer; // @00A1FE84
    procedure Insert(Index: Integer; Item: TObject); // @00A1FECC
    function GetLast: TObject; // @00A1FF18
    procedure Move(CurIndex, NewIndex: Integer); // @00A1FF24
    procedure Put(Index: Integer; Item: TObject); // @00A1FF7C
    function Remove(Item: TObject): Integer; // @00A1FF84
    procedure Pack; // @00A1FFA4
    procedure SetCapacity(Value: Integer); // @00A20014
    procedure SetCount(Value: Integer); // @00A2003C
    procedure DeleteAndFree(Index: Integer); // @00A20074
    function RemoveAndFree(Item: TObject): Integer; // @00A2009C
    procedure DoClean; // @00A200C8
    procedure CleanFree; // @00A20100
    procedure Push(Item: TObject); // @00A204A4
    function Pop: TObject; // @00A204AC
    procedure Sort(Compare: TObjectListSortCompare); // @00A2054C
    property First: TObject read GetFirst; // ?
    property Last: TObject read GetLast; // ?
    property Capacity: Integer read FCapacity write SetCapacity;
    property Count: Integer read FCount write SetCount;
    property GrowthDelta: Integer read FGrowthDelta write FGrowthDelta;
    property List: PPointerObjectList read FList write FList;
    property OwnsItems: Boolean read FOwnsItems write FOwnsItems;
  end;

  { InstanceSize 8 }
  TBinaryReader = class(TVirtualReader)
  public
    procedure Read(var Buf; Count: Integer); override; // @00A20564
    function NextValue: TValueType; override; // @00A20588
    function ReadInteger: Integer; override; // @00A205C0
    function ReadBoolean: Boolean; override; // @00A20634
    function ReadString: string; override; // @00A2065C
    function ReadFloat: Extended; override; // @00A207F8
    procedure ReadListBegin; override; // @00A20828
    procedure ReadListEnd; override; // @00A20840
    function EndOfList: Boolean; override; // @00A20858
    function ReadValue: TValueType; // @00A20570
    function ReadWideString(VType: TValueType): WideString; // @00A2072C
  end;

  { InstanceSize 8 }
  TBinaryWriter = class(TVirtualWriter)
  public
    procedure Write(const Buf; Count: Integer); override; // @00A2086C
    procedure WriteInteger(Value: Integer); override; // @00A20878
    procedure WriteBoolean(Value: Boolean); override; // @00A208D4
    procedure WriteString(const Value: string); override; // @00A208EC
    procedure WriteFloat(const Value: Extended); override; // @00A20968
    procedure WriteListBegin; override; // @00A2099C
    procedure WriteListEnd; override; // @00A209B0
  end;

  { InstanceSize 12 }
  EInvalidFileSignature = class(Exception)
  end;

  EFilerException = class(Exception)
  end;

procedure RaiseFilerException(AClass: TClass; ArchiveVersion: Integer); // @00A1F3F8
function UTF8ToWideString(const S: string): WideString; // @00A1F4CC
procedure PoListQuickSort(List: PPointerObjectList; Index, Index2: Integer; Compare: TObjectListSortCompare); // @00A204C8

implementation


procedure RaiseFilerException(AClass: TClass; ArchiveVersion: Integer); {@00A1F3F8}
begin
end;

function UTF8ToWideString(const S: string): WideString; {@00A1F4CC}
begin
end;

procedure TVirtualReader.VirtualSlot0; {@00A1F5E0}
begin
end;

procedure TVirtualReader.ReadTypeError; {@00A1F604}
begin
end;

procedure TVirtualWriter.VirtualSlot0; {@00A1F664}
begin
end;

constructor TPersistentObject.Create; {@00A1F688}
begin
end;

destructor TPersistentObject.Destroy; {@00A1F6C0}
begin
end;

procedure TPersistentObject.Assign(Source: TPersistent); {@00A1F6E8}
begin
end;

constructor TPersistentObject.CreateClone; {@00A1F778}
begin
end;

function TPersistentObject.FileSignature: string; {@00A1F798}
begin
end;

function TPersistentObject.FileVirtualWriter: TVirtualWriterClass; {@00A1F7A4}
begin
end;

function TPersistentObject.FileVirtualReader: TVirtualReaderClass; {@00A1F7AC}
begin
end;

procedure TPersistentObject.WriteToFiler(Writer: TVirtualWriter); {@00A1F7B4}
begin
end;

procedure TPersistentObject.ReadFromFiler(Reader: TVirtualReader); {@00A1F7B8}
begin
end;

procedure TPersistentObject.RaiseFilerException(ArchiveVersion: Integer); {@00A1F7BC}
begin
end;

function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; {@00A1F890}
begin
end;

function TPersistentObject._AddRef: Integer; {@00A1F8B8}
begin
end;

function TPersistentObject._Release: Integer; {@00A1F8C4}
begin
end;

procedure TPersistentObject.SaveToStream(Stream: TStream; AValue: TVirtualWriterClass); {@00A1F8D0}
begin
end;

procedure TPersistentObject.LoadFromStream(Stream: TStream; AValue: TVirtualReaderClass); {@00A1F99C}
begin
end;

procedure TPersistentObject.SaveToFile(const S: string; AValue: TVirtualWriterClass); {@00A1FAC4}
begin
end;

procedure TPersistentObject.LoadFromFile(const S: string; AValue: TVirtualReaderClass); {@00A1FB2C}
begin
end;

function TPersistentObject.SaveToString(AValue: TVirtualWriterClass): string; {@00A1FB94}
begin
end;

procedure TPersistentObject.LoadFromString(const S: string; AValue: TVirtualReaderClass); {@00A1FC00}
begin
end;

constructor TPersistentObjectList.Create; {@00A1FC58}
begin
end;

destructor TPersistentObjectList.Destroy; {@00A1FC98}
begin
end;

function TPersistentObjectList.Add(Item: TObject): Integer; {@00A1FCDC}
begin
end;

procedure TPersistentObjectList.AddNils(NbVals: Cardinal); {@00A1FD08}
begin
end;

function TPersistentObjectList.AddObjects(ObjectList: TPersistentObjectList): Integer; {@00A1FD40}
begin
end;

procedure TPersistentObjectList.Clear; {@00A1FD78}
begin
end;

procedure TPersistentObjectList.Delete(Index: Integer); {@00A1FDA0}
begin
end;

procedure TPersistentObjectList.DeleteItems(Index: Integer; NbVals: Cardinal); {@00A1FDD0}
begin
end;

procedure TPersistentObjectList.Exchange(Index1, Index2: Integer); {@00A1FE0C}
begin
end;

function TPersistentObjectList.GetFirst: TObject; {@00A1FE20}
begin
end;

procedure TPersistentObjectList.Error; {@00A1FE28}
begin
end;

function TPersistentObjectList.Get(Index: Integer): TObject; {@00A1FE7C}
begin
end;

function TPersistentObjectList.IndexOf(Item: TObject): Integer; {@00A1FE84}
begin
end;

procedure TPersistentObjectList.Insert(Index: Integer; Item: TObject); {@00A1FECC}
begin
end;

function TPersistentObjectList.GetLast: TObject; {@00A1FF18}
begin
end;

procedure TPersistentObjectList.Move(CurIndex, NewIndex: Integer); {@00A1FF24}
begin
end;

procedure TPersistentObjectList.Put(Index: Integer; Item: TObject); {@00A1FF7C}
begin
end;

function TPersistentObjectList.Remove(Item: TObject): Integer; {@00A1FF84}
begin
end;

procedure TPersistentObjectList.Pack; {@00A1FFA4}
begin
end;

procedure TPersistentObjectList.SetCapacity(Value: Integer); {@00A20014}
begin
end;

procedure TPersistentObjectList.SetCount(Value: Integer); {@00A2003C}
begin
end;

procedure TPersistentObjectList.DeleteAndFree(Index: Integer); {@00A20074}
begin
end;

function TPersistentObjectList.RemoveAndFree(Item: TObject): Integer; {@00A2009C}
begin
end;

procedure TPersistentObjectList.DoClean; {@00A200C8}
begin
end;

procedure TPersistentObjectList.Clean; {@00A200EC}
begin
end;

procedure TPersistentObjectList.CleanFree; {@00A20100}
begin
end;

procedure TPersistentObjectList.Assign(Source: TPersistent); {@00A2011C}
begin
end;

procedure TPersistentObjectList.WriteToFiler(Writer: TVirtualWriter); {@00A20174}
begin
end;

procedure TPersistentObjectList.ReadFromFiler(Reader: TVirtualReader); {@00A20490}
begin
end;

procedure TPersistentObjectList.AfterObjectCreatedByReader(Sender: TObject); {@00A204A0}
begin
end;

procedure TPersistentObjectList.Push(Item: TObject); {@00A204A4}
begin
end;

function TPersistentObjectList.Pop: TObject; {@00A204AC}
begin
end;

procedure PoListQuickSort(List: PPointerObjectList; Index, Index2: Integer; Compare: TObjectListSortCompare); {@00A204C8}
begin
end;

procedure TPersistentObjectList.Sort(Compare: TObjectListSortCompare); {@00A2054C}
begin
end;

procedure TBinaryReader.Read(var Buf; Count: Integer); {@00A20564}
begin
end;

function TBinaryReader.ReadValue: TValueType; {@00A20570}
begin
end;

function TBinaryReader.NextValue: TValueType; {@00A20588}
begin
end;

function TBinaryReader.ReadInteger: Integer; {@00A205C0}
begin
end;

function TBinaryReader.ReadBoolean: Boolean; {@00A20634}
begin
end;

function TBinaryReader.ReadString: string; {@00A2065C}
begin
end;

function TBinaryReader.ReadWideString(VType: TValueType): WideString; {@00A2072C}
begin
end;

function TBinaryReader.ReadFloat: Extended; {@00A207F8}
begin
end;

procedure TBinaryReader.ReadListBegin; {@00A20828}
begin
end;

procedure TBinaryReader.ReadListEnd; {@00A20840}
begin
end;

function TBinaryReader.EndOfList: Boolean; {@00A20858}
begin
end;

procedure TBinaryWriter.Write(const Buf; Count: Integer); {@00A2086C}
begin
end;

procedure TBinaryWriter.WriteInteger(Value: Integer); {@00A20878}
begin
end;

procedure TBinaryWriter.WriteBoolean(Value: Boolean); {@00A208D4}
begin
end;

procedure TBinaryWriter.WriteString(const Value: string); {@00A208EC}
begin
end;

procedure TBinaryWriter.WriteFloat(const Value: Extended); {@00A20968}
begin
end;

procedure TBinaryWriter.WriteListBegin; {@00A2099C}
begin
end;

procedure TBinaryWriter.WriteListEnd; {@00A209B0}
begin
end;

end.
