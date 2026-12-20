unit OSWVectorLists;
{$I oc3.inc}

{ Ported from this repository's decomp/ recovery and the game binary (0x4A917C..0x4AAC20).
  Class layouts from port/decl/OSWVectorLists.pas (fields made public for the units that read them directly;
  order and types unchanged). Virtual slots follow the native VMTs: TBaseList $40 SetCapacity; TBaseVectorList
  $44 GetExtents, $48 Sum, $4C Normalize, $50 MaxSpacing, $54 Translate(vector), $58 Translate(list),
  $5C TranslateInv, $60 Lerp (abstract), $64 AngleLerp, $68 Combine. }

interface

uses SysUtils, Classes, OSWVectorTypes, OSWPersistentClasses;

type
  TBaseListOption = (bloExternalMemory, bloSetCountResetsMemory);
  TBaseListOptions = set of TBaseListOption;

  TAffineVectorArray = array[0..MaxInt shr 4] of TAffineVector;
  PAffineVectorArray = ^TAffineVectorArray;
  TVectorArray = array[0..MaxInt shr 5] of TVector;
  PVectorArray = ^TVectorArray;
  TSingleArrayList = array[0..MaxInt shr 4] of Single;
  PSingleArrayList = ^TSingleArrayList;
  TMatrixArray = array[0..MaxInt shr 7] of TMatrix;
  PMatrixArray = ^TMatrixArray;
  TTexPointArray = array[0..MaxInt shr 4] of TTexPoint;
  PTexPointArray = ^TTexPointArray;
  TQuaternionArray = array[0..MaxInt shr 5] of TQuaternion;
  PQuaternionArray = ^TQuaternionArray;
  PQuaternion = ^TQuaternion;
  PAffineVector = ^TAffineVector;

  TBaseList = class(TPersistentObject)
  public
    FCount: Integer;                             { 08 }
    FCapacity: Integer;                          { 0C }
    FGrowthDelta: Integer;                       { 10 }
    FBufferItem: PByteArray;                     { 14 }
    FOptions: TBaseListOptions;                  { 18 }
    FClearReleasesMemory: Boolean;               { 19 }
    FBaseList: PByteArray;                       { 1C }
    FItemSize: Integer;                          { 20 }
  public
    constructor Create; override;                                    { 0x4A943C }
    destructor Destroy; override;                                    { 0x4A9484 }
    procedure Assign(Src: TPersistent); override;                    { 0x4A94CC }
    procedure WriteToFiler(Writer: TVirtualWriter); override;        { 0x4A950C }
    procedure ReadFromFiler(Reader: TVirtualReader); override;       { 0x4A9554 }
    procedure SetCapacity(NewCapacity: Integer); virtual;            { slot $40, 0x4A95FC }
    procedure Sub_004A95B4(Val: Integer);                            { SetCount }
    procedure Sub_004A95FC(NewCapacity: Integer);                    { SetCapacity (virtual call) }
    procedure Sub_004A962C(NbVals: Cardinal);                        { AddNulls }
    procedure Sub_004A9670(const Size: Integer);                     { AdjustCapacityToAtLeast }
    function Sub_004A967C: Integer;                                  { DataSize }
    function Sub_004A9688: PByteArray;                               { BufferItem }
    procedure Sub_004A96A4(const Val: Boolean);                      { SetSetCountResetsMemory }
    procedure Sub_004A96B8;                                          { Flush }
    procedure Sub_004A96C4;                                          { Clear }
    procedure Sub_004A96E8(Index: Integer);                          { Delete }
    procedure Sub_004A9728(Index: Integer; NbVals: Cardinal);        { DeleteItems }
    procedure Sub_004A9770(Index1, Index2: Integer);                 { Exchange }
    procedure Sub_004A97EC;                                          { Reverse }
    procedure Clear;
    procedure Delete(Index: Integer);
    procedure Exchange(Index1, Index2: Integer);
    function GetCount: Integer;
    procedure SetCount(Val: Integer);
    procedure SetCRM(Value: Boolean);
    property Count: Integer read FCount write Sub_004A95B4;
    property Capacity: Integer read FCapacity write SetCapacity;
    property GrowthDelta: Integer read FGrowthDelta write FGrowthDelta;
    property ClearReleasesMemory: Boolean read FClearReleasesMemory write FClearReleasesMemory;
    property SetCountResetsMemory: Boolean write Sub_004A96A4;
    property ItemSize: Integer read FItemSize;
  end;

  TBaseVectorList = class(TBaseList)
  public
    procedure WriteToFiler(Writer: TVirtualWriter); override;        { 0x4A9810 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;       { 0x4A9828 }
    procedure GetExtents(var Min, Max: TAffineVector); virtual;      { $44, 0x4A9850 }
    function Sum: TAffineVector; virtual;                            { $48, 0x4A9908 }
    procedure Normalize; virtual;                                    { $4C, 0x4A994C }
    function MaxSpacing(List2: TBaseVectorList): Single; virtual;    { $50, 0x4A9974 }
    procedure Translate(const Delta: TAffineVector); overload; virtual;  { $54, 0x4A99D0 }
    procedure Translate(const Delta: TBaseVectorList); overload; virtual; { $58, 0x4A99FC }
    procedure TranslateInv(const Delta: TBaseVectorList); virtual;   { $5C, 0x4A9A34 }
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); virtual; abstract; { $60 }
    procedure AngleLerp(const List1, List2: TBaseVectorList; LerpFactor: Single); virtual; { $64, 0x4A9A6C }
    procedure Combine(const List2: TBaseVectorList; Factor: Single); virtual; { $68, 0x4A9B38 }
    function Sub_004A9B78(Index: Integer): Pointer;                  { GetItemAddress }
    property ItemAddress[Index: Integer]: Pointer read Sub_004A9B78;
  end;

  TAffineVectorList = class(TBaseVectorList)
  public
    FList: PAffineVectorArray;                   { 24 }
  public
    constructor Create; override;                                    { 0x4A9B84 }
    procedure Assign(Src: TPersistent); override;                    { 0x4A9BC8 }
    procedure SetCapacity(NewCapacity: Integer); override;           { 0x4A9E84 }
    procedure Translate(const Delta: TAffineVector); overload; override; { 0x4A9EE0 }
    procedure Normalize; override;                                   { 0x4A9FEC }
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); override; { 0x4AA054 }
    function Sub_004A9C10(const Item: TAffineVector): Integer;       { Add }
    procedure Sub_004A9C50(const I1, I2, I3: TAffineVector);         { Add (3) }
    function Sub_004A9CDC(const TexPoint: TTexPoint): Integer;       { Add (tex point, z = 0) }
    function Sub_004A9D04(X, Y, Z: Single): Integer;                 { Add (x, y, z) }
    procedure Sub_004A9D4C(AList: TAffineVectorList);                { Add (list) }
    function Sub_004A9D98(Index: Integer): TAffineVector;            { Get }
    procedure Sub_004A9DB8(Index: Integer; const Item: TAffineVector); { Insert }
    function Sub_004A9E20(const Item: TAffineVector): Integer;       { IndexOf }
    procedure Sub_004A9E64(Index: Integer; const Item: TAffineVector); { Put }
    procedure Sub_004A9E98(const Val: TAffineVector);                { Push }
    function Sub_004A9EA0: TAffineVector;                            { Pop }
    procedure Sub_004A9EF0(Index: Integer; const Delta: TAffineVector); { TranslateItem }
    procedure Sub_004A9F04(Index: Integer; const V: TAffineVector; F: Single); { CombineItem }
    procedure Sub_004A9F20(const M: TMatrix);                        { TransformAsPoints }
    procedure Sub_004A9F74(const M: TMatrix);                        { TransformAsVectors }
    procedure Sub_004A9F98(const M: TAffineMatrix);                  { TransformAsVectors (affine) }
    procedure Sub_004A9FF8;                                          { normalize, null -> XVector }
    procedure Sub_004AA0B4(const Factors: TAffineVector);            { Scale }
    function Add(const Item: TAffineVector): Integer;
    function Get(Index: Integer): TAffineVector;
    property List: PAffineVectorArray read FList;
    property Items[Index: Integer]: TAffineVector read Sub_004A9D98 write Sub_004A9E64; default;
  end;

  TVectorList = class(TBaseVectorList)
  public
    FList: PVectorArray;                         { 24 }
  public
    constructor Create; override;                                    { 0x4AA0E0 }
    procedure Assign(Src: TPersistent); override;                    { 0x4AA124 }
    procedure SetCapacity(NewCapacity: Integer); override;           { 0x4AA250 }
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); override; { 0x4AA2A4 }
    function Sub_004AA168(const Item: TVector): Integer;             { Add }
    function Sub_004AA1A0(const Item: TAffineVector; W: Single): Integer; { Add (affine, w) }
    function Sub_004AA1CC(X, Y, Z, W: Single): Integer;              { Add (x, y, z, w) }
    function Sub_004AA1FC(const Item: TAffineVector): Integer;       { AddPoint }
    function Sub_004AA220(Index: Integer): TVector;                  { Get }
    procedure Sub_004AA238(Index: Integer; const Item: TVector);     { Put }
    procedure Sub_004AA264(const Val: TVector);                      { Push }
    function Sub_004AA26C: TVector;                                  { Pop }
    function Add(const Item: TVector): Integer;
    function Get(Index: Integer): TVector;
    property List: PVectorArray read FList;
    property Items[Index: Integer]: TVector read Sub_004AA220 write Sub_004AA238; default;
  end;

  TMatrixList = class(TBaseVectorList)
  public
    FList: PMatrixArray;                         { 24 }
  public
    constructor Create; override;                                    { 0x4AA304 }
    procedure Assign(Src: TPersistent); override;                    { 0x4AA348 }
    procedure SetCapacity(NewCapacity: Integer); override;           { 0x4AA3E4 }
    function Sub_004AA38C(const M: TMatrix): Integer;                { Add }
    function Sub_004AA3C8(Index: Integer): TMatrix;                  { Get }
    property List: PMatrixArray read FList;
    property Items[Index: Integer]: TMatrix read Sub_004AA3C8; default;
  end;

  TTexPointList = class(TBaseList)
  public
    FList: PTexPointArray;                       { 24 }
  public
    constructor Create; override;                                    { 0x4AA3F8 }
    procedure Assign(Src: TPersistent); override;                    { 0x4AA43C }
    procedure SetCapacity(NewCapacity: Integer); override;           { 0x4AA4D0 }
    function Sub_004AA480(S, T: Single): Integer;                    { Add }
    function Sub_004AA4BC(Index: Integer): TTexPoint;                { Get }
    property List: PTexPointArray read FList;
    property Items[Index: Integer]: TTexPoint read Sub_004AA4BC; default;
  end;

  TIntegerList = class(TBaseList)
  public
    FList: PIntegerArray;                        { 24 }
  public
    constructor Create; override;                                    { 0x4AA4E4 }
    procedure Assign(Src: TPersistent); override;                    { 0x4AA528 }
    procedure SetCapacity(NewCapacity: Integer); override;           { 0x4AA66C }
    function Sub_004AA56C(const Item: Integer): Integer;             { Add }
    procedure Sub_004AA598(const I1, I2: Integer);                   { Add (2) }
    procedure Sub_004AA5D0(const I1, I2, I3: Integer);               { Add (3) }
    function Sub_004AA618(Index: Integer): Integer;                  { Get }
    procedure Sub_004AA620(const Item: Integer);                     { Remove }
    procedure Sub_004AA664(Index: Integer; const Item: Integer);     { Put }
    procedure Sub_004AA680(const Val: Integer);                      { Push }
    function Sub_004AA688: Integer;                                  { Pop }
    procedure Sub_004AA6A8(ABase, ADelta, ACount: Integer);          { AddSerie }
    function Sub_004AA714(Item: Integer): Integer;                   { IndexOf }
    function Add(const Item: Integer): Integer;
    function Get(Index: Integer): Integer;
    property List: PIntegerArray read FList;
    property Items[Index: Integer]: Integer read Sub_004AA618 write Sub_004AA664; default;
  end;

  TSingleList = class(TBaseList)
  public
    FList: PSingleArrayList;                     { 24 }
  public
    constructor Create; override;                                    { 0x4AA724 }
    procedure Assign(Src: TPersistent); override;                    { 0x4AA768 }
    procedure SetCapacity(NewCapacity: Integer); override;           { 0x4AA7F0 }
    function Sub_004AA7AC(const Item: Single): Integer;              { Add }
    function Sub_004AA7E0(Index: Integer): Single;                   { Get }
    function Add(const Item: Single): Integer;
    function Get(Index: Integer): Single;
    property List: PSingleArrayList read FList;
    property Items[Index: Integer]: Single read Sub_004AA7E0; default;
  end;

  TByteList = class(TBaseList)
  public
    FList: PByteArray;                           { 24 }
  public
    constructor Create; override;                                    { 0x4AA804 }
    procedure Assign(Src: TPersistent); override;                    { 0x4AA848 }
    procedure SetCapacity(NewCapacity: Integer); override;           { 0x4AA8BC }
    function Sub_004AA888(const Item: Byte): Integer;                { Add }
    procedure Sub_004AA8B4(Index: Integer; const Item: Byte);        { Put }
    property List: PByteArray read FList;
  end;

  TQuaternionList = class(TBaseVectorList)
  public
    FList: PQuaternionArray;                     { 24 }
  public
    constructor Create; override;                                    { 0x4AA8D0 }
    procedure Assign(Src: TPersistent); override;                    { 0x4AA914 }
    procedure SetCapacity(NewCapacity: Integer); override;           { 0x4AAA00 }
    procedure Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single); override; { 0x4AAA14 }
    procedure Combine(const List2: TBaseVectorList; Factor: Single); override; { 0x4AAAF0 }
    function Sub_004AA958(const Item: TQuaternion): Integer;         { Add }
    function Sub_004AA990(X, Y, Z, W: Single): Integer;              { Add (QuaternionMake([x, y, z], w)) }
    function Sub_004AA9D0(Index: Integer): TQuaternion;              { Get }
    procedure Sub_004AA9E8(Index: Integer; const Item: TQuaternion); { Put }
    property List: PQuaternionArray read FList;
    property Items[Index: Integer]: TQuaternion read Sub_004AA9D0 write Sub_004AA9E8; default;
  end;

  TPtrList = class(TBaseList)
  public
    FList: PPointerList;                         { 24 }
  public
    constructor Create; override;                                    { 0x4AAB54 }
    procedure Assign(Src: TPersistent); override;                    { 0x4AAB98 }
    procedure SetCapacity(NewCapacity: Integer); override;           { 0x4AABDC }
    property List: PPointerList read FList;
  end;

{ 0x4A917C QuickSortLists (single keys, objects in a TList) }
procedure Sub_004A917C(StartIndex, EndIndex: Integer; RefList: TSingleList; ObjList: TList);
{ 0x4A9254 FastQuickSortLists (keys compared as 32-bit integers) }
procedure Sub_004A9254(StartIndex, EndIndex: Integer; RefList: TSingleList; ObjList: TPersistentObjectList);
{ 0x4A9348 FastQuickSortLists (integer keys) }
procedure Sub_004A9348(StartIndex, EndIndex: Integer; RefList: TIntegerList; ObjList: TPersistentObjectList);
{ 0x4AA6F8 IntegerSearch }
function Sub_004AA6F8(Item: Integer; List: PIntegerArray; Count: Integer): Integer;
{ 0x4AAAB0 CombineQuaternion }
procedure Sub_004AAAB0(var Q1: TQuaternion; const Q2: TQuaternion; Factor: Single);

implementation

uses OSWGeometry;

const
  { 0x4A9480: default options of a new list }
  cDefaultListOptions: TBaseListOptions = [bloSetCountResetsMemory];
  { 0x8F4C30 / 0x8F4C34 (1e50 / -1e50 stored as Single: +INF / -INF) }
  cBigValueBits: LongWord = $7F800000;
  cSmallValueBits: LongWord = $FF800000;

{ standalone }

{ 0x4A917C }
procedure Sub_004A917C(StartIndex, EndIndex: Integer; RefList: TSingleList; ObjList: TList);
var
  I, J: Integer;
  P: Single;
begin
  if EndIndex - StartIndex > 1 then
  begin
    repeat
      I := StartIndex;
      J := EndIndex;
      P := RefList.FList^[(I + J) shr 1];
      repeat
        while RefList.FList^[I] < P do Inc(I);
        while RefList.FList^[J] > P do Dec(J);
        if I <= J then
        begin
          RefList.Sub_004A9770(I, J);
          ObjList.Exchange(I, J);
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if StartIndex < J then
        Sub_004A917C(StartIndex, J, RefList, ObjList);
      StartIndex := I;
    until I >= EndIndex;
  end
  else if EndIndex - StartIndex > 0 then
  begin
    P := RefList.FList^[StartIndex];
    if RefList.FList^[EndIndex] < P then
    begin
      RefList.Sub_004A9770(StartIndex, EndIndex);
      ObjList.Exchange(StartIndex, EndIndex);
    end;
  end;
end;

procedure FastSortInts(StartIndex, EndIndex: Integer; RefInts: PIntegerArray; ObjList: TPersistentObjectList);
var
  I, J, P: Integer;
  Temp: Integer;
  TempObj: TObject;
  Objs: PPointerObjectList;
begin
  if StartIndex + 1 < EndIndex then
  begin
    repeat
      I := StartIndex;
      J := EndIndex;
      P := RefInts^[(I + J) shr 1];
      repeat
        while RefInts^[I] < P do Inc(I);
        while RefInts^[J] > P do Dec(J);
        if I <= J then
        begin
          Temp := RefInts^[I];
          RefInts^[I] := RefInts^[J];
          RefInts^[J] := Temp;
          Objs := ObjList.List;
          TempObj := Objs^[I];
          Objs^[I] := Objs^[J];
          Objs^[J] := TempObj;
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if StartIndex < J then
        FastSortInts(StartIndex, J, RefInts, ObjList);
      StartIndex := I;
    until I >= EndIndex;
  end
  else if EndIndex > StartIndex then
  begin
    if RefInts^[EndIndex] < RefInts^[StartIndex] then
    begin
      I := EndIndex;
      J := StartIndex;
      Temp := RefInts^[I];
      RefInts^[I] := RefInts^[J];
      RefInts^[J] := Temp;
      Objs := ObjList.List;
      TempObj := Objs^[I];
      Objs^[I] := Objs^[J];
      Objs^[J] := TempObj;
    end;
  end;
end;

{ 0x4A9254 }
procedure Sub_004A9254(StartIndex, EndIndex: Integer; RefList: TSingleList; ObjList: TPersistentObjectList);
begin
  FastSortInts(StartIndex, EndIndex, PIntegerArray(RefList.FList), ObjList);
end;

{ 0x4A9348 }
procedure Sub_004A9348(StartIndex, EndIndex: Integer; RefList: TIntegerList; ObjList: TPersistentObjectList);
begin
  FastSortInts(StartIndex, EndIndex, RefList.FList, ObjList);
end;

{ 0x4AA6F8 (REPNE SCASD) }
function Sub_004AA6F8(Item: Integer; List: PIntegerArray; Count: Integer): Integer;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if List^[I] = Item then
    begin
      Result := I;
      Exit;
    end;
  Result := -1;
end;

{ 0x4AAAB0 }
procedure Sub_004AAAB0(var Q1: TQuaternion; const Q2: TQuaternion; Factor: Single);
begin
  Q1 := Sub_004A5E6C(Q1, Sub_004A6FA4(IdentityQuaternion, Q2, Factor));
end;

{ TBaseList }

{ 0x4A943C }
constructor TBaseList.Create;
begin
  FClearReleasesMemory := True;
  inherited Create;
  FOptions := cDefaultListOptions;
end;

{ 0x4A9484 }
destructor TBaseList.Destroy;
begin
  if Self <> nil then
  begin
    Sub_004A95B4(0);
    SetCapacity(0);
  end;
  if FBufferItem <> nil then
    FreeMem(FBufferItem);
  inherited Destroy;
end;

{ 0x4A94CC }
procedure TBaseList.Assign(Src: TPersistent);
begin
  if Src is TBaseList then
  begin
    SetCapacity(TBaseList(Src).FCount);
    FGrowthDelta := TBaseList(Src).FGrowthDelta;
    FCount := FCapacity;
  end
  else
    inherited;
end;

{ 0x4A950C }
procedure TBaseList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteInteger(FCount);
  Writer.WriteInteger(FItemSize);
  if FCount > 0 then
    Writer.Write(FBaseList^[0], FCount * FItemSize);
end;

{ 0x4A9554 }
procedure TBaseList.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion = 0 then
  begin
    FCount := Reader.ReadInteger;
    FItemSize := Reader.ReadInteger;
    SetCapacity(FCount);
    if FCount > 0 then
      Reader.Read(FBaseList^[0], FCount * FItemSize);
  end
  else
    RaiseFilerException(ArchiveVersion);
end;

{ 0x4A95B4 SetCount }
procedure TBaseList.Sub_004A95B4(Val: Integer);
begin
  if Val > FCapacity then
    SetCapacity(Val);
  if (Val > FCount) and (bloSetCountResetsMemory in FOptions) then
    FillChar(PByte(PByte(FBaseList) + FItemSize * FCount)^, (Val - FCount) * FItemSize, 0);
  FCount := Val;
end;

{ 0x4A95FC }
procedure TBaseList.SetCapacity(NewCapacity: Integer);
begin
  if NewCapacity <> FCapacity then
  begin
    if bloExternalMemory in FOptions then
    begin
      Exclude(FOptions, bloExternalMemory);
      FBaseList := nil;
    end;
    ReallocMem(FBaseList, NewCapacity * FItemSize);
    FCapacity := NewCapacity;
  end;
end;

procedure TBaseList.Sub_004A95FC(NewCapacity: Integer);
begin
  SetCapacity(NewCapacity);
end;

{ 0x4A962C AddNulls }
procedure TBaseList.Sub_004A962C(NbVals: Cardinal);
begin
  if Integer(NbVals) + FCount > FCapacity then
    SetCapacity(Integer(NbVals) + FCount);
  FillChar(PByte(PByte(FBaseList) + FCount * FItemSize)^, Integer(NbVals) * FItemSize, 0);
  FCount := FCount + Integer(NbVals);
end;

{ 0x4A9670 }
procedure TBaseList.Sub_004A9670(const Size: Integer);
begin
  if Size > FCapacity then
    SetCapacity(Size);
end;

{ 0x4A967C }
function TBaseList.Sub_004A967C: Integer;
begin
  Result := FItemSize * FCount;
end;

{ 0x4A9688 }
function TBaseList.Sub_004A9688: PByteArray;
begin
  if FBufferItem = nil then
    GetMem(FBufferItem, FItemSize);
  Result := FBufferItem;
end;

{ 0x4A96A4 }
procedure TBaseList.Sub_004A96A4(const Val: Boolean);
begin
  if Val then
    Include(FOptions, bloSetCountResetsMemory)
  else
    Exclude(FOptions, bloSetCountResetsMemory);
end;

{ 0x4A96B8 }
procedure TBaseList.Sub_004A96B8;
begin
  if Self <> nil then
    Sub_004A95B4(0);
end;

{ 0x4A96C4 }
procedure TBaseList.Sub_004A96C4;
begin
  if Self <> nil then
  begin
    Sub_004A95B4(0);
    if FClearReleasesMemory then
      SetCapacity(0);
  end;
end;

{ 0x4A96E8 }
procedure TBaseList.Sub_004A96E8(Index: Integer);
begin
  Dec(FCount);
  if Index < FCount then
    System.Move(PByte(PByte(FBaseList) + (Index + 1) * FItemSize)^, PByte(PByte(FBaseList) + Index * FItemSize)^,
      (FCount - Index) * FItemSize);
end;

{ 0x4A9728 }
procedure TBaseList.Sub_004A9728(Index: Integer; NbVals: Cardinal);
begin
  if NbVals > 0 then
  begin
    if Integer(NbVals) + Index < FCount then
      System.Move(PByte(PByte(FBaseList) + (Integer(NbVals) + Index) * FItemSize)^,
        PByte(PByte(FBaseList) + Index * FItemSize)^, (FCount - Index - Integer(NbVals)) * FItemSize);
    FCount := FCount - Integer(NbVals);
  end;
end;

{ 0x4A9770 }
procedure TBaseList.Sub_004A9770(Index1, Index2: Integer);
var
  Temp: Integer;
  P: PIntegerArray;
begin
  if FItemSize = 4 then
  begin
    P := PIntegerArray(FBaseList);
    Temp := P^[Index1];
    P^[Index1] := P^[Index2];
    P^[Index2] := Temp;
  end
  else
  begin
    System.Move(PByte(PByte(FBaseList) + Index1 * FItemSize)^, Sub_004A9688^, FItemSize);
    System.Move(PByte(PByte(FBaseList) + Index2 * FItemSize)^, PByte(PByte(FBaseList) + Index1 * FItemSize)^, FItemSize);
    System.Move(Sub_004A9688^, PByte(PByte(FBaseList) + Index2 * FItemSize)^, FItemSize);
  end;
end;

{ 0x4A97EC }
procedure TBaseList.Sub_004A97EC;
var
  S, E: Integer;
begin
  S := 0;
  E := FCount - 1;
  while S < E do
  begin
    Sub_004A9770(S, E);
    Inc(S);
    Dec(E);
  end;
end;

procedure TBaseList.Clear;
begin
  Sub_004A96C4;
end;

procedure TBaseList.Delete(Index: Integer);
begin
  Sub_004A96E8(Index);
end;

procedure TBaseList.Exchange(Index1, Index2: Integer);
begin
  Sub_004A9770(Index1, Index2);
end;

function TBaseList.GetCount: Integer;
begin
  Result := FCount;
end;

procedure TBaseList.SetCount(Val: Integer);
begin
  Sub_004A95B4(Val);
end;

procedure TBaseList.SetCRM(Value: Boolean);
begin
  FClearReleasesMemory := Value;
end;

{ TBaseVectorList }

{ 0x4A9810 }
procedure TBaseVectorList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
end;

{ 0x4A9828 }
procedure TBaseVectorList.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion <> 0 then
    RaiseFilerException(ArchiveVersion);
end;

{ 0x4A9850 }
procedure TBaseVectorList.GetExtents(var Min, Max: TAffineVector);
var
  I, K: Integer;
  F: Single;
  Ref: PSingleArrayList;
begin
  Sub_004A2188(Min, PSingle(@cBigValueBits)^, PSingle(@cBigValueBits)^, PSingle(@cBigValueBits)^);
  Sub_004A2188(Max, PSingle(@cSmallValueBits)^, PSingle(@cSmallValueBits)^, PSingle(@cSmallValueBits)^);
  for I := 0 to FCount - 1 do
  begin
    Ref := PSingleArrayList(Sub_004A9B78(I));
    for K := 0 to 2 do
    begin
      F := Ref^[K];
      if F < Min[K] then Min[K] := F;
      if F > Max[K] then Max[K] := F;
    end;
  end;
end;

{ 0x4A9908 }
function TBaseVectorList.Sum: TAffineVector;
var
  I: Integer;
begin
  Result := NullVector;
  for I := 0 to FCount - 1 do
    Sub_004A23F8(Result, PAffineVector(Sub_004A9B78(I))^);
end;

{ 0x4A994C }
procedure TBaseVectorList.Normalize;
var
  I: Integer;
begin
  for I := 0 to FCount - 1 do
    Sub_004A328C(PAffineVector(Sub_004A9B78(I))^);
end;

{ 0x4A9974 }
function TBaseVectorList.MaxSpacing(List2: TBaseVectorList): Single;
var
  I: Integer;
  S: Single;
begin
  Result := 0;
  for I := 0 to FCount - 1 do
  begin
    S := Sub_004A38F4(PAffineVector(Sub_004A9B78(I))^, PAffineVector(List2.Sub_004A9B78(I))^);
    if S > Result then Result := S;
  end;
end;

{ 0x4A99D0 }
procedure TBaseVectorList.Translate(const Delta: TAffineVector);
var
  I: Integer;
begin
  for I := 0 to FCount - 1 do
    Sub_004A23F8(PAffineVector(Sub_004A9B78(I))^, Delta);
end;

{ 0x4A99FC }
procedure TBaseVectorList.Translate(const Delta: TBaseVectorList);
var
  I: Integer;
begin
  for I := 0 to FCount - 1 do
    Sub_004A23F8(PAffineVector(Sub_004A9B78(I))^, PAffineVector(Delta.Sub_004A9B78(I))^);
end;

{ 0x4A9A34 }
procedure TBaseVectorList.TranslateInv(const Delta: TBaseVectorList);
var
  I: Integer;
begin
  for I := 0 to FCount - 1 do
    Sub_004A2630(PAffineVector(Sub_004A9B78(I))^, PAffineVector(Delta.Sub_004A9B78(I))^);
end;

{ 0x4A9A6C }
procedure TBaseVectorList.AngleLerp(const List1, List2: TBaseVectorList; LerpFactor: Single);
var
  I: Integer;
  V: TAffineVector;
begin
  if List1 <> List2 then
  begin
    if LerpFactor = 0 then
      Assign(List1)
    else if LerpFactor = 1 then
      Assign(List2)
    else
    begin
      SetCapacity(List1.FCount);
      FCount := List1.FCount;
      for I := 0 to List1.FCount - 1 do
      begin
        V := Sub_004A2E78(PAffineVector(List1.Sub_004A9B78(I))^, PAffineVector(List2.Sub_004A9B78(I))^, LerpFactor);
        PAffineVector(Sub_004A9B78(I))^ := V;
      end;
    end;
  end
  else
    Assign(List1);
end;

{ 0x4A9B38 }
procedure TBaseVectorList.Combine(const List2: TBaseVectorList; Factor: Single);
var
  I: Integer;
begin
  for I := 0 to FCount - 1 do
    Sub_004A2694(PAffineVector(Sub_004A9B78(I))^, PAffineVector(List2.Sub_004A9B78(I))^, Factor);
end;

{ 0x4A9B78 }
function TBaseVectorList.Sub_004A9B78(Index: Integer): Pointer;
begin
  Result := PByte(FBaseList) + Index * FItemSize;
end;

{ TAffineVectorList }

{ 0x4A9B84 }
constructor TAffineVectorList.Create;
begin
  FItemSize := SizeOf(TAffineVector);
  inherited Create;
  FGrowthDelta := 16;
end;

{ 0x4A9BC8 }
procedure TAffineVectorList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TAffineVectorList then
      System.Move(TAffineVectorList(Src).FList^, FList^, FCount * SizeOf(TAffineVector));
  end
  else
    Sub_004A96C4;
end;

{ 0x4A9C10 }
function TAffineVectorList.Sub_004A9C10(const Item: TAffineVector): Integer;
begin
  Result := FCount;
  if Result = FCapacity then
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[Result] := Item;
  Inc(FCount);
end;

{ 0x4A9C50 }
procedure TAffineVectorList.Sub_004A9C50(const I1, I2, I3: TAffineVector);
begin
  Inc(FCount, 3);
  while FCapacity < FCount do
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[FCount - 3] := I1;
  FList^[FCount - 2] := I2;
  FList^[FCount - 1] := I3;
end;

{ 0x4A9CDC }
function TAffineVectorList.Sub_004A9CDC(const TexPoint: TTexPoint): Integer;
begin
  Result := Sub_004A9C10(Sub_004A2144(TexPoint.S, TexPoint.T, 0));
end;

{ 0x4A9D04 }
function TAffineVectorList.Sub_004A9D04(X, Y, Z: Single): Integer;
begin
  Result := FCount;
  Inc(FCount);
  while FCapacity < FCount do
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[Result][0] := X;
  FList^[Result][1] := Y;
  FList^[Result][2] := Z;
end;

{ 0x4A9D4C }
procedure TAffineVectorList.Sub_004A9D4C(AList: TAffineVectorList);
begin
  if (AList <> nil) and (AList.FCount > 0) then
  begin
    if FCount + AList.FCount > FCapacity then
      SetCapacity(FCount + AList.FCount);
    System.Move(AList.FList^[0], FList^[FCount], AList.FCount * SizeOf(TAffineVector));
    Inc(FCount, AList.FCount);
  end;
end;

{ 0x4A9D98 }
function TAffineVectorList.Sub_004A9D98(Index: Integer): TAffineVector;
begin
  Result := FList^[Index];
end;

{ 0x4A9DB8 }
procedure TAffineVectorList.Sub_004A9DB8(Index: Integer; const Item: TAffineVector);
begin
  if FCount = FCapacity then
    SetCapacity(FCapacity + FGrowthDelta);
  if Index < FCount then
    System.Move(FList^[Index], FList^[Index + 1], (FCount - Index) * SizeOf(TAffineVector));
  FList^[Index] := Item;
  Inc(FCount);
end;

{ 0x4A9E20 }
function TAffineVectorList.Sub_004A9E20(const Item: TAffineVector): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FCount - 1 do
    if Sub_004A3858(Item, FList^[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x4A9E64 }
procedure TAffineVectorList.Sub_004A9E64(Index: Integer; const Item: TAffineVector);
begin
  FList^[Index] := Item;
end;

{ 0x4A9E84 }
procedure TAffineVectorList.SetCapacity(NewCapacity: Integer);
begin
  inherited SetCapacity(NewCapacity);
  FList := PAffineVectorArray(FBaseList);
end;

{ 0x4A9E98 }
procedure TAffineVectorList.Sub_004A9E98(const Val: TAffineVector);
begin
  Sub_004A9C10(Val);
end;

{ 0x4A9EA0 }
function TAffineVectorList.Sub_004A9EA0: TAffineVector;
begin
  if FCount > 0 then
  begin
    Result := Sub_004A9D98(FCount - 1);
    Sub_004A96E8(FCount - 1);
  end
  else
    Result := NullVector;
end;

{ 0x4A9EE0 }
procedure TAffineVectorList.Translate(const Delta: TAffineVector);
begin
  Sub_004A249C(FList, Delta, FCount, FList);
end;

{ 0x4A9EF0 }
procedure TAffineVectorList.Sub_004A9EF0(Index: Integer; const Delta: TAffineVector);
begin
  Sub_004A23F8(FList^[Index], Delta);
end;

{ 0x4A9F04 }
procedure TAffineVectorList.Sub_004A9F04(Index: Integer; const V: TAffineVector; F: Single);
begin
  Sub_004A2784(FList^[Index], V, F);
end;

{ 0x4A9F20 }
procedure TAffineVectorList.Sub_004A9F20(const M: TMatrix);
var
  I: Integer;
  R: TAffineVector;
begin
  for I := 0 to FCount - 1 do
  begin
    R := Sub_004A4910(FList^[I], M);
    FList^[I] := R;
  end;
end;

{ 0x4A9F74 }
procedure TAffineVectorList.Sub_004A9F74(const M: TMatrix);
var
  AM: TAffineMatrix;
begin
  if FCount > 0 then
  begin
    Sub_004A3DB0(AM, M);
    Sub_004A9F98(AM);
  end;
end;

{ 0x4A9F98 }
procedure TAffineVectorList.Sub_004A9F98(const M: TAffineMatrix);
var
  I: Integer;
  R: TAffineVector;
begin
  for I := 0 to FCount - 1 do
  begin
    R := Sub_004A4A50(FList^[I], M);
    FList^[I] := R;
  end;
end;

{ 0x4A9FEC }
procedure TAffineVectorList.Normalize;
begin
  Sub_004A3384(FList, FCount);
end;

{ 0x4A9FF8 }
procedure TAffineVectorList.Sub_004A9FF8;
var
  I: Integer;
begin
  for I := 0 to FCount - 1 do
    if not Sub_004A3858(FList^[I], NullVector) then
      Sub_004A328C(FList^[I])
    else
      FList^[I] := XVector;
end;

{ 0x4AA054 }
procedure TAffineVectorList.Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single);
begin
  if (List1 is TAffineVectorList) and (List2 is TAffineVectorList) then
  begin
    SetCapacity(List1.FCount);
    FCount := List1.FCount;
    Sub_004A3140(TAffineVectorList(List1).FList, TAffineVectorList(List2).FList, LerpFactor, FCount, FList);
  end;
end;

{ 0x4AA0B4 }
procedure TAffineVectorList.Sub_004AA0B4(const Factors: TAffineVector);
var
  I: Integer;
begin
  for I := 0 to FCount - 1 do
    Sub_004A3648(FList^[I], Factors);
end;

function TAffineVectorList.Add(const Item: TAffineVector): Integer;
begin
  Result := Sub_004A9C10(Item);
end;

function TAffineVectorList.Get(Index: Integer): TAffineVector;
begin
  Result := Sub_004A9D98(Index);
end;

{ TVectorList }

{ 0x4AA0E0 }
constructor TVectorList.Create;
begin
  FItemSize := SizeOf(TVector);
  inherited Create;
  FGrowthDelta := 16;
end;

{ 0x4AA124 }
procedure TVectorList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TVectorList then
      System.Move(TVectorList(Src).FList^, FList^, FCount * SizeOf(TVector));
  end
  else
    Sub_004A96C4;
end;

{ 0x4AA168: the original returns the address after the copied item (ESI after MOVSD), not the index }
function TVectorList.Sub_004AA168(const Item: TVector): Integer;
var
  N: Integer;
begin
  N := FCount;
  if N = FCapacity then
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[N] := Item;
  Inc(FCount);
  Result := Integer(PtrUInt(@Item) + SizeOf(TVector));   // PORT: quirk of the original kept
end;

{ 0x4AA1A0 }
function TVectorList.Sub_004AA1A0(const Item: TAffineVector; W: Single): Integer;
begin
  Result := Sub_004AA168(Sub_004A21C8(Item, W));
end;

{ 0x4AA1CC }
function TVectorList.Sub_004AA1CC(X, Y, Z, W: Single): Integer;
begin
  Result := Sub_004AA168(Sub_004A21E8(X, Y, Z, W));
end;

{ 0x4AA1FC }
function TVectorList.Sub_004AA1FC(const Item: TAffineVector): Integer;
begin
  Result := Sub_004AA168(Sub_004A2244(Item));
end;

{ 0x4AA220 }
function TVectorList.Sub_004AA220(Index: Integer): TVector;
begin
  Result := FList^[Index];
end;

{ 0x4AA238 }
procedure TVectorList.Sub_004AA238(Index: Integer; const Item: TVector);
begin
  FList^[Index] := Item;
end;

{ 0x4AA250 }
procedure TVectorList.SetCapacity(NewCapacity: Integer);
begin
  inherited SetCapacity(NewCapacity);
  FList := PVectorArray(FBaseList);
end;

{ 0x4AA264 }
procedure TVectorList.Sub_004AA264(const Val: TVector);
begin
  Sub_004AA168(Val);
end;

{ 0x4AA26C }
function TVectorList.Sub_004AA26C: TVector;
begin
  if FCount > 0 then
  begin
    Result := Sub_004AA220(FCount - 1);
    Sub_004A96E8(FCount - 1);
  end
  else
    Result := NullHmgVector;
end;

{ 0x4AA2A4 }
procedure TVectorList.Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single);
begin
  if (List1 is TVectorList) and (List2 is TVectorList) then
  begin
    SetCapacity(List1.FCount);
    FCount := List1.FCount;
    Sub_004A2FDC(TVectorList(List1).FList, TVectorList(List2).FList, LerpFactor, FCount, FList);
  end;
end;

function TVectorList.Add(const Item: TVector): Integer;
begin
  Result := Sub_004AA168(Item);
end;

function TVectorList.Get(Index: Integer): TVector;
begin
  Result := Sub_004AA220(Index);
end;

{ TMatrixList }

{ 0x4AA304 }
constructor TMatrixList.Create;
begin
  FItemSize := SizeOf(TMatrix);
  inherited Create;
  FGrowthDelta := 16;
end;

{ 0x4AA348 }
procedure TMatrixList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TMatrixList then
      System.Move(TMatrixList(Src).FList^, FList^, FCount * SizeOf(TMatrix));
  end
  else
    Sub_004A96C4;
end;

{ 0x4AA38C: the original returns the address after the copied item, not the index }
function TMatrixList.Sub_004AA38C(const M: TMatrix): Integer;
var
  N: Integer;
begin
  N := FCount;
  if N = FCapacity then
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[N] := M;
  Inc(FCount);
  Result := Integer(PtrUInt(@M) + SizeOf(TMatrix));      // PORT: quirk of the original kept
end;

{ 0x4AA3C8 }
function TMatrixList.Sub_004AA3C8(Index: Integer): TMatrix;
begin
  Result := FList^[Index];
end;

{ 0x4AA3E4 }
procedure TMatrixList.SetCapacity(NewCapacity: Integer);
begin
  inherited SetCapacity(NewCapacity);
  FList := PMatrixArray(FBaseList);
end;

{ TTexPointList }

{ 0x4AA3F8 }
constructor TTexPointList.Create;
begin
  FItemSize := SizeOf(TTexPoint);
  inherited Create;
  FGrowthDelta := 16;
end;

{ 0x4AA43C }
procedure TTexPointList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TTexPointList then
      System.Move(TTexPointList(Src).FList^, FList^, FCount * SizeOf(TTexPoint));
  end
  else
    Sub_004A96C4;
end;

{ 0x4AA480 }
function TTexPointList.Sub_004AA480(S, T: Single): Integer;
begin
  Result := FCount;
  if Result = FCapacity then
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[Result].S := S;
  FList^[Result].T := T;
  Inc(FCount);
end;

{ 0x4AA4BC }
function TTexPointList.Sub_004AA4BC(Index: Integer): TTexPoint;
begin
  Result := FList^[Index];
end;

{ 0x4AA4D0 }
procedure TTexPointList.SetCapacity(NewCapacity: Integer);
begin
  inherited SetCapacity(NewCapacity);
  FList := PTexPointArray(FBaseList);
end;

{ TIntegerList }

{ 0x4AA4E4 }
constructor TIntegerList.Create;
begin
  FItemSize := SizeOf(Integer);
  inherited Create;
  FGrowthDelta := 16;
end;

{ 0x4AA528 }
procedure TIntegerList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TIntegerList then
      System.Move(TIntegerList(Src).FList^, FList^, FCount * SizeOf(Integer));
  end
  else
    Sub_004A96C4;
end;

{ 0x4AA56C }
function TIntegerList.Sub_004AA56C(const Item: Integer): Integer;
begin
  Result := FCount;
  if Result = FCapacity then
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[Result] := Item;
  Inc(FCount);
end;

{ 0x4AA598 }
procedure TIntegerList.Sub_004AA598(const I1, I2: Integer);
begin
  Inc(FCount, 2);
  while FCapacity < FCount do
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[FCount - 2] := I1;
  FList^[FCount - 1] := I2;
end;

{ 0x4AA5D0 }
procedure TIntegerList.Sub_004AA5D0(const I1, I2, I3: Integer);
begin
  Inc(FCount, 3);
  while FCapacity < FCount do
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[FCount - 3] := I1;
  FList^[FCount - 2] := I2;
  FList^[FCount - 1] := I3;
end;

{ 0x4AA618 }
function TIntegerList.Sub_004AA618(Index: Integer): Integer;
begin
  Result := FList^[Index];
end;

{ 0x4AA620 }
procedure TIntegerList.Sub_004AA620(const Item: Integer);
var
  I: Integer;
begin
  for I := 0 to FCount - 1 do
    if FList^[I] = Item then
    begin
      System.Move(FList^[I + 1], FList^[I], (FCount - 1 - I) * SizeOf(Integer));
      Dec(FCount);
      Break;
    end;
end;

{ 0x4AA664 }
procedure TIntegerList.Sub_004AA664(Index: Integer; const Item: Integer);
begin
  FList^[Index] := Item;
end;

{ 0x4AA66C }
procedure TIntegerList.SetCapacity(NewCapacity: Integer);
begin
  inherited SetCapacity(NewCapacity);
  FList := PIntegerArray(FBaseList);
end;

{ 0x4AA680 }
procedure TIntegerList.Sub_004AA680(const Val: Integer);
begin
  Sub_004AA56C(Val);
end;

{ 0x4AA688 }
function TIntegerList.Sub_004AA688: Integer;
begin
  if FCount > 0 then
  begin
    Result := FList^[FCount - 1];
    Sub_004A96E8(FCount - 1);
  end
  else
    Result := 0;
end;

{ 0x4AA6A8 }
procedure TIntegerList.Sub_004AA6A8(ABase, ADelta, ACount: Integer);
var
  P: PInteger;
  I: Integer;
begin
  if ACount <= 0 then Exit;
  Sub_004A9670(FCount + ACount);
  P := @FList^[FCount];
  for I := FCount to FCount + ACount - 1 do
  begin
    P^ := ABase;
    Inc(P);
    ABase := ABase + ADelta;
  end;
  FCount := FCount + ACount;
end;

{ 0x4AA714 }
function TIntegerList.Sub_004AA714(Item: Integer): Integer;
begin
  Result := Sub_004AA6F8(Item, FList, FCount);
end;

function TIntegerList.Add(const Item: Integer): Integer;
begin
  Result := Sub_004AA56C(Item);
end;

function TIntegerList.Get(Index: Integer): Integer;
begin
  Result := Sub_004AA618(Index);
end;

{ TSingleList }

{ 0x4AA724 }
constructor TSingleList.Create;
begin
  FItemSize := SizeOf(Single);
  inherited Create;
  FGrowthDelta := 16;
end;

{ 0x4AA768 }
procedure TSingleList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TSingleList then
      System.Move(TSingleList(Src).FList^, FList^, FCount * SizeOf(Single));
  end
  else
    Sub_004A96C4;
end;

{ 0x4AA7AC }
function TSingleList.Sub_004AA7AC(const Item: Single): Integer;
begin
  Result := FCount;
  if Result = FCapacity then
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[Result] := Item;
  Inc(FCount);
end;

{ 0x4AA7E0 }
function TSingleList.Sub_004AA7E0(Index: Integer): Single;
begin
  Result := FList^[Index];
end;

{ 0x4AA7F0 }
procedure TSingleList.SetCapacity(NewCapacity: Integer);
begin
  inherited SetCapacity(NewCapacity);
  FList := PSingleArrayList(FBaseList);
end;

function TSingleList.Add(const Item: Single): Integer;
begin
  Result := Sub_004AA7AC(Item);
end;

function TSingleList.Get(Index: Integer): Single;
begin
  Result := Sub_004AA7E0(Index);
end;

{ TByteList }

{ 0x4AA804 }
constructor TByteList.Create;
begin
  FItemSize := SizeOf(Byte);
  inherited Create;
  FGrowthDelta := 16;
end;

{ 0x4AA848 }
procedure TByteList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TByteList then
      System.Move(TByteList(Src).FList^, FList^, FCount * SizeOf(Byte));
  end
  else
    Sub_004A96C4;
end;

{ 0x4AA888 }
function TByteList.Sub_004AA888(const Item: Byte): Integer;
begin
  Result := FCount;
  if Result = FCapacity then
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[Result] := Item;
  Inc(FCount);
end;

{ 0x4AA8B4 }
procedure TByteList.Sub_004AA8B4(Index: Integer; const Item: Byte);
begin
  FList^[Index] := Item;
end;

{ 0x4AA8BC }
procedure TByteList.SetCapacity(NewCapacity: Integer);
begin
  inherited SetCapacity(NewCapacity);
  FList := PByteArray(FBaseList);
end;

{ TQuaternionList }

{ 0x4AA8D0 }
constructor TQuaternionList.Create;
begin
  FItemSize := SizeOf(TQuaternion);
  inherited Create;
  FGrowthDelta := 16;
end;

{ 0x4AA914 }
procedure TQuaternionList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TQuaternionList then
      System.Move(TQuaternionList(Src).FList^, FList^, FCount * SizeOf(TQuaternion));
  end
  else
    Sub_004A96C4;
end;

{ 0x4AA958: the original returns the address after the copied item, not the index }
function TQuaternionList.Sub_004AA958(const Item: TQuaternion): Integer;
var
  N: Integer;
begin
  N := FCount;
  if N = FCapacity then
    SetCapacity(FCapacity + FGrowthDelta);
  FList^[N] := Item;
  Inc(FCount);
  Result := Integer(PtrUInt(@Item) + SizeOf(TQuaternion));   // PORT: quirk of the original kept
end;

{ 0x4AA990 }
function TQuaternionList.Sub_004AA990(X, Y, Z, W: Single): Integer;
begin
  Result := Sub_004AA958(Sub_004A5DCC([X, Y, Z], W));
end;

{ 0x4AA9D0 }
function TQuaternionList.Sub_004AA9D0(Index: Integer): TQuaternion;
begin
  Result := FList^[Index];
end;

{ 0x4AA9E8 }
procedure TQuaternionList.Sub_004AA9E8(Index: Integer; const Item: TQuaternion);
begin
  FList^[Index] := Item;
end;

{ 0x4AAA00 }
procedure TQuaternionList.SetCapacity(NewCapacity: Integer);
begin
  inherited SetCapacity(NewCapacity);
  FList := PQuaternionArray(FBaseList);
end;

{ 0x4AAA14 }
procedure TQuaternionList.Lerp(const List1, List2: TBaseVectorList; LerpFactor: Single);
var
  I: Integer;
begin
  if (List1 is TQuaternionList) and (List2 is TQuaternionList) then
  begin
    SetCapacity(List1.FCount);
    FCount := List1.FCount;
    for I := 0 to FCount - 1 do
      Sub_004AA9E8(I, Sub_004A6FA4(TQuaternionList(List1).Sub_004AA9D0(I), TQuaternionList(List2).Sub_004AA9D0(I),
        LerpFactor));
  end;
end;

{ 0x4AAAF0 }
procedure TQuaternionList.Combine(const List2: TBaseVectorList; Factor: Single);
var
  I: Integer;
begin
  if List2 is TQuaternionList then
  begin
    for I := 0 to FCount - 1 do
      Sub_004AAAB0(PQuaternion(Sub_004A9B78(I))^, PQuaternion(List2.Sub_004A9B78(I))^, Factor);
  end
  else
    inherited Combine(List2, Factor);
end;

{ TPtrList }

{ 0x4AAB54 }
constructor TPtrList.Create;
begin
  FItemSize := SizeOf(Pointer);   // 4 in the game (i386)
  inherited Create;
  FGrowthDelta := 16;
end;

{ 0x4AAB98 }
procedure TPtrList.Assign(Src: TPersistent);
begin
  if Assigned(Src) then
  begin
    inherited;
    if Src is TPtrList then
      System.Move(TPtrList(Src).FList^, FList^, FCount * SizeOf(Pointer));
  end
  else
    Sub_004A96C4;
end;

{ 0x4AABDC }
procedure TPtrList.SetCapacity(NewCapacity: Integer);
begin
  inherited SetCapacity(NewCapacity);
  FList := PPointerList(FBaseList);
end;

end.
