unit OSWVectorLists;

// List implementations derived from GLScene VectorLists.pas (Mozilla Public License).
interface
uses OSWPersistentClasses, OSWGeometry, Classes, OSWVectorTypes, SysUtils;
type
  TBaseListOption = (bloExternalMemory, bloSetCountResetsMemory); // @size $01
  TBaseListOptions = set of TBaseListOption; // @size $01
  TListBytes = array[0..2147483646] of Byte;
  PByteArray = ^TListBytes;
  PListBytes = PByteArray;
  PListIntegers = OSWGeometry.PIntegerVector;
  PListMatrices = OSWGeometry.PMatrixArray;
  PListTexPoints = OSWGeometry.PTexPointArray;
  PListQuaternions = OSWGeometry.PQuaternionArray;

  TBaseList = class(TPersistentObject) // @size $24
  public
    Count: Integer; // @offset $08
    FCapacity: Integer; // @offset $0C
    FGrowthDelta: Integer; // @offset $10
    FBufferItem: PListBytes; // @offset $14
    FOptions: TBaseListOptions; // @offset $18
    ReleaseOnClear: Boolean; // @offset $19
    FBaseList: PListBytes; // @offset $1C
    FItemSize: Integer; // @offset $20
    constructor Create; override; // @addr $4A943C @slot $0C
    destructor Destroy; override; // @addr $4A9484
    procedure Clear; // @addr $4A96C4
    procedure Delete(Index: Integer); // @addr $4A96E8
    procedure DeleteItems(Index: Integer; Amount: Cardinal); // @addr $4A9728
    procedure Exchange(Index1, Index2: Integer); // @addr $4A9770
    procedure SetCount(Value: Integer); // @addr $4A95B4
    procedure AddNulls(Amount: Cardinal); // @addr $4A962C
    procedure AdjustCapacityToAtLeast(Required: Integer); // @addr $4A9670
    procedure Assign(Src: TPersistent); override; // @addr $4A94CC @slot $08
    procedure SetCapacity(NewCapacity: Integer); virtual; // @addr $4A95FC @slot $40
    function DataSize: Integer; // @addr $4A967C
    function BufferItem: PListBytes; // @addr $4A9688
    procedure SetResetsMemory(const Val: Boolean); // @addr $4A96A4
    procedure Flush; // @addr $4A96B8
    procedure Reverse; // @addr $4A97EC
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $4A950C @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4A9554 @slot $24
    procedure InsertNulls(index : Integer; nbVals : Cardinal); // @unbound
    function GetResetsMemory: Boolean; // @unbound
    procedure UseMemory(rangeStart : Pointer; rangeCapacity : Integer); // @unbound
    procedure Move(curIndex, newIndex : Integer); // @unbound
    {$IFDEF FPC}
    procedure Grow;
    procedure GrowCapacity(MinRequired: Integer);
    {$ENDIF}
  end;

  TBaseVectorList = class(TBaseList) // @size $24
  public
    function GetItemAddress(Index: Integer): PFloatVector; // @addr $4A9B78
    procedure WriteToFiler(Writer: TVirtualWriter); override; // @addr $4A9810 @slot $20
    procedure ReadFromFiler(Reader: TVirtualReader); override; // @addr $4A9828 @slot $24
    procedure GetExtents(var Min, Max: TAffineVector); virtual; // @addr $4A9850 @slot $44
    function Sum: TAffineVector; virtual; // @addr $4A9908 @slot $48 @ida "void __usercall $name(TBaseVectorList *Self@<eax>, TAffineVector *Result@<edx>);"
    procedure Normalize; virtual; // @addr $4A994C @slot $4C
    function MaxSpacing(List2: TBaseVectorList): Single; virtual; // @addr $4A9974 @slot $50
    procedure Translate(const Delta: TAffineVector); overload; virtual; // @addr $4A99D0 @slot $54 @identity TranslateAll
    procedure Translate(const Delta: TBaseVectorList); overload; virtual; // @addr $4A99FC @slot $58 @identity TranslateList
    procedure TranslateInv(const Delta: TBaseVectorList); virtual; // @addr $4A9A34 @slot $5C
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); virtual; abstract; // @slot $60
    procedure AngleLerp(const List1, List2: TBaseVectorList; LerpFactor: Single); virtual; // @addr $4A9A6C @slot $64
    procedure Combine(const List2: TBaseVectorList; Factor: Single); virtual; // @addr $4A9B38 @slot $68
    procedure AngleCombine(const Other: TBaseVectorList; Intensity: Single); // @unbound
  end;

  TAffineVectorList = class(TBaseVectorList) // @size $28
  private
    FList: PAffineVectorArray; // @offset $24
  public
    function Get(Index: Integer): TVector3f; // @addr $4A9D98 @ida "void __usercall $name(TAffineVectorList *Self@<eax>, int Index@<edx>, TVector3f *Result@<ecx>);"
    procedure Put(Index: Integer; const Value: TAffineVector); // @addr $4A9E64
    procedure SetCapacity(NewCapacity: Integer); override; // @addr $4A9E84 @slot $40
    constructor Create; override; // @addr $4A9B84 @slot $0C
    procedure Assign(Src: TPersistent); override; // @addr $4A9BC8 @slot $08
    function Add(const Value: TVector3f): Integer; overload; // @addr $4A9C10
    function Add(const Value: TVector): Integer; overload; // @unbound
    procedure Add(const First, Second: TAffineVector); overload; // @unbound
    procedure Add(const A, B, C: TVector3f); overload; // @addr $4A9C50 @identity AddTriangle
    function Add(const Value: TVector2f): Integer; overload; // @unbound
    function Add(const Value: TTexPoint): Integer; overload; // @addr $4A9CDC @identity AddTexPoint
    function Add(X, Y: Single): Integer; overload; // @unbound
    function Add(X, Y, Z: Single): Integer; overload; // @addr $4A9D04 @identity AddComponents
    function Add(X, Y, Z: Integer): Integer; overload; // @unbound
    function AddNC(X, Y, Z: Integer): Integer; overload; // @unbound
    procedure Add(Vectors: TAffineVectorList); overload; // @addr $4A9D4C @identity Append
    procedure Push(const Value: TAffineVector); // @addr $4A9E98
    function Pop: TAffineVector; // @addr $4A9EA0 @ida "void __usercall $name(TAffineVectorList *Self@<eax>, TAffineVector *Result@<edx>);"
    procedure Insert(Index: Integer; const Value: TAffineVector); // @addr $4A9DB8
    function IndexOf(const Value: TVector3f): Integer; // @addr $4A9E20
    function FindOrAdd(const Value: TAffineVector): Integer; // @unbound
    property Items[Index: Integer]: TVector3f read Get write Put; default;
    property Data: PAffineVectorArray read FList;
    procedure Translate(const Delta: TAffineVector); overload; override; // @addr $4A9EE0 @slot $54 @identity TranslateAll
    procedure Translate(const Delta: TAffineVector; Base, Amount: Integer); overload; // @unbound
    procedure TranslateItem(Index: Integer; const Delta: TAffineVector); // @addr $4A9EF0
    procedure TranslateItems(Index: Integer; const Delta: TAffineVector; Amount: Integer); // @unbound
    procedure CombineItem(Index: Integer; const Vector: TAffineVector; const Factor: Single); // @addr $4A9F04
    procedure TransformAsPoints(const M: TMatrix); // @addr $4A9F20
    procedure TransformAsVectors(const M: TMatrix); overload; // @addr $4A9F74
    procedure TransformAsVectors(const M: TAffineMatrix); overload; // @addr $4A9F98 @identity TransformAsAffineVectors
    procedure Normalize; override; // @addr $4A9FEC @slot $4C
    procedure NormalizeNaN; // @addr $4A9FF8
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); override; // @addr $4AA054 @slot $60
    procedure Scale(const Factors: TAffineVector); overload; // @addr $4AA0B4
    procedure Scale(factor : Single); overload; // @unbound
    function Add(const XY: PIntegerVector; const Z: Integer): Integer; overload; // @unbound
    function AddNC(const XY: PIntegerVector; const Z: Integer): Integer; overload; // @unbound
  end;

  TVectorList = class(TBaseVectorList) // @size $28
  public
    FData: PVectorArray; // @offset $24
    function Add(const Value: TVector): Integer; overload; // @addr $4AA168
    function Add(const Value: TAffineVector; W: Single): Integer; overload; // @addr $4AA1A0 @identity AddAffine
    function AddPoint(const Value: TAffineVector): Integer; overload; // @addr $4AA1FC
    function Add(X, Y, Z, W: Single): Integer; overload; // @addr $4AA1CC @identity AddComponents
    function Get(Index: Integer): TVector; // @addr $4AA220 @ida "void __usercall $name(TVectorList *Self@<eax>, int Index@<edx>, float *Result@<ecx>);"
    constructor Create; override; // @addr $4AA0E0 @slot $0C
    procedure Assign(Src: TPersistent); override; // @addr $4AA124 @slot $08
    procedure SetCapacity(NewCapacity: Integer); override; // @addr $4AA250 @slot $40
    procedure Put(Index: Integer; const Value: TVector); // @addr $4AA238
    procedure Push(const Value: TVector); // @addr $4AA264
    function Pop: TVector; // @addr $4AA26C @ida "void __usercall $name(TVectorList *Self@<eax>, TVector *Result@<edx>);"
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); override; // @addr $4AA2A4 @slot $60
    property Data: PVectorArray read FData;
    procedure Add(const i1, i2, i3 : TAffineVector; w : Single); overload; // @unbound
    function AddVector(const item : TAffineVector): Integer; // @unbound
    function AddPoint(const x, y : Single; const z : Single = 0): Integer; overload; // @unbound
    procedure Insert(Index: Integer; const Item: TVector); // @unbound
    function IndexOf(const item : TVector): Integer; // @unbound
    function FindOrAdd(const item : TVector): Integer; // @unbound
    function FindOrAddPoint(const item : TAffineVector): Integer; // @unbound
  end;

  TMatrixList = class(TBaseVectorList) // @size $28
  public
    FData: PListMatrices; // @offset $24
    function Add(const Value: TMatrix): Integer; // @addr $4AA38C
    function Get(Index: Integer): TMatrix; // @addr $4AA3C8 @ida "void __usercall $name(void *Self@<eax>, int Index@<edx>, float *Result@<ecx>);"
    constructor Create; override; // @addr $4AA304 @slot $0C
    procedure Assign(Src: TPersistent); override; // @addr $4AA348 @slot $08
    procedure SetCapacity(NewCapacity: Integer); override; // @addr $4AA3E4 @slot $40
    procedure Insert(Index: Integer; const Value: TMatrix); // @unbound
    procedure Put(Index: Integer; const Value: TMatrix); // @unbound
    procedure Push(const Value: TMatrix); // @unbound
    function Pop: TMatrix; // @unbound
  end;

  TIntVectorList = class(TBaseVectorList) // @size $28
  public
    FList: PIntVectorArray; // @offset $24
    constructor Create; override; // @unbound @slot $0C
    procedure Assign(Src: TPersistent); override; // @unbound @slot $08
    procedure SetCapacity(NewCapacity: Integer); override; // @unbound @slot $40
    function Add(const Value: TVector4i): Integer; overload; // @unbound
    function Add(X, Y, Z, W: Integer): Integer; overload; // @unbound
    function Get(Index: Integer): TVector4i; // @unbound
    procedure Insert(Index: Integer; const Value: TVector4i); // @unbound
    procedure Put(Index: Integer; const Value: TVector4i); // @unbound
    procedure Push(const Value: TVector4i); // @unbound
    function Pop: TVector4i; // @unbound
    function IndexOf(const Value: TVector4i): Integer; // @unbound
    function FindOrAdd(const Value: TVector4i): Integer; // @unbound
  end;

  TTexPointList = class(TBaseList) // @size $28
  public
    FList: PListTexPoints; // @offset $24
    constructor Create; override; // @addr $4AA3F8 @slot $0C
    procedure Assign(Src: TPersistent); override; // @addr $4AA43C @slot $08
    procedure SetCapacity(NewCapacity: Integer); override; // @addr $4AA4D0 @slot $40
    function Add(CoordS, CoordT: Single): Integer; overload; // @addr $4AA480
    function Get(Index: Integer): TTexPoint; // @addr $4AA4BC @ida "void __usercall $name(TTexPointList *Self@<eax>, int Index@<edx>, TTexPoint *Result@<ecx>);"
    function Add(const item : TTexPoint): Integer; overload; // @unbound
    function Add(const item : TVector2f): Integer; overload; // @unbound
    function Add(const texS, texT : Integer): Integer; overload; // @unbound
    function AddNC(const texS, texT : Integer): Integer; overload; // @unbound
    function Add(const texST : PIntegerVector): Integer; overload; // @unbound
    function AddNC(const texST : PIntegerVector): Integer; overload; // @unbound
    procedure Insert(Index: Integer; const Item: TTexPoint); // @unbound
    procedure Put(Index: Integer; const Item: TTexPoint); // @unbound
    procedure Push(const val : TTexPoint); // @unbound
    function Pop: TTexPoint; // @unbound
    procedure Translate(const delta : TTexPoint); // @unbound
    procedure ScaleAndTranslate(const scale, delta : TTexPoint); overload; // @unbound
    procedure ScaleAndTranslate(const scale, delta : TTexPoint;
                                          base, nb : Integer); overload; // @unbound
  end;

  TIntegerList = class(TBaseList) // @size $28
  public
    Data: PListIntegers; // @offset $24
    constructor Create; override; // @addr $4AA4E4 @slot $0C
    function IndexOf(Value: Integer): Integer; // @addr $4AA714
    procedure AddIntegers(const First: PInteger; N: Integer); overload; // @unbound @identity AddIntegerBuffer
    procedure AddIntegers(const Values: array of Integer); overload; // @unbound
    procedure AddIntegers(const Values: TIntegerList); overload; // @unbound @identity AddIntegerList
    procedure SortAndRemoveDuplicates; // @unbound
    function Add(Value: Integer): Integer; overload; // @addr $4AA56C
    procedure Add(A, B: Integer); overload; // @addr $4AA598 @identity AddPair
    procedure Add(A, B, C: Integer); overload; // @addr $4AA5D0 @identity AddTriple
    procedure Remove(Value: Integer); // @addr $4AA620
    procedure Assign(Src: TPersistent); override; // @addr $4AA528 @slot $08
    procedure SetCapacity(NewCapacity: Integer); override; // @addr $4AA66C @slot $40
    function Get(Index: Integer): Integer; // @addr $4AA618
    procedure Put(Index: Integer; Value: Integer); // @addr $4AA664
    property Items[Index: Integer]: Integer read Get write Put; default;
    procedure AddSerie(First, Delta, Amount: Integer); // @addr $4AA6A8
    procedure Push(Value: Integer); // @addr $4AA680
    function Pop: Integer; // @addr $4AA688
    function AddNC(const item : Integer): Integer; // @unbound
    procedure Add(const list : TIntegerList); overload; // @unbound
    procedure Insert(Index: Integer; const Item: Integer); // @unbound
    function MinInteger: Integer; // @unbound
    function MaxInteger: Integer; // @unbound
    procedure Sort; // @unbound
    function BinarySearch(const value : Integer): Integer; overload; // @unbound
    function BinarySearch(const value : Integer; returnBestFit : Boolean;
                                   var found : Boolean): Integer; overload; // @unbound
    function AddSorted(const value : Integer; const ignoreDuplicates : Boolean = False): Integer; // @unbound
    procedure RemoveSorted(const value : Integer); // @unbound
    procedure Offset(delta : Integer); overload; // @unbound
    procedure Offset(delta : Integer; const base, nb : Integer); overload; // @unbound
  end;

  TSingleArrayList = array[0..$07FFFFFF] of Single;
  PSingleArrayList = ^TSingleArrayList;
  PListSingles = PSingleArrayList;

  TSingleList = class(TBaseList) // @size $28
  public
    FList: PListSingles; // @offset $24
    constructor Create; override; // @addr $4AA724 @slot $0C
    procedure Assign(Src: TPersistent); override; // @addr $4AA768 @slot $08
    procedure SetCapacity(NewCapacity: Integer); override; // @addr $4AA7F0 @slot $40
    function Add(Value: Single): Integer; // @addr $4AA7AC
    function Get(Index: Integer): Single; // @addr $4AA7E0
    property Data: PListSingles read FList;
    procedure Insert(Index : Integer; const Item : Single); // @unbound
    procedure Put(Index : Integer; const Item : Single); // @unbound
    procedure Push(const val : Single); // @unbound
    function Pop: Single; // @unbound
    procedure AddSerie(aBase, aDelta : Single; aCount : Integer); // @unbound
    procedure Sqr; // @unbound
    procedure Sqrt; // @unbound
    procedure Scale(factor : Single); // @unbound
    procedure Offset(delta : Single); overload; // @unbound
    procedure Offset(const delta : TSingleList); overload; // @unbound
    function Sum : Single; // @unbound
  end;

  TByteList = class(TBaseList) // @size $28
  public
    FList: PListBytes; // @offset $24
    constructor Create; override; // @addr $4AA804 @slot $0C
    procedure Assign(Src: TPersistent); override; // @addr $4AA848 @slot $08
    procedure SetCapacity(NewCapacity: Integer); override; // @addr $4AA8BC @slot $40
    procedure Put(Index: Integer; Value: Byte); // @addr $4AA8B4
    function Add(Value: Byte): Integer; // @addr $4AA888
    function Get(Index : Integer): Byte; // @unbound
    procedure Insert(Index : Integer; const Item : Byte); // @unbound
  end;

  TQuaternionList = class(TBaseVectorList) // @size $28
  public
    FList: PListQuaternions; // @offset $24
    constructor Create; override; // @addr $4AA8D0 @slot $0C
    procedure Assign(Src: TPersistent); override; // @addr $4AA914 @slot $08
    procedure SetCapacity(NewCapacity: Integer); override; // @addr $4AAA00 @slot $40
    function Add(const Value: TQuaternion): Integer; overload; // @addr $4AA958
    function Add(X, Y, Z, W: Single): Integer; overload; // @addr $4AA990 @identity AddComponents
    function Get(Index: Integer): TQuaternion; // @addr $4AA9D0 @ida "void __usercall $name(TQuaternionList *Self@<eax>, int Index@<edx>, TQuaternion *Result@<ecx>);"
    property Items[Index: Integer]: TQuaternion read Get; default;
    procedure Put(Index: Integer; const Value: TQuaternion); // @addr $4AA9E8
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); override; // @addr $4AAA14 @slot $60
    procedure Combine(const List2: TBaseVectorList; Factor: Single); override; // @addr $4AAAF0 @slot $68
    property Data: PListQuaternions read FList;
    function Add(const item : TAffineVector; w : Single): Integer; overload; // @unbound
    procedure Insert(Index: Integer; const Item: TQuaternion); // @unbound
    procedure Push(const val : TQuaternion); // @unbound
    function Pop: TQuaternion; // @unbound
    function IndexOf(const item : TQuaternion): Integer; // @unbound
    function FindOrAdd(const item : TQuaternion): Integer; // @unbound
  end;

  TPtrList = class(TBaseList) // @size $28
  public
    Data: PPointerList; // @offset $24
    constructor Create; override; // @addr $4AAB54 @slot $0C
    procedure Assign(Src: TPersistent); override; // @addr $4AAB98 @slot $08
    procedure SetCapacity(NewCapacity: Integer); override; // @addr $4AABDC @slot $40
    function Add(Value: Pointer): Integer; overload; // @unbound
    function AddNC(Value: Pointer): Integer; // @unbound
    procedure Add(const Values: TPtrList); overload; // @unbound
    function Get(Index: Integer): Pointer; // @unbound
    procedure Insert(Index: Integer; Value: Pointer); // @unbound
    procedure Put(Index: Integer; Value: Pointer); // @unbound
    procedure Push(Value: Pointer); // @unbound
    function Pop: Pointer; // @unbound
    procedure AddPointers(const First: PPointer; N: Integer); overload; // @unbound
    procedure AddPointers(const Values: TPtrList); overload; // @unbound
    procedure AddPointers(const Values: array of Pointer); overload; // @unbound
    function IndexOf(Value: Pointer): Integer; // @unbound
    procedure Remove(Value: Pointer); // @unbound
  end;

procedure QuickSortLists(First, Last: Integer; Values: TSingleList; Objects: TList); overload; // @addr $4A917C
procedure FastQuickSortLists(First, Last: Integer; Values: TSingleList;
  Objects: TPersistentObjectList); overload; // @addr $4A9254

procedure FastQuickSortLists(First, Last: Integer; Values: TIntegerList;
  Objects: TPersistentObjectList); overload; // @addr $4A9348 @identity SortIntegerListWithObjects
procedure QuickSortLists(First, Last: Integer; Values: TSingleList; Objects: TBaseList); overload; // @unbound
procedure FastQuickSortLists(First, Last: Integer; Values: TSingleList; Objects: TList); overload; // @unbound
function IntegerSearch(Value: Integer; List: PListIntegers; Count: Integer): Integer; // @addr $4AA6F8
implementation

const
  cBigValue: Single = 1.0E50; // @addr $8F4C30
  cSmallValue: Single = -1.0E50; // @addr $8F4C34
{ @routine $4A917C QuickSortLists }
procedure QuickSortLists(First, Last: Integer; Values: TSingleList; Objects: TList);
var
  I, J: Integer;
  Pivot: Single;
begin
  if Last - First > 1 then
  begin
    repeat
      I := First;
      J := Last;
      Pivot := Values.Data^[(I + J) shr 1];
      repeat
        while Values.Data^[I] < Pivot do
          Inc(I);
        while Values.Data^[J] > Pivot do
          Dec(J);
        if I <= J then
        begin
          Values.Exchange(I, J);
          Objects.Exchange(I, J);
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if First < J then
        QuickSortLists(First, J, Values, Objects);
      First := I;
    until I >= Last;
  end
  else if Last - First > 0 then
  begin
    Pivot := Values.Data^[First];
    if Values.Data^[Last] < Pivot then
    begin
      Values.Exchange(First, Last);
      Objects.Exchange(First, Last);
    end;
  end;
end;
{ @end $4A917C }

procedure QuickSortLists(First, Last: Integer; Values: TSingleList; Objects: TBaseList);
var
  I, J: Integer;
  Pivot: Single;
begin
  if Last - First > 1 then
  begin
    repeat
      I := First;
      J := Last;
      Pivot := Values.Data^[(I + J) shr 1];
      repeat
        while Values.Data^[I] < Pivot do
          Inc(I);
        while Values.Data^[J] > Pivot do
          Dec(J);
        if I <= J then
        begin
          Values.Exchange(I, J);
          Objects.Exchange(I, J);
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if First < J then
        QuickSortLists(First, J, Values, Objects);
      First := I;
    until I >= Last;
  end
  else if Last - First > 0 then
  begin
    Pivot := Values.Data^[First];
    if Values.Data^[Last] < Pivot then
    begin
      Values.Exchange(First, Last);
      Objects.Exchange(First, Last);
    end;
  end;
end;

{ @routine $4A9254 FastQuickSortLists }
procedure FastQuickSortLists(First, Last: Integer; Values: TSingleList;
  Objects: TPersistentObjectList);
var
  I, J, Pivot, Temp: Integer;
  ValueBits, Data: PListIntegers;
  {$IFDEF CPUX86_64}
  ObjList: PPointerObjectList;
  TempObj: TObject;
  {$ENDIF}
begin
  ValueBits := PListIntegers(@Values.Data^[0]);
  {$IFDEF CPUX86_64}
  ObjList := Objects.List;
  {$ENDIF}
  if Last > First + 1 then
  begin
    repeat
      I := First;
      J := Last;
      Pivot := PInteger(@Values.Data^[(I + J) shr 1])^;
      repeat
        Data := ValueBits;
        while Data^[I] < Pivot do Inc(I);
        while Data^[J] > Pivot do Dec(J);
        if I <= J then
        begin
          Temp := Data^[I];
          Data^[I] := Data^[J];
          Data^[J] := Temp;
          {$IFDEF CPUX86_64}
          TempObj := ObjList^[I];
          ObjList^[I] := ObjList^[J];
          ObjList^[J] := TempObj;
          {$ELSE}
          Data := PListIntegers(Objects.List);
          Temp := Data^[I];
          Data^[I] := Data^[J];
          Data^[J] := Temp;
          {$ENDIF}
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if First < J then
        FastQuickSortLists(First, J, Values, Objects);
      First := I;
    until I >= Last;
  end
  else if Last > First then
  begin
    Data := ValueBits;
    if Data^[Last] < Data^[First] then
    begin
      I := Last;
      J := First;
      Temp := Data^[I];
      Data^[I] := Data^[J];
      Data^[J] := Temp;
      {$IFDEF CPUX86_64}
      TempObj := ObjList^[I];
      ObjList^[I] := ObjList^[J];
      ObjList^[J] := TempObj;
      {$ELSE}
      Data := PListIntegers(Objects.List);
      Temp := Data^[I];
      Data^[I] := Data^[J];
      Data^[J] := Temp;
      {$ENDIF}
    end;
  end;
end;
{ @end $4A9254 }

{ @routine $4A9348 SortIntegerListWithObjects }
procedure FastQuickSortLists(First, Last: Integer; Values: TIntegerList;
  Objects: TPersistentObjectList); // @identity SortIntegerListWithObjects
var
  I, J, Pivot, Temp: Integer;
  ValueBits, Data: PListIntegers;
  {$IFDEF CPUX86_64}
  ObjList: PPointerObjectList;
  TempObj: TObject;
  {$ENDIF}
begin
  ValueBits := @Values.Data^[0];
  {$IFDEF CPUX86_64}
  ObjList := Objects.List;
  {$ENDIF}
  if Last > First + 1 then
  begin
    repeat
      I := First;
      J := Last;
      Pivot := PInteger(@Values.Data^[(I + J) shr 1])^;
      repeat
        Data := ValueBits;
        while Data^[I] < Pivot do Inc(I);
        while Data^[J] > Pivot do Dec(J);
        if I <= J then
        begin
          Temp := Data^[I];
          Data^[I] := Data^[J];
          Data^[J] := Temp;
          {$IFDEF CPUX86_64}
          TempObj := ObjList^[I];
          ObjList^[I] := ObjList^[J];
          ObjList^[J] := TempObj;
          {$ELSE}
          Data := PListIntegers(Objects.List);
          Temp := Data^[I];
          Data^[I] := Data^[J];
          Data^[J] := Temp;
          {$ENDIF}
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if First < J then
        FastQuickSortLists(First, J, Values, Objects);
      First := I;
    until I >= Last;
  end
  else if Last > First then
  begin
    Data := ValueBits;
    if Data^[Last] < Data^[First] then
    begin
      I := Last;
      J := First;
      Temp := Data^[I];
      Data^[I] := Data^[J];
      Data^[J] := Temp;
      {$IFDEF CPUX86_64}
      TempObj := ObjList^[I];
      ObjList^[I] := ObjList^[J];
      ObjList^[J] := TempObj;
      {$ELSE}
      Data := PListIntegers(Objects.List);
      Temp := Data^[I];
      Data^[I] := Data^[J];
      Data^[J] := Temp;
      {$ENDIF}
    end;
  end;
end;
{ @end $4A9348 }

procedure FastQuickSortLists(First, Last: Integer; Values: TSingleList;
  Objects: TList);
var
  I, J, Pivot, Temp: Integer;
  ValueBits, Data: PListIntegers;
  {$IFDEF CPUX86_64}
  ObjList: PPointerList;
  TempPtr: Pointer;
  {$ENDIF}
begin
  ValueBits := PListIntegers(@Values.Data^[0]);
  {$IFDEF CPUX86_64}
  ObjList := Objects.List;
  {$ENDIF}
  if Last > First + 1 then
  begin
    repeat
      I := First;
      J := Last;
      Pivot := PInteger(@Values.Data^[(I + J) shr 1])^;
      repeat
        Data := ValueBits;
        while Data^[I] < Pivot do Inc(I);
        while Data^[J] > Pivot do Dec(J);
        if I <= J then
        begin
          Temp := Data^[I];
          Data^[I] := Data^[J];
          Data^[J] := Temp;
          {$IFDEF CPUX86_64}
          TempPtr := ObjList^[I];
          ObjList^[I] := ObjList^[J];
          ObjList^[J] := TempPtr;
          {$ELSE}
          Data := PListIntegers(Objects.List);
          Temp := Data^[I];
          Data^[I] := Data^[J];
          Data^[J] := Temp;
          {$ENDIF}
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if First < J then
        FastQuickSortLists(First, J, Values, Objects);
      First := I;
    until I >= Last;
  end
  else if Last > First then
  begin
    Data := ValueBits;
    if Data^[Last] < Data^[First] then
    begin
      I := Last;
      J := First;
      Temp := Data^[I];
      Data^[I] := Data^[J];
      Data^[J] := Temp;
      {$IFDEF CPUX86_64}
      TempPtr := ObjList^[I];
      ObjList^[I] := ObjList^[J];
      ObjList^[J] := TempPtr;
      {$ELSE}
      Data := PListIntegers(Objects.List);
      Temp := Data^[I];
      Data^[I] := Data^[J];
      Data^[J] := Temp;
      {$ENDIF}
    end;
  end;
end;

{ @routine $4A943C TBaseList_Create }
constructor TBaseList.Create;
begin
  ReleaseOnClear := True;
  inherited Create;
  FOptions := [bloSetCountResetsMemory];
end;
{ @end $4A943C }

{ @routine $4A9484 TBaseList_Destroy }
destructor TBaseList.Destroy;
begin
  if Assigned(Self) then
  begin
    SetCount(0);
    SetCapacity(0);
  end;
  if Assigned(FBufferItem) then FreeMem(FBufferItem);
  inherited;
end;
{ @end $4A9484 }

{ @routine $4A94CC TBaseList_Assign }
procedure TBaseList.Assign(Src: TPersistent);
begin
   if (Src is TBaseList) then begin
      SetCapacity(TBaseList(Src).Count);
      FGrowthDelta:=TAffineVectorList(Src).FGrowthDelta;
      Count:=FCapacity;
   end else inherited;
end;
{ @end $4A94CC }

{ @routine $4A950C TBaseList_WriteToFiler }
procedure TBaseList.WriteToFiler(Writer: TVirtualWriter);
begin
   inherited;
   with writer do begin
      WriteInteger(0);
      WriteInteger(Count);
      WriteInteger(FItemSize);
      if Count>0 then
         Write(FBaseList[0], Count*FItemSize);
   end;
end;
{ @end $4A950C }

{ @routine $4A9554 TBaseList_ReadFromFiler }
procedure TBaseList.ReadFromFiler(Reader: TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited;
   archiveVersion:=reader.ReadInteger;
   if archiveVersion=0 then with reader do begin
      Count:=ReadInteger;
      FItemSize:=ReadInteger;
      SetCapacity(Count);
      if Count>0 then
         Read(FBaseList[0], Count*FItemSize);
   end else RaiseFilerException(archiveVersion);
end;
{ @end $4A9554 }

{$IFDEF FPC}
procedure TBaseList.Grow;
var
  Step, Half: Integer;
begin
  Step := FGrowthDelta;
  if Step <= 0 then Step := 16;
  Half := FCapacity shr 1;
  if (FCapacity >= 64) and (Half > Step) then
    SetCapacity(FCapacity + Half)
  else
    SetCapacity(FCapacity + Step);
end;

procedure TBaseList.GrowCapacity(MinRequired: Integer);
var
  Step, Half, NewCap: Integer;
begin
  if MinRequired <= FCapacity then Exit;
  if FCapacity = 0 then
  begin
    SetCapacity(MinRequired);
    Exit;
  end;
  Step := FGrowthDelta;
  if Step <= 0 then Step := 16;
  Half := FCapacity shr 1;
  if (FCapacity >= 64) and (Half > Step) then
    NewCap := FCapacity + Half
  else
    NewCap := FCapacity + Step;
  if NewCap < MinRequired then
    NewCap := MinRequired;
  SetCapacity(NewCap);
end;
{$ENDIF}

{ @routine $4A95B4 TBaseList_SetCount }
procedure TBaseList.SetCount(Value: Integer);
begin

   if Value>FCapacity then
      {$IFDEF FPC}GrowCapacity(Value){$ELSE}SetCapacity(Value){$ENDIF};
   if (Value>Count) and (bloSetCountResetsMemory in FOptions) then
      FillChar(FBaseList[FItemSize*Count], (Value-Count)*FItemSize, 0);
   Count:=Value;
end;
{ @end $4A95B4 }

{ @routine $4A95FC TBaseList_SetCapacity }
procedure TBaseList.SetCapacity(NewCapacity: Integer);
begin
   if newCapacity<>FCapacity then begin
      if bloExternalMemory in FOptions then begin
         Exclude(FOptions, bloExternalMemory);
         FBaseList:=nil;
      end;
      ReallocMem(FBaseList, {$IFDEF CPUX86_64}PtrUInt(newCapacity) * PtrUInt(FItemSize){$ELSE}newCapacity*FItemSize{$ENDIF});
      FCapacity:=newCapacity;
   end;
end;
{ @end $4A95FC }

{ @routine $4A962C TBaseList_AddNulls }
procedure TBaseList.AddNulls(Amount: Cardinal);
begin
  if Integer(Amount) + Count > FCapacity then
    {$IFDEF FPC}GrowCapacity(Integer(Amount) + Count){$ELSE}SetCapacity(Integer(Amount) + Count){$ENDIF};
  FillChar(FBaseList^[Count * FItemSize], Integer(Amount) * FItemSize, 0);
  Inc(Count, Integer(Amount));
end;
{ @end $4A962C }

procedure TBaseList.InsertNulls(index : Integer; nbVals : Cardinal);
var
   nc : Integer;
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(Count));
{$ENDIF}
   if nbVals>0 then begin
      nc:=Count+Integer(nbVals);
      if nc>FCapacity then
         {$IFDEF FPC}GrowCapacity(nc){$ELSE}SetCapacity(nc){$ENDIF};
      if Index<Count then
         System.Move(FBaseList[Index*FItemSize],
                     FBaseList[(Index+Integer(nbVals))*FItemSize],
                     (Count-Index)*FItemSize);
      FillChar(FBaseList[Index*FItemSize], Integer(nbVals)*FItemSize, 0);
      Count:=nc;
   end;
end;

{ @routine $4A9670 TBaseList_AdjustCapacityToAtLeast }
procedure TBaseList.AdjustCapacityToAtLeast(Required: Integer);
begin
  if Required > FCapacity then
    {$IFDEF FPC}GrowCapacity(Required){$ELSE}SetCapacity(Required){$ENDIF};
end;
{ @end $4A9670 }

{ @routine $4A967C TBaseList_DataSize }
function TBaseList.DataSize: Integer;
begin
   Result:=FItemSize*Count;
end;
{ @end $4A967C }

{ @routine $4A9688 TBaseList_BufferItem }
function TBaseList.BufferItem: PListBytes;
begin
   if not Assigned(FBufferItem) then
      GetMem(FBufferItem, FItemSize);
   Result:=FBufferItem;
end;
{ @end $4A9688 }

function TBaseList.GetResetsMemory: Boolean;
begin
   Result:=(bloSetCountResetsMemory in FOptions);
end;

{ @routine $4A96A4 TBaseList_SetResetsMemory }
procedure TBaseList.SetResetsMemory(const Val: Boolean);
begin
   if val then
      Include(FOptions, bloSetCountResetsMemory)
   else Exclude(FOptions, bloSetCountResetsMemory);
end;
{ @end $4A96A4 }

procedure TBaseList.UseMemory(rangeStart : Pointer; rangeCapacity : Integer);
begin
   rangeCapacity:=rangeCapacity div FItemSize;
   if rangeCapacity<Count then Exit;
   // transfer data
   System.Move(FBaseList^, rangeStart^, Count*FItemSize);
   if not (bloExternalMemory in FOptions) then begin
      FreeMem(FBaseList);
      Include(FOptions, bloExternalMemory);
   end;
   FBaseList:=rangeStart;
   FCapacity:=rangeCapacity;
   SetCapacity(FCapacity); // notify subclasses
end;

{ @routine $4A96B8 TBaseList_Flush }
procedure TBaseList.Flush;
begin
   if Assigned(Self) then begin
      SetCount(0);
   end;
end;
{ @end $4A96B8 }

{ @routine $4A96C4 TBaseList_Clear }
procedure TBaseList.Clear;
begin
  if Assigned(Self) then
  begin
    SetCount(0);
    if ReleaseOnClear then
      SetCapacity(0);
  end;
end;
{ @end $4A96C4 }

{ @routine $4A96E8 TBaseList_Delete }
procedure TBaseList.Delete(Index: Integer);
begin
   Dec(Count);
   if index<Count then
      System.Move(FBaseList[(index+1)*FItemSize],
                  FBaseList[index*FItemSize],
                  (Count-index)*FItemSize);
end;
{ @end $4A96E8 }

{ @routine $4A9728 TBaseList_DeleteItems }
procedure TBaseList.DeleteItems(Index: Integer; Amount: Cardinal);
begin
   if Amount>0 then begin
      if index+Integer(Amount)<Count then begin
         System.Move(FBaseList[(index+Integer(Amount))*FItemSize],
                     FBaseList[index*FItemSize],
                     (Count-index-Integer(Amount))*FItemSize);
      end;
      Dec(Count, Amount);
   end;
end;
{ @end $4A9728 }

{ @routine $4A9770 TBaseList_Exchange }
procedure TBaseList.Exchange(Index1, Index2: Integer);
var
   buf : Integer;
   p : PListIntegers;
   {$IFDEF CPUX86_64}
   buf64 : QWord;
   p64 : PQWord;
   {$ENDIF}
begin
   if FItemSize=4 then begin
      p:=PListIntegers(FBaseList);
      buf:=p[index1];
      p[index1]:=p[index2];
      p[index2]:=buf;
   {$IFDEF CPUX86_64}
   end else if FItemSize=8 then begin
      p64:=PQWord(FBaseList);
      buf64:=p64[index1];
      p64[index1]:=p64[index2];
      p64[index2]:=buf64;
   {$ENDIF}
   end else begin
      System.Move(FBaseList[index1*FItemSize], BufferItem[0], FItemSize);
      System.Move(FBaseList[index2*FItemSize], FBaseList[index1*FItemSize], FItemSize);
      System.Move(BufferItem[0], FBaseList[index2*FItemSize], FItemSize);
   end;
end;
{ @end $4A9770 }

procedure TBaseList.Move(curIndex, newIndex : Integer);
begin
   if curIndex<>newIndex then begin
{$IFOPT R+}
      Assert(Cardinal(newIndex)<Cardinal(Count));
      Assert(Cardinal(curIndex)<Cardinal(Count));
{$ENDIF}
      if FItemSize=4 then
         PInteger(BufferItem)^:=PInteger(@FBaseList[curIndex*FItemSize])^
      else System.Move(FBaseList[curIndex*FItemSize], BufferItem[0], FItemSize);
      if curIndex<newIndex then begin
         // curIndex+1 necessarily exists since curIndex<newIndex and newIndex<Count
         System.Move(FBaseList[(curIndex+1)*FItemSize], FBaseList[curIndex*FItemSize],
                     (newIndex-curIndex-1)*FItemSize);
      end else begin
         // newIndex+1 necessarily exists since newIndex<curIndex and curIndex<Count
         System.Move(FBaseList[newIndex*FItemSize], FBaseList[(newIndex+1)*FItemSize],
                     (curIndex-newIndex-1)*FItemSize);
      end;
      if FItemSize=4 then
         PInteger(@FBaseList[newIndex*FItemSize])^:=PInteger(BufferItem)^
      else System.Move(BufferItem[0], FBaseList[newIndex*FItemSize], FItemSize);
   end;
end;

{ @routine $4A97EC TBaseList_Reverse }
procedure TBaseList.Reverse;
var
   s, e : Integer;
begin
   s:=0;
   e:=Count-1;
   while s<e do begin
      Exchange(s, e);
      Inc(s);
      Dec(e);
   end;
end;
{ @end $4A97EC }

{ @routine $4A9810 TBaseVectorList_WriteToFiler }
procedure TBaseVectorList.WriteToFiler(Writer: TVirtualWriter);
begin
   inherited;
   with writer do begin
      WriteInteger(0);
   end;
end;
{ @end $4A9810 }

{ @routine $4A9828 TBaseVectorList_ReadFromFiler }
procedure TBaseVectorList.ReadFromFiler(Reader: TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited;
   archiveVersion:=reader.ReadInteger;
   if archiveVersion=0 then with reader do begin
   end else RaiseFilerException(archiveVersion);
end;
{ @end $4A9828 }

{ @routine $4A9850 TBaseVectorList_GetExtents }
procedure TBaseVectorList.GetExtents(var Min, Max: TAffineVector);
var
   i, k : Integer;
   f : Single;
   ref : PFloatVector;
begin
   SetVector(min, cBigValue, cBigValue, cBigValue);
   SetVector(max, cSmallValue, cSmallValue, cSmallValue);
   for i:=0 to Count-1 do begin
      ref:=GetItemAddress(i);
      for k:=0 to 2 do begin
         f:=ref[k];
         if f<min[k] then min[k]:=f;
         if f>max[k] then max[k]:=f;
      end;
   end;
end;
{ @end $4A9850 }

{ @routine $4A9908 TBaseVectorList_Sum }
function TBaseVectorList.Sum: TAffineVector;
var
   i : Integer;
begin
   Result:=NullVector;
   for i:=0 to Count-1 do
      AddVector(Result, PAffineVector(GetItemAddress(i))^);
end;
{ @end $4A9908 }

{ @routine $4A994C TBaseVectorList_Normalize }
procedure TBaseVectorList.Normalize;
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      NormalizeVector(PAffineVector(GetItemAddress(i))^);
end;
{ @end $4A994C }

{ @routine $4A9974 TBaseVectorList_MaxSpacing }
function TBaseVectorList.MaxSpacing(List2: TBaseVectorList): Single;
var
   i : Integer;
   s : Single;
begin
   Result:=0;
   for i:=0 to Count-1 do begin
      s:=VectorSpacing(PAffineVector(GetItemAddress(i))^,
                       PAffineVector(list2.GetItemAddress(i))^);
      if s>Result then Result:=s;
   end;
end;
{ @end $4A9974 }

{ @routine $4A99D0 TBaseVectorList_TranslateAll }
procedure TBaseVectorList.Translate(const Delta: TAffineVector); // @identity TranslateAll
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      AddVector(PAffineVector(GetItemAddress(i))^, delta);
end;
{ @end $4A99D0 }

{ @routine $4A99FC TBaseVectorList_TranslateList }
procedure TBaseVectorList.Translate(const Delta: TBaseVectorList); // @identity TranslateList
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      AddVector(PAffineVector(GetItemAddress(i))^, PAffineVector(delta.GetItemAddress(i))^);
end;
{ @end $4A99FC }

{ @routine $4A9A34 TBaseVectorList_TranslateInv }
procedure TBaseVectorList.TranslateInv(const Delta: TBaseVectorList);
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      SubtractVector(PAffineVector(GetItemAddress(i))^, PAffineVector(delta.GetItemAddress(i))^);
end;
{ @end $4A9A34 }

{ @routine $4A9A6C TBaseVectorList_AngleLerp }
procedure TBaseVectorList.AngleLerp(const List1, List2: TBaseVectorList; LerpFactor: Single);
var
   i : Integer;
begin
   if list1<>list2 then begin
      if lerpFactor=0 then
         Assign(list1)
      else if lerpFactor=1 then
         Assign(list2)
      else begin
         SetCapacity(list1.Count);
         Count:=list1.Count;
         for i:=0 to list1.Count-1 do
            PAffineVector(GetItemAddress(i))^:=VectorAngleLerp(PAffineVector(list1.GetItemAddress(i))^,
                                                            PAffineVector(list2.GetItemAddress(i))^,
                                                            lerpFactor);
      end;
   end else Assign(list1);
end;
{ @end $4A9A6C }

procedure TBaseVectorList.AngleCombine(const Other: TBaseVectorList; Intensity: Single);
var
  I: Integer;
begin
  Assert(Other.Count = Count);
  for I := 0 to Count - 1 do
    PAffineVector(GetItemAddress(I))^ := VectorAngleCombine(PAffineVector(GetItemAddress(I))^,
      PAffineVector(Other.GetItemAddress(I))^, Intensity);
end;

{ @routine $4A9B38 TBaseVectorList_Combine }
procedure TBaseVectorList.Combine(const List2: TBaseVectorList; Factor: Single);
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      CombineVector(PAffineVector(GetItemAddress(i))^,
                    PAffineVector(list2.GetItemAddress(i))^,
                    factor);
end;
{ @end $4A9B38 }

{ @routine $4A9B78 TBaseVectorList_GetItemAddress }
function TBaseVectorList.GetItemAddress(Index: Integer): PFloatVector;
begin
  Result := PFloatVector(@FBaseList^[Index * FItemSize]);
end;
{ @end $4A9B78 }

{ @routine $4A9B84 TAffineVectorList_Create }
constructor TAffineVectorList.Create;
begin
  FItemSize := SizeOf(TAffineVector);
  inherited Create;
  FGrowthDelta := 16;
end;
{ @end $4A9B84 }

{ @routine $4A9BC8 TAffineVectorList_Assign }
procedure TAffineVectorList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TAffineVectorList then
      System.Move(TAffineVectorList(Src).Data^, Data^, Count * SizeOf(TAffineVector));
  end
  else
    Clear;
end;
{ @end $4A9BC8 }

{ @routine $4A9C10 TAffineVectorList_Add }
function TAffineVectorList.Add(const Value: TVector3f): Integer;
begin
  Result := Count;
  if Result = FCapacity then
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  Data^[Result] := Value;
  Inc(Count);
end;
{ @end $4A9C10 }

function TAffineVectorList.Add(const Value: TVector): Integer;
begin
  Result := Add(PAffineVector(@Value)^);
end;

procedure TAffineVectorList.Add(const First, Second: TAffineVector);
begin
  Inc(Count, 2);
  while Count > FCapacity do
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  FList^[Count - 2] := First;
  FList^[Count - 1] := Second;
end;

{ @routine $4A9C50 TAffineVectorList_AddTriangle }
procedure TAffineVectorList.Add(const A, B, C: TVector3f); // @identity AddTriangle
begin
  Inc(Count, 3);
  while Count > FCapacity do
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  Data^[Count - 3] := A;
  Data^[Count - 2] := B;
  Data^[Count - 1] := C;
end;
{ @end $4A9C50 }

function TAffineVectorList.Add(const Value: TVector2f): Integer;
begin
  Result := Add(AffineVectorMake(Value[0], Value[1], 0));
end;

{ @routine $4A9CDC TAffineVectorList_AddTexPoint }
function TAffineVectorList.Add(const Value: TTexPoint): Integer; // @identity AddTexPoint
begin
  Result := Add(AffineVectorMake(Value.S, Value.T, 0));
end;
{ @end $4A9CDC }

function TAffineVectorList.Add(X, Y: Single): Integer;
var
  V: PAffineVector;
begin
  Result := Count;
  Inc(Count);
  while Count > FCapacity do
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  V := @FList^[Result];
  V^[0] := X;
  V^[1] := Y;
  V^[2] := 0;
end;

{ @routine $4A9D04 TAffineVectorList_AddComponents }
function TAffineVectorList.Add(X, Y, Z: Single): Integer; // @identity AddComponents
var
  V: PAffineVector;
begin
  Result := Count;
  Inc(Count);
  while Count > FCapacity do
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  V := @Data^[Result];
  V^[0] := X;
  V^[1] := Y;
  V^[2] := Z;
end;
{ @end $4A9D04 }

function TAffineVectorList.Add(X, Y, Z: Integer): Integer;
var
  V: PAffineVector;
begin
  Result := Count;
  if Result = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  V := @FList^[Result];
  V^[0] := X;
  V^[1] := Y;
  V^[2] := Z;
  Inc(Count);
end;

{ @scaffold TAffineVectorList_AddNC }
function TAffineVectorList.AddNC(X, Y, Z: Integer): Integer;
var
  V: PAffineVector;
begin
  Result := Count;
  V := @FList^[Result];
  V^[0] := X;
  V^[1] := Y;
  V^[2] := Z;
  Inc(Count);
end;
{ @endscaffold TAffineVectorList_AddNC }

function TAffineVectorList.Add(const XY: PIntegerVector; const Z: Integer): Integer;
var
  V: PAffineVector;
begin
  Result := Count;
  if Result = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  V := @Data^[Result];
  V^[0] := XY^[0];
  V^[1] := XY^[1];
  V^[2] := Z;
  Inc(Count);
end;

function TAffineVectorList.AddNC(const XY: PIntegerVector; const Z: Integer): Integer;
var
  V: PAffineVector;
begin
  Result := Count;
  V := @Data^[Result];
  V^[0] := XY^[0];
  V^[1] := XY^[1];
  V^[2] := Z;
  Inc(Count);
end;

{ @routine $4A9D4C TAffineVectorList_Append }
procedure TAffineVectorList.Add(Vectors: TAffineVectorList); // @identity Append
begin
  if Assigned(Vectors) and (Vectors.Count > 0) then
  begin
    if Count + Vectors.Count > FCapacity then {$IFDEF FPC}GrowCapacity(Count + Vectors.Count){$ELSE}SetCapacity(Count + Vectors.Count){$ENDIF};
    System.Move(Vectors.Data^[0], Data^[Count], Vectors.Count * SizeOf(TAffineVector));
    Inc(Count, Vectors.Count);
  end;
end;
{ @end $4A9D4C }

{ @routine $4A9D98 TAffineVectorList_Get }
function TAffineVectorList.Get(Index: Integer): TVector3f;
begin
  Result := Data^[Index];
end;
{ @end $4A9D98 }

{ @routine $4A9DB8 TAffineVectorList_Insert }
procedure TAffineVectorList.Insert(Index: Integer; const Value: TAffineVector);
begin
  if Count = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  if Index < Count then System.Move(Data^[Index], Data^[Index + 1], (Count - Index) * SizeOf(TAffineVector));
  Data^[Index] := Value;
  Inc(Count);
end;
{ @end $4A9DB8 }

{ @routine $4A9E20 TAffineVectorList_IndexOf }
function TAffineVectorList.IndexOf(const Value: TVector3f): Integer;
var
   i : Integer;
begin
   Result:=-1;
   for i:=0 to Count-1 do if VectorEquals(Value, Data[i]) then begin
      Result:=i;
      Break;
   end;
end;
{ @end $4A9E20 }

{ @scaffold TAffineVectorList_FindOrAdd }
function TAffineVectorList.FindOrAdd(const Value: TAffineVector): Integer;
begin
  Result := IndexOf(Value);
  if Result < 0 then Result := Add(Value);
end;
{ @endscaffold TAffineVectorList_FindOrAdd }

{ @routine $4A9E64 TAffineVectorList_Put }
procedure TAffineVectorList.Put(Index: Integer; const Value: TAffineVector);
begin
  Data^[Index] := Value;
end;
{ @end $4A9E64 }

{ @routine $4A9E84 TAffineVectorList_SetCapacity }
procedure TAffineVectorList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  FList := PAffineVectorArray(FBaseList);
end;
{ @end $4A9E84 }

{ @routine $4A9E98 TAffineVectorList_Push }
procedure TAffineVectorList.Push(const Value: TAffineVector);
begin
  Add(Value);
end;
{ @end $4A9E98 }

{ @routine $4A9EA0 TAffineVectorList_Pop }
function TAffineVectorList.Pop: TAffineVector;
begin
  if Count > 0 then
  begin
    Result := Get(Count-1);
    Delete(Count-1);
  end
  else
    Result := NullVector;
end;
{ @end $4A9EA0 }

{ @routine $4A9EE0 TAffineVectorList_TranslateAll }
procedure TAffineVectorList.Translate(const Delta: TAffineVector); // @identity TranslateAll
begin
  VectorArrayAdd(Data, Delta, Count, Data);
end;
{ @end $4A9EE0 }

procedure TAffineVectorList.Translate(const Delta: TAffineVector; Base, Amount: Integer);
begin
  VectorArrayAdd(@FList^[Base], Delta, Amount, @FList^[Base]);
end;

{ @routine $4A9EF0 TAffineVectorList_TranslateItem }
procedure TAffineVectorList.TranslateItem(Index: Integer; const Delta: TAffineVector);
begin
  AddVector(Data^[Index], Delta);
end;
{ @end $4A9EF0 }

{ @scaffold TAffineVectorList_TranslateItems }
procedure TAffineVectorList.TranslateItems(Index: Integer; const Delta: TAffineVector; Amount: Integer);
begin
  Amount := Index + Amount;
  VectorArrayAdd(@FList^[Index], Delta, Amount - Index, @FList^[Index]);
end;
{ @endscaffold TAffineVectorList_TranslateItems }

{ @routine $4A9F04 TAffineVectorList_CombineItem }
procedure TAffineVectorList.CombineItem(Index: Integer; const Vector: TAffineVector; const Factor: Single);
begin
{$IFOPT R+}
  Assert(Cardinal(Index) < Cardinal(Count));
{$ENDIF}
  CombineVector(Data^[Index], Vector, @Factor);
end;
{ @end $4A9F04 }

{ @routine $4A9F20 TAffineVectorList_TransformAsPoints }
procedure TAffineVectorList.TransformAsPoints(const M: TMatrix);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Data^[I] := VectorTransform(Data^[I], M);
end;
{ @end $4A9F20 }

{ @routine $4A9F74 TAffineVectorList_TransformAsVectors }
procedure TAffineVectorList.TransformAsVectors(const M: TMatrix);
var
  Affine: TAffineMatrix;
begin
  if Count > 0 then
  begin
    SetMatrix(Affine, M);
    TransformAsVectors(Affine);
  end;
end;
{ @end $4A9F74 }

{ @routine $4A9F98 TAffineVectorList_TransformAsAffineVectors }
procedure TAffineVectorList.TransformAsVectors(const M: TAffineMatrix); // @identity TransformAsAffineVectors
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Data^[I] := VectorTransform(Data^[I], M);
end;
{ @end $4A9F98 }

{ @routine $4A9FEC TAffineVectorList_Normalize }
procedure TAffineVectorList.Normalize;
begin
  NormalizeVectorArray(Data, Count);
end;
{ @end $4A9FEC }

{ @routine $4A9FF8 TAffineVectorList_NormalizeNaN }
procedure TAffineVectorList.NormalizeNaN;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if not VectorEquals(Data^[I], NullVector) then
      NormalizeVector(Data^[I])
    else
      Data^[I] := XVector;
end;
{ @end $4A9FF8 }

{ @routine $4AA054 TAffineVectorList_Lerp }
procedure TAffineVectorList.Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single);
begin
  if (List1 is TAffineVectorList) and (List2 is TAffineVectorList) then
  begin
    SetCapacity(List1.Count);
    Count := List1.Count;
    VectorArrayLerp(TAffineVectorList(List1).Data, TAffineVectorList(List2).Data, LerpFactor, Count, Data);
  end;
end;
{ @end $4AA054 }

procedure TAffineVectorList.Scale(factor : Single);
begin
   if (Count>0) and (factor<>1) then
      ScaleFloatArray(@FList[0][0], Count*3, factor);
end;

{ @routine $4AA0B4 TAffineVectorList_Scale }
procedure TAffineVectorList.Scale(const Factors: TAffineVector);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    ScaleVector(Data^[I], Factors);
end;
{ @end $4AA0B4 }

{ @routine $4AA0E0 TVectorList_Create }
constructor TVectorList.Create;
begin
  FItemSize := SizeOf(TVector);
  inherited Create;
  FGrowthDelta := 16;
end;
{ @end $4AA0E0 }

{ @routine $4AA124 TVectorList_Assign }
procedure TVectorList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TVectorList then
      System.Move(TVectorList(Src).FData^, FData^, Count * SizeOf(TVector));
  end
  else
    Clear;
end;
{ @end $4AA124 }


{ @routine $4AA168 TVectorList_Add }
function TVectorList.Add(const Value: TVector): Integer;
begin
  Result := Count;
  if Result = FCapacity then
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  FData^[Result] := Value;
  Inc(Count);
end;
{ @end $4AA168 }

{ @routine $4AA1A0 TVectorList_AddAffine }
function TVectorList.Add(const Value: TAffineVector; W: Single): Integer; // @identity AddAffine
begin
  Result := Add(VectorMake(Value, W));
end;
{ @end $4AA1A0 }

{ @routine $4AA1CC TVectorList_AddComponents }
function TVectorList.Add(X: Single; Y: Single; Z: Single; W: Single): Integer; // @identity AddComponents
var
  Vector: TVector;
begin
  Vector := VectorMake(X, Y, Z, W);
  Result := Self.Add(Vector);
end;
{ @end $4AA1CC }

procedure TVectorList.Add(const i1, i2, i3 : TAffineVector; w : Single);
begin
   Inc(Count, 3);
   while Count>FCapacity do {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
   PAffineVector(@FData[Count-3])^:=i1;   FData[Count-3][3]:=w;
   PAffineVector(@FData[Count-2])^:=i2;   FData[Count-2][3]:=w;
   PAffineVector(@FData[Count-1])^:=i3;   FData[Count-1][3]:=w;
end;

function TVectorList.AddVector(const item : TAffineVector): Integer;
begin
   Result:=Add(VectorMake(item, 0));
end;

{ @routine $4AA1FC TVectorList_AddPoint }
function TVectorList.AddPoint(const Value: TAffineVector): Integer;
begin
  Result := Add(PointMake(Value));
end;
{ @end $4AA1FC }

function TVectorList.AddPoint(const x, y : Single; const z : Single): Integer;
begin
   Result:=Add(PointMake(x, y, z));
end;

{ @routine $4AA220 TVectorList_Get }
function TVectorList.Get(Index: Integer): TVector;
begin
  Result := FData^[Index];
end;
{ @end $4AA220 }

procedure TVectorList.Insert(Index: Integer; const Item: TVector);
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(Count));
{$ENDIF}
   if Count = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
   if Index < Count then
      System.Move(FData[Index], FData[Index + 1],
                  (Count - Index) * SizeOf(TVector));
   FData[Index] := Item;
   Inc(Count);
end;

{ @routine $4AA238 TVectorList_Put }
procedure TVectorList.Put(Index: Integer; const Value: TVector);
begin
  FData^[Index] := Value;
end;
{ @end $4AA238 }

{ @routine $4AA250 TVectorList_SetCapacity }
procedure TVectorList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  FData := PVectorArray(FBaseList);
end;
{ @end $4AA250 }

{ @routine $4AA264 TVectorList_Push }
procedure TVectorList.Push(const Value: TVector);
begin
  Add(Value);
end;
{ @end $4AA264 }

{ @routine $4AA26C TVectorList_Pop }
function TVectorList.Pop: TVector;
begin
  if Count > 0 then
  begin
    Result := Get(Count-1);
    Delete(Count-1);
  end
  else
    Result := NullHmgVector;
end;
{ @end $4AA26C }

function TVectorList.IndexOf(const item : TVector): Integer;
var
   i : Integer;
begin
   Result:=-1;
   for i:=0 to Count-1 do if VectorEquals(item, FData[i]) then begin
      Result:=i;
      Break;
   end;
end;

function TVectorList.FindOrAdd(const item : TVector): Integer;
begin
   Result:=IndexOf(item);
   if Result<0 then Result:=Add(item);
end;

function TVectorList.FindOrAddPoint(const item : TAffineVector): Integer;
var
   ptItem : TVector;
begin
   MakePoint(ptItem, item);
   Result:=IndexOf(ptItem);
   if Result<0 then Result:=Add(ptItem);
end;

{ @routine $4AA2A4 TVectorList_Lerp }
procedure TVectorList.Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single);
begin
  if (List1 is TVectorList) and (List2 is TVectorList) then
  begin
    SetCapacity(List1.Count);
    Count := List1.Count;
    VectorArrayLerp(TVectorList(List1).FData, TVectorList(List2).FData, LerpFactor, Count, FData);
  end;
end;
{ @end $4AA2A4 }

{ @routine $4AA304 TMatrixList_Create }
constructor TMatrixList.Create;
begin
  FItemSize := SizeOf(TMatrix);
  inherited Create;
  FGrowthDelta := 16;
end;
{ @end $4AA304 }

{ @routine $4AA348 TMatrixList_Assign }
procedure TMatrixList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TMatrixList then
      System.Move(TMatrixList(Src).FData^, FData^, Count * SizeOf(TMatrix));
  end
  else
    Clear;
end;
{ @end $4AA348 }

{ @routine $4AA38C TMatrixList_Add }
function TMatrixList.Add(const Value: TMatrix): Integer;
begin
  Result := Count;
  if Result = FCapacity then
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  FData^[Result] := Value;
  Inc(Count);
end;
{ @end $4AA38C }

{ @routine $4AA3C8 TMatrixList_Get }
function TMatrixList.Get(Index: Integer): TMatrix;
begin
  Result := FData^[Index];
end;
{ @end $4AA3C8 }

procedure TMatrixList.Insert(Index: Integer; const Value: TMatrix);
begin
  if Count = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  if Index < Count then
    System.Move(FData^[Index], FData^[Index + 1], (Count - Index) * SizeOf(TMatrix));
  FData^[Index] := Value;
  Inc(Count);
end;

procedure TMatrixList.Put(Index: Integer; const Value: TMatrix);
begin
  FData^[Index] := Value;
end;

{ @routine $4AA3E4 TMatrixList_SetCapacity }
procedure TMatrixList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  FData := PListMatrices(FBaseList);
end;
{ @end $4AA3E4 }

procedure TMatrixList.Push(const Value: TMatrix);
begin
  Add(Value);
end;

function TMatrixList.Pop: TMatrix;
begin
  if Count > 0 then
  begin
    Result := Get(Count - 1);
    Delete(Count - 1);
  end
  else Result := EmptyHmgMatrix;
end;

constructor TIntVectorList.Create;
begin
  FItemSize := SizeOf(TVector4i);
  inherited Create;
  FGrowthDelta := 16;
end;

procedure TIntVectorList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TIntVectorList then
      System.Move(TIntVectorList(Src).FList^, FList^, Count * SizeOf(TVector4i));
  end
  else
    Clear;
end;

function TIntVectorList.Add(const Value: TVector4i): Integer;
begin
  Result := Count;
  if Result = FCapacity then
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  FList^[Result] := Value;
  Inc(Count);
end;

function TIntVectorList.Add(X, Y, Z, W: Integer): Integer;
begin
  Result := Add(IntVectorMake(X, Y, Z, W));
end;

function TIntVectorList.Get(Index: Integer): TVector4i;
begin
  Result := FList^[Index];
end;

procedure TIntVectorList.Insert(Index: Integer; const Value: TVector4i);
begin
  if Count = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  if Index < Count then
    System.Move(FList^[Index], FList^[Index + 1], (Count - Index) * SizeOf(TVector4i));
  FList^[Index] := Value;
  Inc(Count);
end;

procedure TIntVectorList.Put(Index: Integer; const Value: TVector4i);
begin
  FList^[Index] := Value;
end;

procedure TIntVectorList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  FList := PIntVectorArray(FBaseList);
end;

procedure TIntVectorList.Push(const Value: TVector4i);
begin
  Add(Value);
end;

function TIntVectorList.Pop: TVector4i;
begin
  if Count > 0 then
  begin
    Result := Get(Count - 1);
    Delete(Count - 1);
  end
  else Result := IntVectorMake(0, 0, 0, 0);
end;

function TIntVectorList.IndexOf(const Value: TVector4i): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if VectorEquals(Value, FList^[I]) then
    begin
      Result := I;
      Break;
    end;
end;

function TIntVectorList.FindOrAdd(const Value: TVector4i): Integer;
begin
  Result := IndexOf(Value);
  if Result < 0 then Result := Add(Value);
end;

{ @routine $4AA3F8 TTexPointList_Create }
constructor TTexPointList.Create;
begin
  FItemSize := SizeOf(TTexPoint);
  inherited Create;
  FGrowthDelta := 16;
end;
{ @end $4AA3F8 }

{ @routine $4AA43C TTexPointList_Assign }
procedure TTexPointList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TTexPointList then
      System.Move(TTexPointList(Src).FList^, FList^, Count * SizeOf(TTexPoint));
  end
  else
    Clear;
end;
{ @end $4AA43C }

function TTexPointList.Add(const item : TTexPoint): Integer;
begin
   Result:=Count;
   if Result=FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
   FList[Result] := Item;
   Inc(Count);
end;

function TTexPointList.Add(const item : TVector2f): Integer;
begin
   Result:=Count;
   if Result=FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity+FGrowthDelta){$ENDIF};
   FList[Result]:=PTexPoint(@Item)^;
   Inc(Count);
end;

{ @routine $4AA480 TTexPointList_Add }
function TTexPointList.Add(CoordS, CoordT: Single): Integer;
begin
  Result := Count;
  if Result = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  with FList^[Result] do
  begin
    S := CoordS;
    T := CoordT;
  end;
  Inc(Count);
end;
{ @end $4AA480 }

function TTexPointList.Add(const texS, texT : Integer): Integer;
begin
   Result:=Count;
   if Result=FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
   with FList[Result] do begin
      s:=texS;
      t:=texT;
   end;
   Inc(Count);
end;

function TTexPointList.AddNC(const texS, texT : Integer): Integer;
begin
   Result:=Count;
   with FList[Result] do begin
      s:=texS;
      t:=texT;
   end;
   Inc(Count);
end;

function TTexPointList.Add(const texST : PIntegerVector): Integer;
begin
   Result:=Count;
   if Result=FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
   with FList[Result] do begin
      s:=texST[0];
      t:=texST[1];
   end;
   Inc(Count);
end;

function TTexPointList.AddNC(const texST : PIntegerVector): Integer;
begin
   Result:=Count;
   with FList[Result] do begin
      s:=texST[0];
      t:=texST[1];
   end;
   Inc(Count);
end;

{ @routine $4AA4BC TTexPointList_Get }
function TTexPointList.Get(Index: Integer): TTexPoint;
begin
  Result := FList^[Index];
end;
{ @end $4AA4BC }

procedure TTexPointList.Insert(Index: Integer; const Item: TTexPoint);
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(Count));
{$ENDIF}
   if Count = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
   if Index < Count then
      System.Move(FList[Index], FList[Index + 1],
                  (Count - Index) * SizeOf(TTexPoint));
   FList[Index] := Item;
   Inc(Count);
end;

procedure TTexPointList.Put(Index: Integer; const Item: TTexPoint);
begin
{$IFOPT R+}
   Assert(Cardinal(Index) < Cardinal(Count));
{$ENDIF}
   FList[Index] := Item;
end;

{ @routine $4AA4D0 TTexPointList_SetCapacity }
procedure TTexPointList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  FList := PListTexPoints(FBaseList);
end;
{ @end $4AA4D0 }

procedure TTexPointList.Push(const val : TTexPoint);
begin
   Add(val);
end;

function TTexPointList.Pop: TTexPoint;
begin
   if Count>0 then begin
      Result:=Get(Count-1);
      Delete(Count-1);
   end else Result:=NullTexPoint;
end;

procedure TTexPointList.Translate(const delta : TTexPoint);
begin
   TexPointArrayAdd(PTexPointArray(FList), delta, Count, PTexPointArray(FList));
end;

procedure TTexPointList.ScaleAndTranslate(const scale, delta : TTexPoint);
begin
   TexPointArrayScaleAndAdd(PTexPointArray(FList), delta, Count, scale, PTexPointArray(FList));
end;

procedure TTexPointList.ScaleAndTranslate(const scale, delta : TTexPoint;
                                          base, nb : Integer);
var
   p : PTexPointArray;
begin
   p:=@PTexPointArray(FList)[base];
   TexPointArrayScaleAndAdd(p, delta, nb, scale, p);
end;

{ @routine $4AA4E4 TIntegerList_Create }
constructor TIntegerList.Create;
begin
  FItemSize := SizeOf(Integer);
  inherited Create;
  FGrowthDelta := 16;
end;
{ @end $4AA4E4 }

{ @routine $4AA528 TIntegerList_Assign }
procedure TIntegerList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TIntegerList then
      System.Move(TIntegerList(Src).Data^, Data^, Count * SizeOf(Integer));
  end
  else
    Clear;
end;
{ @end $4AA528 }

{ @routine $4AA56C TIntegerList_Add }
function TIntegerList.Add(Value: Integer): Integer;
begin
  Result := Count;
  if Result = FCapacity then
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  Data^[Result] := Value;
  Inc(Count);
end;
{ @end $4AA56C }

function TIntegerList.AddNC(const item : Integer): Integer;
begin
   Result:=Count;
   Data[Result]:=Item;
   Inc(Count);
end;

{ @routine $4AA598 TIntegerList_AddPair }
procedure TIntegerList.Add(A, B: Integer); // @identity AddPair
var
  P: PListIntegers;
begin
  Inc(Count, 2);
  while Count > FCapacity do {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  P := @Data^[Count - 2];
  P^[0] := A;
  P^[1] := B;
end;
{ @end $4AA598 }

{ @routine $4AA5D0 TIntegerList_AddTriple }
procedure TIntegerList.Add(A, B, C: Integer); // @identity AddTriple
var
  P: PListIntegers;
begin
  Inc(Count, 3);
  while Count > FCapacity do {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  P := @Data^[Count - 3];
  P^[0] := A;
  P^[1] := B;
  P^[2] := C;
end;
{ @end $4AA5D0 }

procedure TIntegerList.Add(const list : TIntegerList);
begin
   if Assigned(list) and (list.Count>0) then begin
      if Count+list.Count>FCapacity then
         {$IFDEF FPC}GrowCapacity(Count+list.Count){$ELSE}SetCapacity(Count+list.Count){$ENDIF};
      System.Move(list.Data[0], Data[Count], list.Count*SizeOf(Integer));
      Inc(Count, list.Count);
   end;
end;

{ @routine $4AA618 TIntegerList_Get }
function TIntegerList.Get(Index: Integer): Integer;
begin
  Result := Data^[Index];
end;
{ @end $4AA618 }

procedure TIntegerList.Insert(Index: Integer; const Item: Integer);
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(Count));
{$ENDIF}
   if Count=FCapacity then
      {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity+FGrowthDelta){$ENDIF};
   if Index<Count then
      System.Move(Data[Index], Data[Index+1],   (Count-Index)*SizeOf(Integer));
   Data[Index]:=Item;
   Inc(Count);
end;

{ @routine $4AA620 TIntegerList_Remove }
procedure TIntegerList.Remove(Value: Integer);
var
   i : Integer;
begin
   for i:=0 to Count-1 do begin
      if Data[i]=Value then begin
         System.Move(Data[i+1], Data[i], (Count-1-i)*SizeOf(Integer));
         Dec(Count);
         Break;
      end;
   end;
end;
{ @end $4AA620 }

{ @routine $4AA664 TIntegerList_Put }
procedure TIntegerList.Put(Index: Integer; Value: Integer);
begin
  Data^[Index] := Value;
end;
{ @end $4AA664 }

{ @routine $4AA66C TIntegerList_SetCapacity }
procedure TIntegerList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  Data := PListIntegers(FBaseList);
end;
{ @end $4AA66C }

{ @routine $4AA680 TIntegerList_Push }
procedure TIntegerList.Push(Value: Integer);
begin
  Add(Value);
end;
{ @end $4AA680 }

{ @routine $4AA688 TIntegerList_Pop }
function TIntegerList.Pop: Integer;
begin
  if Count > 0 then
  begin
    Result := Data^[Count-1];
    Delete(Count-1);
  end
  else
    Result := 0;
end;
{ @end $4AA688 }

{ @routine $4AA6A8 TIntegerList_AddSerie }
procedure TIntegerList.AddSerie(First, Delta, Amount: Integer);
var
  Item: PInteger;
  I: Integer;
begin
  if Amount <= 0 then
    Exit;
  AdjustCapacityToAtLeast(Count + Amount);
  Item := @Data^[Count];
  for I := Count to Count + Amount - 1 do
  begin
    Item^ := First;
    Inc(Item);
    First := First + Delta;
  end;
  Count := Count + Amount;
end;
{ @end $4AA6A8 }

procedure TIntegerList.AddIntegers(const First: PInteger; N: Integer); // @identity AddIntegerBuffer
begin
  if N < 1 then Exit;
  AdjustCapacityToAtLeast(Count + N);
  System.Move(First^, Data^[Count], N * SizeOf(Integer));
  Inc(Count, N);
end;

procedure TIntegerList.AddIntegers(const Values: TIntegerList); // @identity AddIntegerList
begin
  if Assigned(Values) then AddIntegers(@Values.Data^[0], Values.Count);
end;

procedure TIntegerList.AddIntegers(const Values: array of Integer);
var N: Integer;
begin
  N := Length(Values);
  if N > 0 then AddIntegers(@Values[0], N);
end;

{ @routine $4AA6F8 IntegerSearch }
function IntegerSearch(Value: Integer; List: PListIntegers; Count: Integer): Integer;
{$IFDEF CPUX86_64}
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if List^[I] = Value then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;
{$ELSE}
asm
  push edi
  test ecx, ecx
  jz @Missing
  mov edi, edx
  mov edx, ecx
  repne scasd
  jz @Found
@Missing:
  xor eax, eax
  dec eax
  jmp @Done
@Found:
  sub edx, ecx
  dec edx
  mov eax, edx
@Done:
  pop edi
end;
{$ENDIF}
{ @end $4AA6F8 }

{ @routine $4AA714 TIntegerList_IndexOf }
function TIntegerList.IndexOf(Value: Integer): Integer;
begin
  Result := IntegerSearch(Value, Data, Count);
end;
{ @end $4AA714 }

function TIntegerList.MinInteger: Integer;
var
   i : Integer;
   locList : PIntegerVector;
begin
   if Count>0 then begin
      locList:=Data;
      Result:=locList[0];
      for i:=1 to Count-1 do
         if locList[i]<Result then Result:=locList[i];
   end else Result:=0;
end;

function TIntegerList.MaxInteger: Integer;
var
   i : Integer;
   locList : PIntegerVector;
begin
   if Count>0 then begin
      locList:=Data;
      Result:=locList[0];
      for i:=1 to Count-1 do
         if locList[i]>Result then Result:=locList[i];
   end else Result:=0;
end;

procedure IntegerQuickSort(Values: PIntegerVector; Left, Right: Integer);
var
  I, J, Pivot, Temp: Integer;
begin
  repeat
    I := Left;
    J := Right;
    Pivot := Values^[(Left + Right) shr 1];
    repeat
      while Values^[I] < Pivot do Inc(I);
      while Values^[J] > Pivot do Dec(J);
      if I <= J then
      begin
        Temp := Values^[I];
        Values^[I] := Values^[J];
        Values^[J] := Temp;
        Inc(I);
        Dec(J);
      end;
    until I > J;
    if Left < J then IntegerQuickSort(Values, Left, J);
    Left := I;
  until I >= Right;
end;

procedure TIntegerList.Sort;
begin
   if (Data<>nil) and (Count>1) then
      IntegerQuickSort(Data, 0, Count-1);
end;

procedure TIntegerList.SortAndRemoveDuplicates;
var
  I, J, Last: Integer;
  Values: PListIntegers;
begin
  if (Data <> nil) and (Count > 1) then
  begin
    IntegerQuickSort(PIntegerVector(Data), 0, Count - 1);
    J := 0;
    Values := Data;
    Last := Values^[J];
    for I := 1 to Count - 1 do
      if Values^[I] <> Last then
      begin
        Last := Values^[I];
        Inc(J);
        Values^[J] := Last;
      end;
    Count := J + 1;
  end;
end;

function TIntegerList.BinarySearch(const value : Integer): Integer;
var
   found : Boolean;
begin
   Result:=BinarySearch(value, False, found);
end;

function TIntegerList.BinarySearch(const value : Integer; returnBestFit : Boolean;
                                   var found : Boolean): Integer;
var
   index : Integer;
   min, max, mid : Integer;
   intList : PIntegerVector;
begin
   // Assume we won't find it
   found:=False;
   // If the Data is empty, we won't find the sought value!
   if Count=0 then begin
      Result:=-1;
      Exit;
   end;

   min:=-1; // ONE OFF!
   max:=Count; // ONE OFF!

   // We now know that Min and Max AREN'T the values!
   index:=-1;
   intList:=Data;
   repeat
      // Find the middle of the current scope
      mid:=(min+max) shr 1;
      // Reduce the search scope by half
      if intList[mid]<=value then begin
         // Is this the one?
         if intList[mid]=value then begin
            index:=mid;
            found:=True;
            Break;
         end else min:=mid;
      end else max:=mid;
   until min+1=max;

   if returnBestFit then begin
      if index>=0 then
         Result:=index
      else Result:=min;
   end else Result:=index;
end;

function TIntegerList.AddSorted(const value : Integer; const ignoreDuplicates : Boolean): Integer;
var
   index : Integer;
   found : Boolean;
begin
   index:=BinarySearch(value, True, found);
   if ignoreDuplicates and Found then
      Result:=-1
   else begin
      Insert(index+1, Value);
      Result:=index+1;
   end;
end;

procedure TIntegerList.RemoveSorted(const value : Integer);
var
   index : Integer;
begin
   index:=BinarySearch(value);
   if index>=0 then
      Delete(index);
end;

procedure TIntegerList.Offset(delta : Integer);
var
   i : Integer;
   locList : PIntegerVector;
begin
   locList:=Data;
   for i:=0 to Count-1 do
      locList[i]:=locList[i]+delta;
end;

procedure TIntegerList.Offset(delta : Integer; const base, nb : Integer);
var
   i : Integer;
   locList : PIntegerVector;
begin
   locList:=Data;
   for i:=base to base+nb-1 do
      locList[i]:=locList[i]+delta;
end;

{ @routine $4AA724 TSingleList_Create }
constructor TSingleList.Create;
begin
  FItemSize := SizeOf(Single);
  inherited Create;
  FGrowthDelta := 16;
end;
{ @end $4AA724 }

{ @routine $4AA768 TSingleList_Assign }
procedure TSingleList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TSingleList then
      System.Move(TSingleList(Src).FList^, FList^, Count * SizeOf(Single));
  end
  else
    Clear;
end;
{ @end $4AA768 }

{ @routine $4AA7AC TSingleList_Add }
function TSingleList.Add(Value: Single): Integer;
begin
  Result := Count;
  if Result = FCapacity then
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  FList^[Result] := Value;
  Inc(Count);
end;
{ @end $4AA7AC }

{ @routine $4AA7E0 TSingleList_Get }
function TSingleList.Get(Index: Integer): Single;
begin
  Result := FList^[Index];
end;
{ @end $4AA7E0 }

procedure TSingleList.Insert(Index : Integer; const Item : Single);
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(Count));
{$ENDIF}
   if Count=FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity+FGrowthDelta){$ENDIF};
   if Index<Count then
      System.Move(FList[Index], FList[Index + 1],
                  (Count-Index)*SizeOf(Single));
   FList[Index]:=Item;
   Inc(Count);
end;

procedure TSingleList.Put(Index : Integer; const Item : Single);
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(Count));
{$ENDIF}
   FList[Index] := Item;
end;

{ @routine $4AA7F0 TSingleList_SetCapacity }
procedure TSingleList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  FList := PListSingles(FBaseList);
end;
{ @end $4AA7F0 }

procedure TSingleList.Push(const val : Single);
begin
   Add(val);
end;

function TSingleList.Pop: Single;
begin
   if Count>0 then begin
      Result:=Get(Count-1);
      Delete(Count-1);
   end else Result:=0;
end;

procedure TSingleList.AddSerie(aBase, aDelta : Single; aCount : Integer);
var
   list : PSingle;
   i : Integer;
begin
   if aCount<=0 then Exit;
   AdjustCapacityToAtLeast(Count+aCount);
   list:=@FList[Count];
   for i:=Count to Count+aCount-1 do begin
      list^:=aBase;
      Inc(list);
      aBase:=aBase+aDelta;
   end;
   Count:=Count+aCount;
end;

procedure TSingleList.Offset(delta : Single);
begin
   OffsetFloatArray(PFloatVector(FList), Count, delta);
end;

procedure TSingleList.Offset(const delta : TSingleList);
begin
   if Count=delta.Count then
      OffsetFloatArray(PFloatVector(FList), PFloatVector(delta.FList), Count)
   else raise Exception.Create('SingleList count do not match');
end;

procedure TSingleList.Scale(factor : Single);
begin
   ScaleFloatArray(PFloatVector(FList), Count, factor);
end;

procedure TSingleList.Sqr;
var
   i : Integer;
   locList : PListSingles;
begin
   locList:=FList;
   for i:=0 to Count-1 do
      locList[i]:=locList[i]*locList[i];
end;

procedure TSingleList.Sqrt;
var
   i : Integer;
   locList : PListSingles;
begin
   locList:=FList;
   for i:=0 to Count-1 do
      locList[i]:=System.Sqrt(locList[i]);
end;

function TSingleList.Sum : Single;
function ComputeSum(list : PSingleArrayList; nb : Integer) : Single; {$IFNDEF CPUX86_64}register;{$ENDIF}
{$IFDEF CPUX86_64}
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to nb - 1 do
    Result := Result + list^[I];
end;
{$ELSE}
   asm
         fld   dword ptr [eax]
   @@Loop:
         dec   edx
         fadd  dword ptr [eax+edx*4]
         jnz   @@Loop
   end;
{$ENDIF}

begin
   if Count > 0 then
      Result := ComputeSum(FList, Count)
   else Result:=0;
end;

{ @routine $4AA804 TByteList_Create }
constructor TByteList.Create;
begin
  FItemSize := SizeOf(Byte);
  inherited Create;
  FGrowthDelta := 16;
end;
{ @end $4AA804 }

{ @routine $4AA848 TByteList_Assign }
procedure TByteList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TByteList then
      System.Move(TByteList(Src).FList^, FList^, Count * SizeOf(Byte));
  end
  else
    Clear;
end;
{ @end $4AA848 }

{ @routine $4AA888 TByteList_Add }
function TByteList.Add(Value: Byte): Integer;
begin
  Result := Count;
  if Result = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  FList^[Result] := Value;
  Inc(Count);
end;
{ @end $4AA888 }

function TByteList.Get(Index : Integer): Byte;
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(Count));
{$endif}
   Result:=FList[Index];
end;

procedure TByteList.Insert(Index : Integer; const Item : Byte);
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(Count));
{$ENDIF}
   if Count=FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity+FGrowthDelta){$ENDIF};
   if Index<Count then
      System.Move(FList[Index], FList[Index+1],
                  (Count-Index)*SizeOf(Byte));
   FList[Index]:=Item;
   Inc(Count);
end;

{ @routine $4AA8B4 TByteList_Put }
procedure TByteList.Put(Index: Integer; Value: Byte);
begin
  FList^[Index] := Value;
end;
{ @end $4AA8B4 }

{ @routine $4AA8BC TByteList_SetCapacity }
procedure TByteList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  FList := PListBytes(FBaseList);
end;
{ @end $4AA8BC }

{ @routine $4AA8D0 TQuaternionList_Create }
constructor TQuaternionList.Create;
begin
  FItemSize := SizeOf(TQuaternion);
  inherited Create;
  FGrowthDelta := 16;
end;
{ @end $4AA8D0 }

{ @routine $4AA914 TQuaternionList_Assign }
procedure TQuaternionList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TQuaternionList then
      System.Move(TQuaternionList(Src).FList^, FList^, Count * SizeOf(TQuaternion));
  end
  else
    Clear;
end;
{ @end $4AA914 }

{ @routine $4AA958 TQuaternionList_Add }
function TQuaternionList.Add(const Value: TQuaternion): Integer;
begin
  Result := Count;
  if Result = FCapacity then
    {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  FList^[Result] := Value;
  Inc(Count);
end;
{ @end $4AA958 }

function TQuaternionList.Add(const item : TAffineVector; w : Single): Integer;
begin
   Result:=Add(QuaternionMake(item, w));
end;

{ @routine $4AA990 TQuaternionList_AddComponents }
function TQuaternionList.Add(X, Y, Z, W: Single): Integer; // @identity AddComponents
begin
  Result := Add(QuaternionMake([X, Y, Z], W));
end;
{ @end $4AA990 }

{ @routine $4AA9D0 TQuaternionList_Get }
function TQuaternionList.Get(Index: Integer): TQuaternion;
begin
  Result := FList^[Index];
end;
{ @end $4AA9D0 }

procedure TQuaternionList.Insert(Index: Integer; const Item: TQuaternion);
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(Count));
{$ENDIF}
   if Count = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
   if Index < Count then
      System.Move(FList[Index], FList[Index + 1],
                  (Count - Index) * SizeOf(TQuaternion));
   FList[Index] := Item;
   Inc(Count);
end;

{ @routine $4AA9E8 TQuaternionList_Put }
procedure TQuaternionList.Put(Index: Integer; const Value: TQuaternion);
begin
  FList^[Index] := Value;
end;
{ @end $4AA9E8 }

{ @routine $4AAA00 TQuaternionList_SetCapacity }
procedure TQuaternionList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  FList := PListQuaternions(FBaseList);
end;
{ @end $4AAA00 }

procedure TQuaternionList.Push(const val : TQuaternion);
begin
   Add(val);
end;

function TQuaternionList.Pop: TQuaternion;
begin
   if Count>0 then begin
      Result:=Get(Count-1);
      Delete(Count-1);
   end else Result:=IdentityQuaternion;
end;

function TQuaternionList.IndexOf(const item : TQuaternion): Integer;
var
   i : Integer;
   curItem : PQuaternion;
begin
   for i:=0 to Count-1 do begin
      curItem:=@FList[i];
      if     (item.RealPart=curItem.RealPart)
         and VectorEquals(item.ImagPart, curItem.ImagPart) then begin
         Result:=i;
         Exit;
      end;
   end;
   Result:=-1;
end;

function TQuaternionList.FindOrAdd(const item : TQuaternion): Integer;
begin
   Result:=IndexOf(item);
   if Result<0 then Result:=Add(item);
end;

{ @routine $4AAA14 TQuaternionList_Lerp }
procedure TQuaternionList.Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single);
var
  I: Integer;
begin
  if (List1 is TQuaternionList) and (List2 is TQuaternionList) then
  begin
    SetCapacity(List1.Count);
    Count := List1.Count;
    for I := 0 to Count - 1 do
      Put(I, QuaternionSlerp(TQuaternionList(List1)[I], TQuaternionList(List2)[I], LerpFactor));
  end;
end;
{ @end $4AAA14 }

{ @routine $4AAAF0 TQuaternionList_Combine }
procedure TQuaternionList.Combine(const List2: TBaseVectorList; Factor: Single);

  // @nested $4AAAB0 CombineQuaternion
  procedure CombineQuaternion(var Left: TQuaternion; const Right: TQuaternion; Amount: Single); // @addr $4AAAB0
  begin
    Left := QuaternionMultiply(Left, QuaternionSlerp(IdentityQuaternion, Right, Amount));
  end;

var
  I: Integer;
begin
  if List2 is TQuaternionList then
    for I := 0 to Count - 1 do
      CombineQuaternion(PQuaternion(GetItemAddress(I))^, PQuaternion(List2.GetItemAddress(I))^, Factor)
  else
    inherited;
end;
{ @end $4AAAF0 }

{ @routine $4AAB54 TPtrList_Create }
constructor TPtrList.Create;
begin
  FItemSize := SizeOf(Pointer);
  inherited Create;
  FGrowthDelta := 16;
end;
{ @end $4AAB54 }

{ @routine $4AAB98 TPtrList_Assign }
procedure TPtrList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TPtrList then
      System.Move(TPtrList(Src).Data^, Data^, Count * SizeOf(Pointer));
  end
  else
    Clear;
end;
{ @end $4AAB98 }

function TPtrList.Add(Value: Pointer): Integer;
begin
  Result := Count;
  if Result = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  Data^[Result] := Value;
  Inc(Count);
end;

function TPtrList.AddNC(Value: Pointer): Integer;
begin
  Result := Count;
  Data^[Result] := Value;
  Inc(Count);
end;

procedure TPtrList.Add(const Values: TPtrList);
begin
  if Assigned(Values) and (Values.Count > 0) then
  begin
    if Count + Values.Count > FCapacity then {$IFDEF FPC}GrowCapacity(Count + Values.Count){$ELSE}SetCapacity(Count + Values.Count){$ENDIF};
    System.Move(Values.Data^[0], Data^[Count], Values.Count * SizeOf(Pointer));
    Inc(Count, Values.Count);
  end;
end;

function TPtrList.Get(Index: Integer): Pointer;
begin
  Result := Data^[Index];
end;

procedure TPtrList.Insert(Index: Integer; Value: Pointer);
begin
  if Count = FCapacity then {$IFDEF FPC}Grow{$ELSE}SetCapacity(FCapacity + FGrowthDelta){$ENDIF};
  if Index < Count then System.Move(Data^[Index], Data^[Index + 1], (Count - Index) * SizeOf(Pointer));
  Data^[Index] := Value;
  Inc(Count);
end;

procedure TPtrList.Remove(Value: Pointer);
var
   i : Integer;
begin
   for i:=0 to Count-1 do begin
      if Data[i]=Value then begin
         System.Move(Data[i+1], Data[i], (Count-1-i)*SizeOf(Pointer));
         Dec(Count);
         Break;
      end;
   end;
end;

procedure TPtrList.Put(Index: Integer; Value: Pointer);
begin
  Data^[Index] := Value;
end;

{ @routine $4AABDC TPtrList_SetCapacity }
procedure TPtrList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  Data := PPointerList(FBaseList);
end;
{ @end $4AABDC }

procedure TPtrList.Push(Value: Pointer);
begin
  Add(Value);
end;

function TPtrList.Pop: Pointer;
begin
  if Count > 0 then
  begin
    Result := Data^[Count - 1];
    Delete(Count - 1);
  end
  else Result := nil;
end;

procedure TPtrList.AddPointers(const First: PPointer; N: Integer);
begin
  if N < 1 then Exit;
  AdjustCapacityToAtLeast(Count + N);
  System.Move(First^, Data^[Count], N * SizeOf(Pointer));
  Inc(Count, N);
end;

procedure TPtrList.AddPointers(const Values: TPtrList);
begin
  if Assigned(Values) then AddPointers(@Values.Data^[0], Values.Count);
end;

procedure TPtrList.AddPointers(const Values: array of Pointer);
var
  N: Integer;
begin
  N := Length(Values);
  if N > 0 then AddPointers(@Values[0], N);
end;

function TPtrList.IndexOf(Value: Pointer): Integer;
{$IFDEF CPUX86_64}
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Data^[I] = Value then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;
{$ELSE}
begin
  Result := IntegerSearch(Integer(Value), PIntegerVector(Data), Count);
end;
{$ENDIF}

// @unit-initialization $4AAC20
// @unit-finalization $4AABF0
initialization
end.
