unit C3VectorLists;
{ Derived from GLScene VectorLists (GLScene Project, http://glscene.org),
  historical 0.9.1 source; contributors/history retained in provenance.
  Native game layout and acceptance are determined independently by full proof. }
{ Installed methods are enumerated in geometry-math-56/targets.json.
  Constructors, allocation services and inherited native-boundary models are
  for owned CPU fixtures only; source VMTs are never installed in the engine. }
{$C-}{$R-}
interface
uses Classes,SysUtils,C3MeshNative,C3VectorValues;
type
 TAffineVector=C3VectorValues.TAffineVector;TVector=C3VectorValues.TVector;
 TTexPoint=packed record S,T:Single;end;
 TAffineArray=array[0..MaxInt div 16-1]of TAffineVector;PAffineArray=^TAffineArray;
 TVectorArray=array[0..MaxInt div 32-1]of TVector;PVectorArray=^TVectorArray;
 TTexArray=array[0..MaxInt div 16-1]of TTexPoint;PTexArray=^TTexArray;
 TIntegerArray=array[0..MaxInt div 8-1]of Integer;PIntegerArray=^TIntegerArray;
 TSingleArray=array[0..MaxInt div 8-1]of Single;PSingleArray=^TSingleArray;
 TBaseListOption=(bloExternalMemory,bloSetCountResetsMemory);
 TBaseListOptions=set of TBaseListOption;
 TRecoveredBaseList=class(TPersistentObject)
 public
  FCount,FCapacity,FGrowthDelta:Integer;
  FBufferItem:PByteArray;FOptions:TBaseListOptions;
  FBaseList:PByteArray;FItemSize:Integer;
  constructor Create;override;destructor Destroy;override;
  procedure Assign(Src:TPersistent);override;
  procedure SetCapacity(newCapacity:Integer);virtual;
  procedure SetCount(val:Integer);
  procedure AdjustCapacityToAtLeast(const size:Integer);
  function BufferItem:PByteArray;
  procedure SetSetCountResetsMemory(const val:Boolean);
  procedure Clear;procedure Delete(index:Integer);
  procedure Exchange(index1,index2:Integer);procedure Reverse;
  property Count:Integer read FCount write SetCount;
  property Capacity:Integer read FCapacity write SetCapacity;
 end;
 TRecoveredBaseVectorList=class(TRecoveredBaseList)
 public
  procedure V44;virtual;abstract;procedure V48;virtual;abstract;
  procedure V4C;virtual;abstract;procedure V50;virtual;abstract;
  procedure V54;virtual;abstract;procedure V58;virtual;abstract;
  procedure V5C;virtual;abstract;procedure V60;virtual;abstract;
  procedure V64;virtual;abstract;procedure V68;virtual;abstract;
 end;
 TRecoveredAffineVectorList=class(TRecoveredBaseVectorList)
 public
  FList:PAffineArray;
  constructor Create;override;procedure SetCapacity(newCapacity:Integer);override;
  function Add(const item:TAffineVector):Integer;
  function Get(Index:Integer):TAffineVector;
  procedure Put(Index:Integer;const Item:TAffineVector);
  procedure Insert(Index:Integer;const item:TAffineVector);
  procedure Push(const val:TAffineVector);function Pop:TAffineVector;
  property List:PAffineArray read FList;
 end;
 TRecoveredVectorList=class(TRecoveredBaseVectorList)
 public
  FList:PVectorArray;
  constructor Create;override;procedure SetCapacity(newCapacity:Integer);override;
  function Add(const item:TVector):Integer;function Get(Index:Integer):TVector;
  procedure Put(Index:Integer;const Item:TVector);
  procedure Push(const val:TVector);function Pop:TVector;
 end;
 TRecoveredTexPointList=class(TRecoveredBaseList)
 public
  FList:PTexArray;
  constructor Create;override;procedure SetCapacity(newCapacity:Integer);override;
  function Get(Index:Integer):TTexPoint;
 end;
 TRecoveredIntegerList=class(TRecoveredBaseList)
 public
  FList:PIntegerArray;
  constructor Create;override;procedure SetCapacity(newCapacity:Integer);override;
  function Add(const item:Integer):Integer;
  procedure Remove(const item:Integer);procedure Push(const val:Integer);
  function Pop:Integer;procedure AddSerie(aBase,aDelta,aCount:Integer);
  function IndexOf(item:Integer):Integer;register;
 end;
 TRecoveredSingleList=class(TRecoveredBaseList)
 public
  FList:PSingleArray;
  constructor Create;override;procedure SetCapacity(newCapacity:Integer);override;
  function Add(const item:Single):Integer;function Get(Index:Integer):Single;
 end;
function IntegerSearch(item:Integer;list:PIntegerArray;count:Integer):Integer;
implementation
type PAffineVectorArray=PAffineArray;PTexPointArray=PTexArray;
{ The native IntegerSearch is REPNE SCASD assembly. This Pascal CPU model is
  never installed and receives zero source credit. Callers bind its native entry. }
function IntegerSearch(item:Integer;list:PIntegerArray;count:Integer):Integer;
var i:Integer;
begin Result:=-1;for i:=0 to count-1 do if list[i]=item then begin Result:=i;Exit;end;end;
constructor TRecoveredBaseList.Create;
begin
   inherited Create;
   FOptions:=[bloSetCountResetsMemory];
end;

destructor TRecoveredBaseList.Destroy;
begin
   Clear;
   if Assigned(FBufferItem) then
      FreeMem(FBufferItem);
   inherited;
end;

procedure TRecoveredBaseList.Assign(Src: TPersistent);
begin
   if (Src is TRecoveredBaseList) then begin
      SetCapacity(TRecoveredBaseList(Src).Count);
      FGrowthDelta:=TRecoveredAffineVectorList(Src).FGrowthDelta;
      FCount:=FCapacity;
   end else inherited;
end;

procedure TRecoveredBaseList.SetCount(val : Integer);
begin
   Assert(val>=0);
   if val>FCapacity then
      SetCapacity(val);
   if (val>FCount) and (bloSetCountResetsMemory in FOptions) then
      FillChar(FBaseList[FItemSize*FCount], (val-FCount)*FItemSize, 0);
   FCount:=val;
end;

procedure TRecoveredBaseList.SetCapacity(newCapacity: Integer);
begin
   if newCapacity<>FCapacity then begin
      if bloExternalMemory in FOptions then begin
         Exclude(FOptions, bloExternalMemory);
         FBaseList:=nil;
      end;
      ReallocMem(FBaseList, newCapacity*FItemSize);
      FCapacity:=newCapacity;
   end;
end;

procedure TRecoveredBaseList.AdjustCapacityToAtLeast(const size : Integer);
begin
   if Capacity<size then
      Capacity:=size;
end;

function TRecoveredBaseList.BufferItem : PByteArray;
begin
   if not Assigned(FBufferItem) then
      GetMem(FBufferItem, FItemSize);
   Result:=FBufferItem;
end;

procedure TRecoveredBaseList.SetSetCountResetsMemory(const val : Boolean);
begin
   if val then
      Include(FOptions, bloSetCountResetsMemory)
   else Exclude(FOptions, bloSetCountResetsMemory);
end;

procedure TRecoveredBaseList.Clear;
begin
   if Assigned(Self) then begin
      SetCount(0);
      SetCapacity(0);
   end;
end;

procedure TRecoveredBaseList.Delete(index: Integer);
begin
{$IFOPT R+}
   Assert(Cardinal(index)<Cardinal(FCount));
{$ENDIF}
   Dec(FCount);
   if index<FCount then
      System.Move(FBaseList[(index+1)*FItemSize],
                  FBaseList[index*FItemSize],
                  (FCount-index)*FItemSize);
end;

procedure TRecoveredBaseList.Exchange(index1, index2: Integer);
begin
{$IFOPT R+}
   Assert((Cardinal(index1)<Cardinal(FCount)) and (Cardinal(index2)<Cardinal(FCount)));
{$ENDIF}
   System.Move(FBaseList[index1*FItemSize], BufferItem[0], FItemSize);
   System.Move(FBaseList[index2*FItemSize], FBaseList[index1*FItemSize], FItemSize);
   System.Move(BufferItem[0], FBaseList[index2*FItemSize], FItemSize);
end;

procedure TRecoveredBaseList.Reverse;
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

constructor TRecoveredAffineVectorList.Create;
begin
   FItemSize:=SizeOf(TAffineVector);
   inherited Create;
   FGrowthDelta:=16;
end;

function TRecoveredAffineVectorList.Add(const item : TAffineVector): Integer;
begin
   Result:=FCount;
   if Result=FCapacity then SetCapacity(FCapacity + FGrowthDelta);
   FList^[Result] := Item;
   Inc(FCount);
end;

function TRecoveredAffineVectorList.Get(Index: Integer): TAffineVector;
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(FCount));
{$endif}
   Result := FList^[Index];
end;

procedure TRecoveredAffineVectorList.Insert(Index: Integer; const Item: TAffineVector);
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(FCount));
{$ENDIF}
   if FCount = FCapacity then SetCapacity(FCapacity + FGrowthDelta);
   if Index < FCount then
      System.Move(FList^[Index], FList^[Index + 1],
                  (FCount - Index) * SizeOf(TAffineVector));
   FList^[Index] := Item;
   Inc(FCount);
end;

procedure TRecoveredAffineVectorList.Put(Index: Integer; const Item: TAffineVector);
begin
{$IFOPT R+}
   Assert(Cardinal(Index) < Cardinal(FCount));
{$ENDIF}
   FList^[Index] := Item;
end;

procedure TRecoveredAffineVectorList.SetCapacity(NewCapacity: Integer);
begin
   inherited;
   FList:=PAffineVectorArray(FBaseList);
end;

procedure TRecoveredAffineVectorList.Push(const val : TAffineVector);
begin
   Add(val);
end;

function TRecoveredAffineVectorList.Pop : TAffineVector;
begin
   if FCount>0 then begin
      Result:=Get(FCount-1);
      Delete(FCount-1);
   end else Result:=NullVector;
end;

constructor TRecoveredVectorList.Create;
begin
   FItemSize:=SizeOf(TVector);
   inherited Create;
   FGrowthDelta:=16;
end;

function TRecoveredVectorList.Add(const item : TVector): Integer;
begin
   Result:=FCount;
   if Result=FCapacity then SetCapacity(FCapacity + FGrowthDelta);
   FList^[Result] := Item;
   Inc(FCount);
end;

function TRecoveredVectorList.Get(Index: Integer): TVector;
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(FCount));
{$endif}
   Result := FList^[Index];
end;

procedure TRecoveredVectorList.Put(Index: Integer; const Item: TVector);
begin
{$IFOPT R+}
   Assert(Cardinal(Index) < Cardinal(FCount));
{$ENDIF}
   FList^[Index] := Item;
end;

procedure TRecoveredVectorList.SetCapacity(NewCapacity: Integer);
begin
   inherited;
   FList:=PVectorArray(FBaseList);
end;

procedure TRecoveredVectorList.Push(const val : TVector);
begin
   Add(val);
end;

function TRecoveredVectorList.Pop : TVector;
begin
   if FCount>0 then begin
      Result:=Get(FCount-1);
      Delete(FCount-1);
   end else Result:=NullHmgVector;
end;

constructor TRecoveredTexPointList.Create;
begin
   FItemSize:=SizeOf(TTexPoint);
   inherited Create;
   FGrowthDelta:=16;
end;

function TRecoveredTexPointList.Get(Index: Integer): TTexPoint;
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(FCount));
{$endif}
   Result := FList^[Index];
end;

procedure TRecoveredTexPointList.SetCapacity(NewCapacity: Integer);
begin
   inherited;
   FList:=PTexPointArray(FBaseList);
end;

constructor TRecoveredIntegerList.Create;
begin
   FItemSize:=SizeOf(Integer);
   inherited Create;
   FGrowthDelta:=16;
end;

function TRecoveredIntegerList.Add(const item : Integer) : Integer;
begin
   Result:=FCount;
   if Result=FCapacity then SetCapacity(FCapacity+FGrowthDelta);
   FList[Result]:=Item;
   Inc(FCount);
end;

procedure TRecoveredIntegerList.Remove(const item : Integer);
var
   i : Integer;
begin
   for i:=0 to Count-1 do begin
      if FList^[i]=item then begin
         System.Move(FList^[i+1], FList^[i], (FCount-1-i)*SizeOf(Integer));
         Dec(FCount);
         Break;
      end;
   end;
end;

procedure TRecoveredIntegerList.SetCapacity(NewCapacity: Integer);
begin
   inherited;
   FList:=PIntegerArray(FBaseList);
end;

procedure TRecoveredIntegerList.Push(const val : Integer);
begin
   Add(val);
end;

function TRecoveredIntegerList.Pop : Integer;
begin
   if FCount>0 then begin
      Result:=FList^[FCount-1];
      Delete(FCount-1);
   end else Result:=0;
end;

procedure TRecoveredIntegerList.AddSerie(aBase, aDelta, aCount : Integer);
var
   list : PInteger;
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
   FCount:=Count+aCount;
end;

function TRecoveredIntegerList.IndexOf(item : Integer) : Integer; register;
begin
   Result:=IntegerSearch(item, FList, FCount);
end;

constructor TRecoveredSingleList.Create;
begin
   FItemSize:=SizeOf(Single);
   inherited Create;
   FGrowthDelta:=16;
end;

function TRecoveredSingleList.Add(const item : Single): Integer;
begin
   Result:=FCount;
   if Result=FCapacity then
      SetCapacity(FCapacity+FGrowthDelta);
   FList^[Result]:=Item;
   Inc(FCount);
end;

function TRecoveredSingleList.Get(Index : Integer) : Single;
begin
{$IFOPT R+}
   Assert(Cardinal(Index)<Cardinal(FCount));
{$endif}
   Result := FList^[Index];
end;

procedure TRecoveredSingleList.SetCapacity(NewCapacity : Integer);
begin
   inherited;
   FList:=PSingleArray(FBaseList);
end;
end.
