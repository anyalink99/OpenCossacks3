unit OSWVectorLists;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWGeometry, OSWPersistentClasses;

type
  TBaseList = class;
  TBaseVectorList = class;
  TAffineVectorList = class;
  TVectorList = class;
  TMatrixList = class;
  TTexPointList = class;
  TIntegerList = class;
  TSingleList = class;
  TByteList = class;
  TQuaternionList = class;
  TPtrList = class;
  PSingleArrayList = ^TSingleArrayList;
  TBaseListOption = (bloExternalMemory, bloSetCountResetsMemory);
  TBaseListOptions = set of TBaseListOption;
  TSingleArrayList = array[0..134217727] of Single;

  { InstanceSize 36 }
  TBaseList = class(TPersistentObject)
  public
    FCount: Integer; // +8
    FCapacity: Integer; // +C
    FGrowthDelta: Integer; // +10
    FBufferItem: PByteArray; // +14
    FOptions: TBaseListOptions; // +18
    FClearReleasesMemory: Boolean; // +19
    FBaseList: PByteArray; // +1C
    FItemSize: Integer; // +20
    destructor Destroy; override; // @004BA6FC
    procedure Assign(Source: TPersistent); override; // @004BA744
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @004BA784
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @004BA7CC
    procedure SetCount(Val: Integer); // @004BA82C
    procedure SetCapacity(NewCapacity: Integer); virtual; // @004BA874
    procedure AddNulls(NbVals: Cardinal); // @004BA8A4
    procedure InsertNulls(Index: Integer; AValue: Cardinal);
    procedure AdjustCapacityToAtLeast(const Size: Integer); // @004BA8E8
    function DataSize: Integer; // @004BA8F4
    function BufferItem: PByteArray; // @004BA900
    function GetResetsMemory: Boolean;
    procedure SetResetsMemory(const Val: Boolean); // @004BA91C
    procedure UseMemory(P: Pointer; Index: Integer);
    procedure Flush; // @004BA930
    procedure Clear; // @004BA93C
    procedure Delete(Index: Integer); // @004BA960
    procedure DeleteItems(Index: Integer; NbVals: Cardinal); // @004BA9A0
    procedure Exchange(Index1, Index2: Integer); // @004BA9E8
    procedure Move(Index, Index2: Integer);
    procedure Reverse; // @004BAA64
    constructor Create; override; // @004BA6B4
    property BaseList: PByteArray read FBaseList write FBaseList; // ?
    property Capacity: Integer read FCapacity write SetCapacity;
    property ClearReleasesMemory: Boolean read FClearReleasesMemory write FClearReleasesMemory;
    property Count: Integer read FCount write SetCount;
    property GrowthDelta: Integer read FGrowthDelta write FGrowthDelta;
    property ItemSize: Integer read FItemSize write FItemSize;
    property Options: TBaseListOptions read FOptions write FOptions; // ?
    property ResetsMemory: Boolean write SetResetsMemory; // ?
  end;

  { InstanceSize 36 }
  TBaseVectorList = class(TBaseList)
  public
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @004BAA88
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @004BAAA0
    procedure GetExtents(var Min, Max: TAffineVector); virtual; // @004BAAC8
    function Sum: TAffineVector; virtual; // @004BAB80
    procedure Normalize; virtual; // @004BABC4
    function MaxSpacing(List2: TBaseVectorList): Single; virtual; // @004BABEC
    procedure Translate(const Delta: TAffineVector); overload; virtual; // @004BAC48
    procedure Translate(const Delta: TBaseVectorList); overload; virtual; // @004BAC74
    procedure TranslateInv(const Delta: TBaseVectorList); virtual; // @004BACAC
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); virtual; abstract;
    procedure AngleLerp(L1, L2: TBaseVectorList; Value: Single); virtual; // @004BACE4
    procedure AngleCombine(AValue: TBaseVectorList; Value: Single);
    procedure Combine(const List2: TBaseVectorList; Factor: Single); virtual; // @004BADB0
    function GetItemAddress(Index: Integer): PFloatVector; // @004BADF0
    property ItemAddress[Index: Integer]: PFloatVector read GetItemAddress; // ?
  end;

  { InstanceSize 40 }
  TAffineVectorList = class(TBaseVectorList)
  public
    FList: PAffineVectorArray; // +24
    constructor Create; override; // @004BADFC
    procedure Assign(Source: TPersistent); override; // @004BAE40
    function Add(const Item: TAffineVector): Integer; overload; // @004BAE88
    procedure Add(const I1, I2, I3: TAffineVector); overload; // @004BAEC8
    function Add(const TexPoint: TTexPoint): Integer; overload; // @004BAF54
    function Add(Value, Value2, Value3: Single): Integer; overload; // @004BAF7C
    function Addnc(Index, Index2, Index3: Integer): Integer; overload;
    function Addnc(AValue: PIntegerVector; Index: Integer): Integer; overload;
    procedure Add(AList: TAffineVectorList); overload; // @004BAFC4
    function Get(Index: Integer): TAffineVector; // @004BB010
    procedure Insert(Index: Integer; const Item: TAffineVector); // @004BB030
    function IndexOf(const Item: TAffineVector): Integer; // @004BB098
    function FindOrAdd(const Item: TAffineVector): Integer;
    procedure Put(Index: Integer; const Item: TAffineVector); // @004BB0FC
    procedure SetCapacity(NewCapacity: Integer); override; // @004BB11C
    procedure Push(const Val: TAffineVector); // @004BB130
    function Pop: TAffineVector; // @004BB138
    procedure Translate(const Delta: TAffineVector); override; // @004BB178
    procedure TranslateItem(Index: Integer; const Delta: TAffineVector); // @004BB188
    procedure TranslateItems(Index: Integer; const V: TAffineVector; Index2: Integer);
    procedure CombineItem(Index: Integer; const V: TAffineVector; Value: Single); // @004BB19C
    procedure TransformAsPoints(const AValue: TMatrix); // @004BB1B8
    procedure TransformAsVectors(const AValue: TMatrix); overload; // @004BB20C
    procedure TransformAsVectors(const AValue: TAffineMatrix); overload; // @004BB230
    procedure Normalize; override; // @004BB284
    procedure NormalizeNan; // @004BB290
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); override; // @004BB2EC
    procedure Scale(var Value: Single); overload; // @004BB34C
    class procedure Scale(const V: TAffineVector); overload; // @004BB378
    property Items[Index: Integer]: TAffineVector read Get write Put; default;
    property List: PAffineVectorArray read FList write FList;
  end;

  { InstanceSize 40 }
  TVectorList = class(TBaseVectorList)
  public
    FList: PVectorArray; // +24
    constructor Create; override; // @004BB378
    procedure Assign(Source: TPersistent); override; // @004BB3BC
    function Add(const Item: TVector): Integer; overload; // @004BB400
    function Add(const Item: TAffineVector; Value: Single): Integer; overload; // @004BB438
    function Add(Value, Value2, Value3, Value4: Single): Integer; overload; // @004BB464
    function AddVector(const V: TAffineVector): Integer;
    function AddPoint(const Item: TAffineVector): Integer; overload; // @004BB494
    function AddPoint(X, Y, Z: Single): Integer; overload;
    function Get(Index: Integer): TVector; // @004BB4E4
    procedure Insert(Index: Integer; const V: TVector);
    procedure Put(Index: Integer; const Item: TVector); // @004BB4FC
    procedure SetCapacity(NewCapacity: Integer); override; // @004BB514
    procedure Push(const Val: TVector); // @004BB528
    function Pop: TVector; // @004BB530
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); overload; override; // @004BB568
    function FindOrAdd(const V: TVector): Integer;
    function FindOrAddPoint(const V: TAffineVector): Integer;
    property Items[Index: Integer]: TVector read Get write Put; default;
    property List: PVectorArray read FList write FList;
  end;

  { InstanceSize 40 }
  TMatrixList = class(TBaseVectorList)
  public
    FList: PMatrixArray; // +24
    constructor Create; override; // @004BB5C8
    procedure Assign(Source: TPersistent); override; // @004BB60C
    function Add(const AValue: TMatrix): Integer; // @004BB650
    function Get(Index: Integer): TMatrix; // @004BB68C
    procedure Insert(Index: Integer; const AValue: TMatrix);
    procedure Put(Index: Integer; const AValue: TMatrix);
    procedure Push(const AValue: TMatrix);
    function Pop: TMatrix;
    procedure SetCapacity(NewCapacity: Integer); override; // @004BB6A8
    property Items[Index: Integer]: TMatrix read Get; default;
    property List: PMatrixArray read FList write FList;
  end;

  { InstanceSize 40 }
  TTexPointList = class(TBaseList)
  public
    FList: PTexPointArray; // +24
    constructor Create; override; // @004BB6BC
    procedure Assign(Source: TPersistent); override; // @004BB700
    function Add(Value, Value2: Single): Integer; // @004BB744
    function Addnc(Index, Index2: Integer): Integer; overload;
    function Addnc(AValue: PIntegerVector): Integer; overload;
    function Get(Index: Integer): TTexPoint;
    procedure Insert(Index: Integer; const AValue: TTexPoint);
    procedure Put(Index: Integer; const AValue: TTexPoint); // @004BB780
    procedure Push(const AValue: TTexPoint);
    function Pop: TTexPoint;
    procedure SetCapacity(NewCapacity: Integer); override; // @004BB794
    class procedure ScaleAndTranslate(const AValue, AValue2: TTexPoint; Index, Index2: Integer); // @004BB7A8 ?
    property List: PTexPointArray read FList write FList;
  end;

  { InstanceSize 40 }
  TIntegerList = class(TBaseList)
  public
    FList: PIntegerArray; // +24
    constructor Create; override; // @004BB7A8
    procedure Assign(Source: TPersistent); override; // @004BB7EC
    function Add(const Item: Integer): Integer; overload; // @004BB830
    function Addnc(Index: Integer): Integer;
    procedure Add(const I1, I2: Integer); overload; // @004BB85C
    procedure Add(const I1, I2, I3: Integer); overload; // @004BB894
    function Get(Index: Integer): Integer; // @004BB8DC
    procedure Insert(Index, Index2: Integer);
    procedure Remove(const Item: Integer); // @004BB8E4
    procedure Put(Index: Integer; const Item: Integer); // @004BB928
    procedure SetCapacity(NewCapacity: Integer); override; // @004BB930
    procedure Push(const Val: Integer); // @004BB944
    function Pop: Integer; // @004BB94C
    procedure AddSerie(Index, Index2, Index3: Integer);
    procedure AddIntegers(AValue: PInteger; Index: Integer); // @004BB96C ?
    function IndexOf(Item: Integer): Integer; // @004BB9D8
    function MinInteger: Integer;
    function MaxInteger: Integer;
    procedure Sort;
    class procedure SortAndRemoveDuplicates; // @004BB9E8
    function BinarySearch(Index: Integer): Integer; overload;
    function BinarySearch(Index: Integer; Value, Value2: Boolean): Integer; overload;
    function AddSorted(Index: Integer; Value: Boolean): Integer;
    procedure RemoveSorted(Index: Integer);
    procedure Offset(Index: Integer); overload;
    procedure Offset(Index, Index2, Index3: Integer); overload;
    property Items[Index: Integer]: Integer read Get write Put; default;
    property List: PIntegerArray read FList write FList;
  end;

  { InstanceSize 40 }
  TSingleList = class(TBaseList)
  public
    FList: PSingleArrayList; // +24
    constructor Create; override; // @004BB9E8
    procedure Assign(Source: TPersistent); override; // @004BBA2C
    function Add(const Item: Single): Integer; // @004BBA70
    function Get(Index: Integer): Single; // @004BBAA4
    procedure Insert(Index: Integer; Value: Single);
    procedure Put(Index: Integer; Value: Single);
    procedure SetCapacity(NewCapacity: Integer); override; // @004BBAB4
    procedure Push(Value: Single);
    function Pop: Single;
    class procedure AddSerie(Value, Value2: Single; Index: Integer); // @004BBAC8 ?
    procedure Offset(Value: Single); overload;
    procedure Offset(AValue: TSingleList); overload;
    procedure Scale(Value: Single);
    procedure Sqr;
    procedure Sqrt;
    function Sum: Single;
    property Items[Index: Integer]: Single read Get; default;
    property List: PSingleArrayList read FList write FList;
  end;

  { InstanceSize 40 }
  TByteList = class(TBaseList)
  public
    FList: PByteArray; // +24
    constructor Create; override; // @004BBAC8
    procedure Assign(Source: TPersistent); override; // @004BBB0C
    function Add(const Item: Byte): Integer; // @004BBB4C
    function Get(Index: Integer): Byte;
    procedure Insert(Index: Integer; AValue: Byte);
    procedure Put(Index: Integer; const Item: Byte); // @004BBB78
    procedure SetCapacity(NewCapacity: Integer); override; // @004BBB80
    property List: PByteArray read FList write FList;
  end;

  { InstanceSize 40 }
  TQuaternionList = class(TBaseVectorList)
  public
    FList: PQuaternionArray; // +24
    constructor Create; override; // @004BBB94
    procedure Assign(Source: TPersistent); override; // @004BBBD8
    function Add(const Item: TQuaternion): Integer; overload; // @004BBC1C
    function Add(Value, Value2, Value3, Value4: Single): Integer; overload; // @004BBC54
    function Get(Index: Integer): TQuaternion; // @004BBC94
    procedure Insert(Index: Integer; const AValue: TQuaternion);
    procedure Put(Index: Integer; const Item: TQuaternion); // @004BBCAC
    procedure SetCapacity(NewCapacity: Integer); override; // @004BBCC4
    procedure Push(const AValue: TQuaternion);
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); overload; override; // @004BBCD8
    function IndexOf(const AValue: TQuaternion): Integer;
    function FindOrAdd(const AValue: TQuaternion): Integer;
    procedure Combine(const List2: TBaseVectorList; Factor: Single); override; // @004BBDB4
    property Items[Index: Integer]: TQuaternion read Get write Put; default;
    property List: PQuaternionArray read FList write FList;
  end;

  { InstanceSize 40 }
  TPtrList = class(TBaseList)
  public
    FList: PPointerList; // +24
    constructor Create; override; // @004BBE18
    procedure Assign(Source: TPersistent); override; // @004BBE5C
    function Add(P: Pointer): Integer; overload;
    function Addnc(P: Pointer): Integer;
    procedure Add(AValue: TPtrList); overload;
    function Get(Index: Integer): Pointer;
    procedure Insert(Index: Integer; P: Pointer);
    procedure Remove(P: Pointer);
    procedure Put(Index: Integer; P: Pointer);
    procedure SetCapacity(NewCapacity: Integer); override; // @004BBEA0
    procedure Push(P: Pointer);
    function Pop: Pointer;
    procedure AddPointers(AValue: PPointer; Index: Integer); overload;
    procedure AddPointers(AValue: TPtrList); overload;
    procedure AddPointers(const AValue: array of Pointer); overload;
    function IndexOf(P: Pointer): Integer;
    property List: PPointerList read FList write FList;
  end;

procedure QuickSortLists(StartIndex, EndIndex: Integer; RefList: TSingleList; ObjList: TList); // @004BA3F4
procedure FastQuickSortLists(StartIndex, EndIndex: Integer; RefList: TSingleList; ObjList: TPersistentObjectList); overload; // @004BA4CC
procedure FastQuickSortLists(StartIndex, EndIndex: Integer; RefList: TIntegerList; ObjList: TPersistentObjectList); overload; // @004BA5C0
procedure IntegerQuickSort(AValue: PIntegerVector; Index, Index2: Integer); // @004BA6B4
function IntegerSearch(Item: Integer; List: PIntegerVector; Count: Integer): Integer; // @004BB9BC

implementation

destructor TBaseList.Destroy; {@004BA6FC}
begin
end;

procedure TBaseList.Assign(Source: TPersistent); {@004BA744}
begin
end;

procedure TBaseList.WriteToFiler(Writer: TVirtualWriter); {@004BA784}
begin
end;

procedure TBaseList.ReadFromFiler(Reader: TVirtualReader); {@004BA7CC}
begin
end;

procedure TBaseList.SetCount(Val: Integer); {@004BA82C}
begin
end;

procedure TBaseList.SetCapacity(NewCapacity: Integer); {@004BA874}
begin
end;

procedure TBaseList.AddNulls(NbVals: Cardinal); {@004BA8A4}
begin
end;

procedure TBaseList.InsertNulls(Index: Integer; AValue: Cardinal);
begin
end;

procedure TBaseList.AdjustCapacityToAtLeast(const Size: Integer); {@004BA8E8}
begin
end;

function TBaseList.DataSize: Integer; {@004BA8F4}
begin
end;

function TBaseList.BufferItem: PByteArray; {@004BA900}
begin
end;

function TBaseList.GetResetsMemory: Boolean;
begin
end;

procedure TBaseList.SetResetsMemory(const Val: Boolean); {@004BA91C}
begin
end;

procedure TBaseList.UseMemory(P: Pointer; Index: Integer);
begin
end;

procedure TBaseList.Flush; {@004BA930}
begin
end;

procedure TBaseList.Clear; {@004BA93C}
begin
end;

procedure TBaseList.Delete(Index: Integer); {@004BA960}
begin
end;

procedure TBaseList.DeleteItems(Index: Integer; NbVals: Cardinal); {@004BA9A0}
begin
end;

procedure TBaseList.Exchange(Index1, Index2: Integer); {@004BA9E8}
begin
end;

procedure TBaseList.Move(Index, Index2: Integer);
begin
end;

procedure TBaseList.Reverse; {@004BAA64}
begin
end;

constructor TBaseList.Create; {@004BA6B4}
begin
end;

procedure TBaseVectorList.WriteToFiler(Writer: TVirtualWriter); {@004BAA88}
begin
end;

procedure TBaseVectorList.ReadFromFiler(Reader: TVirtualReader); {@004BAAA0}
begin
end;

procedure TBaseVectorList.GetExtents(var Min, Max: TAffineVector); {@004BAAC8}
begin
end;

function TBaseVectorList.Sum: TAffineVector; {@004BAB80}
begin
end;

procedure TBaseVectorList.Normalize; {@004BABC4}
begin
end;

function TBaseVectorList.MaxSpacing(List2: TBaseVectorList): Single; {@004BABEC}
begin
end;

procedure TBaseVectorList.Translate(const Delta: TAffineVector); {@004BAC48}
begin
end;

procedure TBaseVectorList.Translate(const Delta: TBaseVectorList); {@004BAC74}
begin
end;

procedure TBaseVectorList.TranslateInv(const Delta: TBaseVectorList); {@004BACAC}
begin
end;

procedure TBaseVectorList.AngleLerp(L1, L2: TBaseVectorList; Value: Single); {@004BACE4}
begin
end;

procedure TBaseVectorList.AngleCombine(AValue: TBaseVectorList; Value: Single);
begin
end;

procedure TBaseVectorList.Combine(const List2: TBaseVectorList; Factor: Single); {@004BADB0}
begin
end;

function TBaseVectorList.GetItemAddress(Index: Integer): PFloatVector; {@004BADF0}
begin
end;

constructor TAffineVectorList.Create; {@004BADFC}
begin
end;

procedure TAffineVectorList.Assign(Source: TPersistent); {@004BAE40}
begin
end;

function TAffineVectorList.Add(const Item: TAffineVector): Integer; {@004BAE88}
begin
end;

procedure TAffineVectorList.Add(const I1, I2, I3: TAffineVector); {@004BAEC8}
begin
end;

function TAffineVectorList.Add(const TexPoint: TTexPoint): Integer; {@004BAF54}
begin
end;

function TAffineVectorList.Add(Value, Value2, Value3: Single): Integer; {@004BAF7C}
begin
end;

function TAffineVectorList.Addnc(Index, Index2, Index3: Integer): Integer;
begin
end;

function TAffineVectorList.Addnc(AValue: PIntegerVector; Index: Integer): Integer;
begin
end;

procedure TAffineVectorList.Add(AList: TAffineVectorList); {@004BAFC4}
begin
end;

function TAffineVectorList.Get(Index: Integer): TAffineVector; {@004BB010}
begin
end;

procedure TAffineVectorList.Insert(Index: Integer; const Item: TAffineVector); {@004BB030}
begin
end;

function TAffineVectorList.IndexOf(const Item: TAffineVector): Integer; {@004BB098}
begin
end;

function TAffineVectorList.FindOrAdd(const Item: TAffineVector): Integer;
begin
  Result := IndexOf(Item);
  if Result < 0 then
    Result := Add(Item);
end;

procedure TAffineVectorList.Put(Index: Integer; const Item: TAffineVector); {@004BB0FC}
begin
end;

procedure TAffineVectorList.SetCapacity(NewCapacity: Integer); {@004BB11C}
begin
end;

procedure TAffineVectorList.Push(const Val: TAffineVector); {@004BB130}
begin
end;

function TAffineVectorList.Pop: TAffineVector; {@004BB138}
begin
end;

procedure TAffineVectorList.Translate(const Delta: TAffineVector); {@004BB178}
begin
end;

procedure TAffineVectorList.TranslateItem(Index: Integer; const Delta: TAffineVector); {@004BB188}
begin
end;

procedure TAffineVectorList.TranslateItems(Index: Integer; const V: TAffineVector; Index2: Integer);
begin
end;

procedure TAffineVectorList.CombineItem(Index: Integer; const V: TAffineVector; Value: Single); {@004BB19C}
begin
end;

procedure TAffineVectorList.TransformAsPoints(const AValue: TMatrix); {@004BB1B8}
begin
end;

procedure TAffineVectorList.TransformAsVectors(const AValue: TMatrix); {@004BB20C}
begin
end;

procedure TAffineVectorList.TransformAsVectors(const AValue: TAffineMatrix); {@004BB230}
begin
end;

procedure TAffineVectorList.Normalize; {@004BB284}
begin
end;

procedure TAffineVectorList.NormalizeNan; {@004BB290}
begin
end;

procedure TAffineVectorList.Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); {@004BB2EC}
begin
end;

procedure TAffineVectorList.Scale(var Value: Single); {@004BB34C}
begin
end;

class procedure TAffineVectorList.Scale(const V: TAffineVector); {@004BB378}
begin
end;

constructor TVectorList.Create; {@004BB378}
begin
end;

procedure TVectorList.Assign(Source: TPersistent); {@004BB3BC}
begin
end;

function TVectorList.Add(const Item: TVector): Integer; {@004BB400}
begin
end;

function TVectorList.Add(const Item: TAffineVector; Value: Single): Integer; {@004BB438}
begin
end;

function TVectorList.Add(Value, Value2, Value3, Value4: Single): Integer; {@004BB464}
begin
end;

function TVectorList.AddVector(const V: TAffineVector): Integer;
begin
end;

function TVectorList.AddPoint(const Item: TAffineVector): Integer; {@004BB494}
begin
end;

function TVectorList.AddPoint(X, Y, Z: Single): Integer;
begin
  Result := Add(PointMake(X, Y, Z));
end;

function TVectorList.Get(Index: Integer): TVector; {@004BB4E4}
begin
end;

procedure TVectorList.Insert(Index: Integer; const V: TVector);
begin
end;

procedure TVectorList.Put(Index: Integer; const Item: TVector); {@004BB4FC}
begin
end;

procedure TVectorList.SetCapacity(NewCapacity: Integer); {@004BB514}
begin
end;

procedure TVectorList.Push(const Val: TVector); {@004BB528}
begin
end;

function TVectorList.Pop: TVector; {@004BB530}
begin
end;

procedure TVectorList.Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); {@004BB568}
begin
end;

function TVectorList.FindOrAdd(const V: TVector): Integer;
begin
end;

function TVectorList.FindOrAddPoint(const V: TAffineVector): Integer;
begin
end;

constructor TMatrixList.Create; {@004BB5C8}
begin
end;

procedure TMatrixList.Assign(Source: TPersistent); {@004BB60C}
begin
end;

function TMatrixList.Add(const AValue: TMatrix): Integer; {@004BB650}
begin
end;

function TMatrixList.Get(Index: Integer): TMatrix; {@004BB68C}
begin
end;

procedure TMatrixList.Insert(Index: Integer; const AValue: TMatrix);
begin
end;

procedure TMatrixList.Put(Index: Integer; const AValue: TMatrix);
begin
end;

procedure TMatrixList.Push(const AValue: TMatrix);
begin
end;

function TMatrixList.Pop: TMatrix;
begin
end;

procedure TMatrixList.SetCapacity(NewCapacity: Integer); {@004BB6A8}
begin
end;

constructor TTexPointList.Create; {@004BB6BC}
begin
end;

procedure TTexPointList.Assign(Source: TPersistent); {@004BB700}
begin
end;

function TTexPointList.Add(Value, Value2: Single): Integer; {@004BB744}
begin
end;

function TTexPointList.Addnc(Index, Index2: Integer): Integer;
begin
end;

function TTexPointList.Addnc(AValue: PIntegerVector): Integer;
begin
end;

function TTexPointList.Get(Index: Integer): TTexPoint;
begin
end;

procedure TTexPointList.Insert(Index: Integer; const AValue: TTexPoint);
begin
end;

procedure TTexPointList.Put(Index: Integer; const AValue: TTexPoint); {@004BB780}
begin
end;

procedure TTexPointList.Push(const AValue: TTexPoint);
begin
end;

function TTexPointList.Pop: TTexPoint;
begin
end;

procedure TTexPointList.SetCapacity(NewCapacity: Integer); {@004BB794}
begin
end;

class procedure TTexPointList.ScaleAndTranslate(const AValue, AValue2: TTexPoint; Index, Index2: Integer); {@004BB7A8}
begin
end;

constructor TIntegerList.Create; {@004BB7A8}
begin
end;

procedure TIntegerList.Assign(Source: TPersistent); {@004BB7EC}
begin
end;

function TIntegerList.Add(const Item: Integer): Integer; {@004BB830}
begin
end;

function TIntegerList.Addnc(Index: Integer): Integer;
begin
end;

procedure TIntegerList.Add(const I1, I2: Integer); {@004BB85C}
begin
end;

procedure TIntegerList.Add(const I1, I2, I3: Integer); {@004BB894}
begin
end;

function TIntegerList.Get(Index: Integer): Integer; {@004BB8DC}
begin
end;

procedure TIntegerList.Insert(Index, Index2: Integer);
begin
end;

procedure TIntegerList.Remove(const Item: Integer); {@004BB8E4}
begin
end;

procedure TIntegerList.Put(Index: Integer; const Item: Integer); {@004BB928}
begin
end;

procedure TIntegerList.SetCapacity(NewCapacity: Integer); {@004BB930}
begin
end;

procedure TIntegerList.Push(const Val: Integer); {@004BB944}
begin
end;

function TIntegerList.Pop: Integer; {@004BB94C}
begin
end;

procedure TIntegerList.AddSerie(Index, Index2, Index3: Integer);
begin
end;

procedure TIntegerList.AddIntegers(AValue: PInteger; Index: Integer); {@004BB96C}
begin
end;

function TIntegerList.IndexOf(Item: Integer): Integer; {@004BB9D8}
begin
end;

function TIntegerList.MinInteger: Integer;
begin
end;

function TIntegerList.MaxInteger: Integer;
begin
end;

procedure TIntegerList.Sort;
begin
end;

class procedure TIntegerList.SortAndRemoveDuplicates; {@004BB9E8}
begin
end;

function TIntegerList.BinarySearch(Index: Integer): Integer;
begin
end;

function TIntegerList.BinarySearch(Index: Integer; Value, Value2: Boolean): Integer;
begin
end;

function TIntegerList.AddSorted(Index: Integer; Value: Boolean): Integer;
begin
end;

procedure TIntegerList.RemoveSorted(Index: Integer);
begin
end;

procedure TIntegerList.Offset(Index: Integer);
begin
end;

procedure TIntegerList.Offset(Index, Index2, Index3: Integer);
begin
end;

constructor TSingleList.Create; {@004BB9E8}
begin
end;

procedure TSingleList.Assign(Source: TPersistent); {@004BBA2C}
begin
end;

function TSingleList.Add(const Item: Single): Integer; {@004BBA70}
begin
end;

function TSingleList.Get(Index: Integer): Single; {@004BBAA4}
begin
end;

procedure TSingleList.Insert(Index: Integer; Value: Single);
begin
end;

procedure TSingleList.Put(Index: Integer; Value: Single);
begin
end;

procedure TSingleList.SetCapacity(NewCapacity: Integer); {@004BBAB4}
begin
end;

procedure TSingleList.Push(Value: Single);
begin
end;

function TSingleList.Pop: Single;
begin
end;

class procedure TSingleList.AddSerie(Value, Value2: Single; Index: Integer); {@004BBAC8}
begin
end;

procedure TSingleList.Offset(Value: Single);
begin
end;

procedure TSingleList.Offset(AValue: TSingleList);
begin
end;

procedure TSingleList.Scale(Value: Single);
begin
end;

procedure TSingleList.Sqr;
begin
end;

procedure TSingleList.Sqrt;
begin
end;

function TSingleList.Sum: Single;
begin
end;

constructor TByteList.Create; {@004BBAC8}
begin
end;

procedure TByteList.Assign(Source: TPersistent); {@004BBB0C}
begin
end;

function TByteList.Add(const Item: Byte): Integer; {@004BBB4C}
begin
end;

function TByteList.Get(Index: Integer): Byte;
begin
end;

procedure TByteList.Insert(Index: Integer; AValue: Byte);
begin
end;

procedure TByteList.Put(Index: Integer; const Item: Byte); {@004BBB78}
begin
end;

procedure TByteList.SetCapacity(NewCapacity: Integer); {@004BBB80}
begin
end;

constructor TQuaternionList.Create; {@004BBB94}
begin
end;

procedure TQuaternionList.Assign(Source: TPersistent); {@004BBBD8}
begin
end;

function TQuaternionList.Add(const Item: TQuaternion): Integer; {@004BBC1C}
begin
end;

function TQuaternionList.Add(Value, Value2, Value3, Value4: Single): Integer; {@004BBC54}
begin
end;

function TQuaternionList.Get(Index: Integer): TQuaternion; {@004BBC94}
begin
end;

procedure TQuaternionList.Insert(Index: Integer; const AValue: TQuaternion);
begin
end;

procedure TQuaternionList.Put(Index: Integer; const Item: TQuaternion); {@004BBCAC}
begin
end;

procedure TQuaternionList.SetCapacity(NewCapacity: Integer); {@004BBCC4}
begin
end;

procedure TQuaternionList.Push(const AValue: TQuaternion);
begin
end;

procedure TQuaternionList.Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); {@004BBCD8}
begin
end;

function TQuaternionList.IndexOf(const AValue: TQuaternion): Integer;
begin
end;

function TQuaternionList.FindOrAdd(const AValue: TQuaternion): Integer;
begin
end;

procedure TQuaternionList.Combine(const List2: TBaseVectorList; Factor: Single); {@004BBDB4}
begin
end;

constructor TPtrList.Create; {@004BBE18}
begin
end;

procedure TPtrList.Assign(Source: TPersistent); {@004BBE5C}
begin
end;

function TPtrList.Add(P: Pointer): Integer;
begin
end;

function TPtrList.Addnc(P: Pointer): Integer;
begin
end;

procedure TPtrList.Add(AValue: TPtrList);
begin
end;

function TPtrList.Get(Index: Integer): Pointer;
begin
end;

procedure TPtrList.Insert(Index: Integer; P: Pointer);
begin
end;

procedure TPtrList.Remove(P: Pointer);
begin
end;

procedure TPtrList.Put(Index: Integer; P: Pointer);
begin
end;

procedure TPtrList.SetCapacity(NewCapacity: Integer); {@004BBEA0}
begin
end;

procedure TPtrList.Push(P: Pointer);
begin
end;

function TPtrList.Pop: Pointer;
begin
end;

procedure TPtrList.AddPointers(AValue: PPointer; Index: Integer);
begin
end;

procedure TPtrList.AddPointers(AValue: TPtrList);
begin
end;

procedure TPtrList.AddPointers(const AValue: array of Pointer);
begin
end;

function TPtrList.IndexOf(P: Pointer): Integer;
begin
end;

procedure QuickSortLists(StartIndex, EndIndex: Integer; RefList: TSingleList; ObjList: TList); {@004BA3F4}
begin
end;

procedure FastQuickSortLists(StartIndex, EndIndex: Integer; RefList: TSingleList; ObjList: TPersistentObjectList); {@004BA4CC}
begin
end;

procedure FastQuickSortLists(StartIndex, EndIndex: Integer; RefList: TIntegerList; ObjList: TPersistentObjectList); {@004BA5C0}
begin
end;

procedure IntegerQuickSort(AValue: PIntegerVector; Index, Index2: Integer); {@004BA6B4}
begin
end;

function IntegerSearch(Item: Integer; List: PIntegerVector; Count: Integer): Integer; {@004BB9BC}
begin
end;

end.
