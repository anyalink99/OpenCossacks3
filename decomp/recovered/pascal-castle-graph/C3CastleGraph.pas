unit C3CastleGraph;
interface
uses Classes, SysUtils, C3MapNative;
type
  TXWallConstructor=class;
  TXBlockType=(btWall,btTower,btGates);
  TWallVector=record X,Y,Z:Single; end;
  TXBlockVariationItem=class;
  TXBlockVariationCollection=class;
  TXWallBlockItem=class;
  TXWallBlockCollection=class;
  TXMainWallBlockItem=class;
  TXMainWallBlockCollection=class;
  TXCastleItem=class;
  TXCastleCollection=class;
  TXCastleWallCell=class;
  TXCastleWall=class;
  TXWallCells=array of array of TXCastleWallCell;
  TXBlockVariationItem=class(TCollectionItem)
  public
    IncludedWallBlocks: TList; Name: AnsiString;
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
  end;
  TXBlockVariationCollection=class(TCollection)
  public

    constructor Create;
    function Item(Index: Integer): TXBlockVariationItem;
    function Find(Value: AnsiString): TXBlockVariationItem;
  end;
  TXWallBlockItem=class(TCollectionItem)
  public
    Name, BaseName: AnsiString; Children: TXWallBlockCollection; OffsetX, OffsetY, OffsetZ: Single;
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    function Child(Index: Integer): TXWallBlockItem;
    function FindChild(Value: AnsiString): TXWallBlockItem;
    procedure Assign(Source: TPersistent); override;
    procedure WriteToStream(Stream: TStream);
    procedure ReadFromStream(Stream: TStream);
  end;
  TXWallBlockCollection=class(TCollection)
  public

    constructor CreateTyped(ItemClass: TCollectionItemClass);
    constructor Create;
    destructor Destroy; override;
    function Item(Index: Integer): TXWallBlockItem;
    function Find(Value: AnsiString): TXWallBlockItem;
    procedure Assign(Source: TPersistent); override;
    function FindRecursive(Value: AnsiString): TXWallBlockItem;
    function Add: TCollectionItem;
    procedure WriteToStream(Stream:TStream);
    procedure ReadFromStream(Stream:TStream);
  end;
  TXMainWallBlockItem=class(TXWallBlockItem)
  public
    PreviousCustomName, NextCustomName, GameObjectCustomName: AnsiString; BlockType: TXBlockType; Size: Single; Independent: Boolean; Pad39: array[0..2]of Byte; Castle: TXCastleItem; PreviousBlock, NextBlock: TXMainWallBlockItem; BlockVariations: TXBlockVariationCollection; VariationName: AnsiString; CurrentVariation: TXBlockVariationItem; Unknown54: array[0..23]of Byte;
    constructor Create(Collection:TCollection); override;
    destructor Destroy; override;
    procedure ClearChildren;
    procedure WriteMain(Stream:TStream);
    procedure ReadMain(Stream:TStream);
  end;
  TXMainWallBlockCollection=class(TXWallBlockCollection)
  public

    constructor Create;
    destructor Destroy; override;
    function MainItem(Index:Integer): TXMainWallBlockItem;
    function FindMain(Value:AnsiString): TXMainWallBlockItem;
    function FindBase(Value:AnsiString): TXMainWallBlockItem;
    function FindGameObject(Value:AnsiString): TXMainWallBlockItem;
    function AddMain: TXMainWallBlockItem;
    function AddCopy(Source:TXMainWallBlockItem): TXMainWallBlockItem;
    procedure WriteMains(Stream:TStream);
    procedure ReadMains(Stream:TStream);
  end;
  TXCastleItem=class(TCollectionItem)
  public
    Name, RaceName, PlayerName: AnsiString; CastleIndex: Integer; MainWallBlocks: TXMainWallBlockCollection;
    constructor Create(Collection:TCollection); override;
    destructor Destroy; override;
    function Block(Index:Integer): TXMainWallBlockItem;
    function FindBlock(Value:AnsiString): TXMainWallBlockItem;
    procedure Assign(Source:TPersistent); override;
    procedure CopyIdentity(Source:TPersistent);
    procedure WriteToStream(Stream:TStream);
    procedure ReadFromStream(Stream:TStream);
    function LastBlock: TXMainWallBlockItem;
  end;
  TXCastleCollection=class(TCollection)
  public

    constructor Create;
    destructor Destroy; override;
    function Item(Index:Integer): TXCastleItem;
    function Find(Value:AnsiString): TXCastleItem;
    procedure Assign(Source:TPersistent); override;
    function AddCastle: TXCastleItem;
    function FindBlock(Value:AnsiString): TXMainWallBlockItem;
    function FindGameObject(Value:AnsiString): TXMainWallBlockItem;
    procedure LoadPresetsFile(FileName:AnsiString);
    procedure LoadVariationsFile(FileName:AnsiString);
    procedure ReadPresets(Stream:TStream);
    procedure ReadVariations(Stream:TStream);
    procedure WriteToStream(Stream:TStream);
    procedure ReadFromStream(Stream:TStream);
  end;
  TXCastleWallCell=class(TObject)
  public
    Opaque04: array[0..27]of Byte;

  end;
  TXCastleWall=class(TObject)
  public
    StepX, StepY: Single; Cells: TXWallCells; BaseBlock: TXMainWallBlockItem; StartPoint, EndPoint: TWallVector; Unknown2C: Cardinal;
    procedure Rebuild(Context:TXWallConstructor);
    constructor Create; virtual;
    function Count: Integer;
    function RowCount: Integer;
    function Cell(X,Y:Integer): TXCastleWallCell;
  end;
{$I CastleContextTypes.inc}
function ParseBlockType(Value: AnsiString): TXBlockType;
implementation
procedure TXCastleWall.Rebuild(Context:TXWallConstructor); begin GraphCall('wall.rebuild',Self,Integer(Context)); end;
function ParseBlockType(Value: AnsiString): TXBlockType;
begin
 if NativeLowerCase(Value) = 'btwall' then Result := btWall;
 if NativeLowerCase(Value) = 'bttower' then Result := btTower;
 if NativeLowerCase(Value) = 'btgates' then Result := btGates;
end;

constructor TXBlockVariationItem.Create(Collection: TCollection);
begin inherited Create(Collection); IncludedWallBlocks := TList.Create; end;

destructor TXBlockVariationItem.Destroy;
begin IncludedWallBlocks.Free; inherited Destroy; end;

constructor TXBlockVariationCollection.Create;
begin inherited Create(TXBlockVariationItem); end;

function TXBlockVariationCollection.Item(Index: Integer): TXBlockVariationItem;
begin if (Index >= 0) and (Index < Count) then Result := TXBlockVariationItem(Items[Index]) else Result := nil; end;

function TXBlockVariationCollection.Find(Value: AnsiString): TXBlockVariationItem;
var I: Integer;
begin Result := nil; for I := 0 to Count-1 do if Item(I).Name = Value then Result := Item(I); end;

constructor TXWallBlockItem.Create(Collection: TCollection);
begin inherited Create(Collection); Children := TXWallBlockCollection.Create; Name := ''; BaseName := ''; OffsetX := 0; OffsetY := 0; OffsetZ := 0; end;

destructor TXWallBlockItem.Destroy;
begin Children.Free; inherited Destroy; end;

function TXWallBlockItem.Child(Index: Integer): TXWallBlockItem;
begin if (Index > -1) and (Index < Children.Count) then Result := TXWallBlockItem(Children.Items[Index]) else Result := nil; end;

function TXWallBlockItem.FindChild(Value: AnsiString): TXWallBlockItem;
begin Result := Children.Find(Value); end;

procedure TXWallBlockItem.Assign(Source: TPersistent);
begin if Source is TXWallBlockItem then begin Name := TXWallBlockItem(Source).Name; BaseName := TXWallBlockItem(Source).BaseName; Children.Assign(TXWallBlockItem(Source).Children); end; end;

procedure TXWallBlockItem.WriteToStream(Stream: TStream);
var I: Integer;
begin WriteNativeString(Stream, Name); WriteNativeString(Stream, BaseName); I := Children.Count; Stream.Write(I,4); for I := 0 to Children.Count-1 do Children.Item(I).WriteToStream(Stream); end;

procedure TXWallBlockItem.ReadFromStream(Stream: TStream);
var I,N: Integer;
begin Name := ReadNativeString(Stream); BaseName := ReadNativeString(Stream); Stream.Read(N,4); for I:=0 to N-1 do begin Children.Add; Children.Item(I).ReadFromStream(Stream); end; end;

constructor TXWallBlockCollection.CreateTyped(ItemClass: TCollectionItemClass);
begin inherited Create(ItemClass); end;

constructor TXWallBlockCollection.Create;
begin CreateTyped(TXWallBlockItem); end;

destructor TXWallBlockCollection.Destroy;
var I: Integer; begin for I:=Count-1 downto 0 do Items[I].Destroy; inherited Destroy; end;

function TXWallBlockCollection.Item(Index: Integer): TXWallBlockItem;
begin Result := nil; if (Index > -1) and (Index < Count) then Result := TXWallBlockItem(Items[Index]); end;

function TXWallBlockCollection.Find(Value: AnsiString): TXWallBlockItem;
var I: Integer;
begin Result := nil; for I:=0 to Count-1 do if Item(I).Name=Value then Result := Item(I); end;

procedure TXWallBlockCollection.Assign(Source: TPersistent);
var I: Integer;
begin if Source is TXWallBlockCollection then for I:=0 to TXWallBlockCollection(Source).Count-1 do begin if I=Count then Add; Items[I].Assign(TXWallBlockCollection(Source).Item(I)); end; end;

function TXWallBlockCollection.FindRecursive(Value: AnsiString): TXWallBlockItem;
var I: Integer;
begin Result := Find(Value); if Result=nil then begin for I:=0 to Count-1 do begin if Result=nil then Result := Item(I).Children.FindRecursive(Value); if Result<>nil then Break; end; end; end;

function TXWallBlockCollection.Add: TCollectionItem;
begin Result:=inherited Add; end;

procedure TXWallBlockCollection.WriteToStream(Stream:TStream);
var I:Integer; begin I:=Count; Stream.Write(I,4); for I:=0 to Count-1 do Item(I).WriteToStream(Stream); end;

procedure TXWallBlockCollection.ReadFromStream(Stream:TStream);
var I,N:Integer; begin Clear; Stream.Read(N,4); for I:=0 to N-1 do begin Add; Item(Count-1).ReadFromStream(Stream); end; end;

constructor TXMainWallBlockItem.Create(Collection:TCollection);
begin inherited Create(Collection); BlockVariations:=TXBlockVariationCollection.Create; Size:=1; end;

destructor TXMainWallBlockItem.Destroy;
begin BlockVariations.Free; inherited Destroy; end;

procedure TXMainWallBlockItem.ClearChildren;
var I:Integer; begin for I:=Children.Count-1 downto 0 do Child(I).Destroy; end;

procedure TXMainWallBlockItem.WriteMain(Stream:TStream);
var PreviousName, NextName: AnsiString;
begin if PreviousBlock<>nil then PreviousName:=PreviousBlock.GameObjectCustomName else PreviousName:=''; if NextBlock<>nil then NextName:=NextBlock.GameObjectCustomName else NextName:=''; Stream.Write(BlockType,1); Stream.Write(Size,4); WriteNativeString(Stream,VariationName); WriteNativeString(Stream,GameObjectCustomName); WriteNativeString(Stream,PreviousName); WriteNativeString(Stream,NextName); WriteToStream(Stream); Children.WriteToStream(Stream); end;

procedure TXMainWallBlockItem.ReadMain(Stream:TStream);
begin Stream.Read(BlockType,1); Stream.Read(Size,4); VariationName:=ReadNativeString(Stream); GameObjectCustomName:=ReadNativeString(Stream); PreviousCustomName:=ReadNativeString(Stream); NextCustomName:=ReadNativeString(Stream); ReadFromStream(Stream); Children.ReadFromStream(Stream); end;

constructor TXMainWallBlockCollection.Create;
begin CreateTyped(TXMainWallBlockItem); end;

destructor TXMainWallBlockCollection.Destroy;
var I:Integer; begin for I:=Count-1 downto 0 do Items[I].Destroy; inherited Destroy; end;

function TXMainWallBlockCollection.MainItem(Index:Integer): TXMainWallBlockItem;
begin if (Index>=0) and (Index<Count) then Result:=TXMainWallBlockItem(Items[Index]) else Result:=nil; end;

function TXMainWallBlockCollection.FindMain(Value:AnsiString): TXMainWallBlockItem;
var I:Integer; begin Result:=nil; for I:=0 to Count-1 do if MainItem(I).Name=Value then begin Result:=MainItem(I); Break; end; end;

function TXMainWallBlockCollection.FindBase(Value:AnsiString): TXMainWallBlockItem;
var I:Integer; begin Result:=nil; for I:=0 to Count-1 do if MainItem(I).BaseName=Value then begin Result:=MainItem(I); Break; end; end;

function TXMainWallBlockCollection.FindGameObject(Value:AnsiString): TXMainWallBlockItem;
var I:Integer; begin Result:=nil; for I:=0 to Count-1 do if MainItem(I).GameObjectCustomName=Value then begin Result:=MainItem(I); Break; end; end;

function TXMainWallBlockCollection.AddMain: TXMainWallBlockItem;
begin Result:=TXMainWallBlockItem(TCollection(Self).Add); end;

function TXMainWallBlockCollection.AddCopy(Source:TXMainWallBlockItem): TXMainWallBlockItem;
begin Result:=AddMain; MainItem(Count-1).Assign(Source); end;

procedure TXMainWallBlockCollection.WriteMains(Stream:TStream);
var I,N:Integer; begin N:=Count; Stream.Write(N,4); for I:=0 to Count-1 do MainItem(I).WriteMain(Stream); end;

procedure TXMainWallBlockCollection.ReadMains(Stream:TStream);
var I,N:Integer; begin Stream.Read(N,4); for I:=0 to N-1 do begin AddMain; MainItem(I).ReadMain(Stream); end; end;

constructor TXCastleItem.Create(Collection:TCollection);
begin inherited Create(Collection); MainWallBlocks:=TXMainWallBlockCollection.Create; end;

destructor TXCastleItem.Destroy;
begin MainWallBlocks.Free; inherited Destroy; end;

function TXCastleItem.Block(Index:Integer): TXMainWallBlockItem;
begin if (Index>=0) and (Index<MainWallBlocks.Count) then Result:=MainWallBlocks.MainItem(Index) else Result:=nil; end;

function TXCastleItem.FindBlock(Value:AnsiString): TXMainWallBlockItem;
begin Result:=MainWallBlocks.FindMain(Value); end;

procedure TXCastleItem.Assign(Source:TPersistent);
begin if Source is TXCastleItem then begin Name:=TXCastleItem(Source).Name; RaceName:=TXCastleItem(Source).RaceName; PlayerName:=TXCastleItem(Source).PlayerName; CastleIndex:=TXCastleItem(Source).CastleIndex; end; end;

procedure TXCastleItem.CopyIdentity(Source:TPersistent);
begin if Source is TXCastleItem then begin Name:=TXCastleItem(Source).Name; RaceName:=TXCastleItem(Source).RaceName; CastleIndex:=TXCastleItem(Source).CastleIndex; end; end;

procedure TXCastleItem.WriteToStream(Stream:TStream);
begin WriteNativeString(Stream,Name); WriteNativeString(Stream,RaceName); WriteNativeString(Stream,PlayerName); Stream.Write(CastleIndex,4); MainWallBlocks.WriteMains(Stream); end;

procedure TXCastleItem.ReadFromStream(Stream:TStream);
var I:Integer; begin Name:=ReadNativeString(Stream); RaceName:=ReadNativeString(Stream); PlayerName:=ReadNativeString(Stream); Stream.Read(CastleIndex,4); MainWallBlocks.ReadMains(Stream); for I:=0 to MainWallBlocks.Count-1 do MainWallBlocks.MainItem(I).Castle:=Self; end;

function TXCastleItem.LastBlock: TXMainWallBlockItem;
begin Result:=MainWallBlocks.MainItem(MainWallBlocks.Count-1); end;

constructor TXCastleCollection.Create;
begin inherited Create(TXCastleItem); end;

destructor TXCastleCollection.Destroy;
var I:Integer; begin for I:=Count-1 downto 0 do Items[I].Destroy; inherited Destroy; end;

function TXCastleCollection.Item(Index:Integer): TXCastleItem;
begin Result:=nil; if (Index> -1) and (Index<Count) then Result:=TXCastleItem(Items[Index]); end;

function TXCastleCollection.Find(Value:AnsiString): TXCastleItem;
var I:Integer; begin for I:=0 to Count-1 do if Item(I).Name=Value then begin Result:=Item(I); Exit; end; Result:=nil; end;

procedure TXCastleCollection.Assign(Source:TPersistent);
begin GraphCall('castles.assign',Self,Integer(Source)); end;

function TXCastleCollection.AddCastle: TXCastleItem;
begin Result:=TXCastleItem(inherited Add); Result.Name:='Castle'+IntToStr(Count-1); end;

function TXCastleCollection.FindBlock(Value:AnsiString): TXMainWallBlockItem;
var I,J:Integer; begin Result:=nil; for I:=0 to Count-1 do for J:=0 to Item(I).MainWallBlocks.Count-1 do if Item(I).MainWallBlocks.MainItem(J).Name=Value then begin Result:=Item(I).MainWallBlocks.MainItem(J); Exit; end; end;

function TXCastleCollection.FindGameObject(Value:AnsiString): TXMainWallBlockItem;
var I,J:Integer; Blocks:TXMainWallBlockCollection; begin Result:=nil; for I:=0 to Count-1 do begin Blocks:=Item(I).MainWallBlocks; for J:=0 to Blocks.Count-1 do if Blocks.MainItem(J).GameObjectCustomName=Value then begin Result:=Blocks.MainItem(J); Exit; end; end; end;

procedure TXCastleCollection.LoadPresetsFile(FileName:AnsiString);
var Stream:TStream; begin if NativeFileExists(FileName) then begin Stream:=OpenMapFile(FileName,$20,False); try ReadPresets(Stream); finally Stream.Free; end; end; end;

procedure TXCastleCollection.LoadVariationsFile(FileName:AnsiString);
var Stream:TStream; begin if NativeFileExists(FileName) then begin Stream:=OpenMapFile(FileName,$20,False); try ReadVariations(Stream); finally Stream.Free; end; end; end;

procedure TXCastleCollection.ReadPresets(Stream:TStream);
begin GraphCall('presets.read',Self,Integer(Stream)); end;

procedure TXCastleCollection.ReadVariations(Stream:TStream);
begin GraphCall('variations.read',Self,Integer(Stream)); end;

procedure TXCastleCollection.WriteToStream(Stream:TStream);
var I,N:Integer; begin if Stream<>nil then begin N:=Count; Stream.Write(N,4); for I:=0 to Count-1 do Item(I).WriteToStream(Stream); end; end;

procedure TXCastleCollection.ReadFromStream(Stream:TStream);
var I,N:Integer; begin Stream.Read(N,4); for I:=0 to N-1 do begin AddCastle; Item(I).ReadFromStream(Stream); end; end;

constructor TXCastleWall.Create;
begin StepX:=0.25; StepY:=0.25; end;

function TXCastleWall.Count: Integer;
begin Result:=Length(Cells); end;

function TXCastleWall.RowCount: Integer;
begin if Length(Cells)>0 then Result:=Length(Cells[0]) else Result:=0; end;

function TXCastleWall.Cell(X,Y:Integer): TXCastleWallCell;
begin if (X>=0)and(Y>=0)and(X<Length(Cells))and(Y<Length(Cells[X]))then Result:=Cells[X][Y] else Result:=nil; end;

{$I CastleContext.inc}
end.
