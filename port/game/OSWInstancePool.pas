unit OSWInstancePool;
{$I oc3.inc}

{ Instance pool of the native unit OSWInstancePool (IDR _Unit165): items keyed by a 32-bit value, each with a
  list of instances. Ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe.
    TOSWInstancePoolItem (VMT 0x5414C8, size 0x18): 04 Instances  08 Key  0C (unused here)  10, 14 counters
    TOSWInstancePoolCollection: 04 Items  08 Dirty flag }

interface

uses
  OSWPersistentClasses;

type
  TOSWInstancePoolItem = class(TObject)
  public
    FInstances: TPersistentObjectList;        { 04 }
    FKey: LongInt;                            { 08 }
    F0C: LongInt;                             { 0C }
    F10: LongInt;                             { 10 }
    F14: LongInt;                             { 14 }
    constructor Create(AKey: LongInt);
    destructor Destroy; override;
  end;

  TOSWInstancePoolCollection = class(TObject)
  public
    FItems: TPersistentObjectList;            { 04 }
    FDirty: Boolean;                          { 08 }
    constructor Create;
    destructor Destroy; override;
    procedure Sub_00541650;                                   { clean: free all items }
    procedure Sub_0054165C;                                   { empty every item's instance list }
    function Sub_00541688(Key: LongInt): TOSWInstancePoolItem;  { find }
    function Sub_005416B4(Key: LongInt): TOSWInstancePoolItem;  { find or add }
    procedure Sub_005416EC(Key: LongInt; Instance: Pointer);  { add an instance }
    procedure Sub_0054170C;                                   { reset and mark dirty }
    procedure Sub_0054171C;                                   { clear the dirty flag }
  end;

implementation

type
  PPointerArray32 = ^TPointerArray32;
  TPointerArray32 = array[0..MaxInt div SizeOf(Pointer) - 1] of Pointer;

{ 0x541550 }
constructor TOSWInstancePoolItem.Create(AKey: LongInt);
begin
  inherited Create;
  FKey := AKey;
  FInstances := TPersistentObjectList.Create;
  FInstances.OwnsItems := False;
  F10 := 0;
  F14 := 0;
end;

{ 0x5415A8 }
destructor TOSWInstancePoolItem.Destroy;
begin
  FInstances.Sub_0089E1B4;
  inherited Destroy;
end;

{ 0x5415D8 }
constructor TOSWInstancePoolCollection.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FItems.OwnsItems := False;
end;

{ 0x54161C }
destructor TOSWInstancePoolCollection.Destroy;
begin
  Sub_00541650;
  FItems.Free;
  inherited Destroy;
end;

{ 0x541650 }
procedure TOSWInstancePoolCollection.Sub_00541650;
begin
  FItems.Clean;
end;

{ 0x54165C }
procedure TOSWInstancePoolCollection.Sub_0054165C;
var
  I: Integer;
begin
  for I := FItems.Count - 1 downto 0 do
    TOSWInstancePoolItem(FItems.Sub_0089DF30(I)).FInstances.Sub_0089E0F0(0);
end;

{ 0x541688 }
function TOSWInstancePoolCollection.Sub_00541688(Key: LongInt): TOSWInstancePoolItem;
var
  I: Integer;
begin
  for I := FItems.Count - 1 downto 0 do
  begin
    Result := TOSWInstancePoolItem(FItems.Sub_0089DF30(I));
    if Key = Result.FKey then Exit;
  end;
  Result := nil;
end;

{ 0x5416B4 }
function TOSWInstancePoolCollection.Sub_005416B4(Key: LongInt): TOSWInstancePoolItem;
begin
  Result := Sub_00541688(Key);
  if Result = nil then
  begin
    Result := TOSWInstancePoolItem.Create(Key);
    FItems.Sub_0089DD90(Result);
  end;
end;

{ 0x5416EC }
procedure TOSWInstancePoolCollection.Sub_005416EC(Key: LongInt; Instance: Pointer);
begin
  Sub_005416B4(Key).FInstances.Sub_0089DD90(Instance);
end;

{ 0x54170C }
procedure TOSWInstancePoolCollection.Sub_0054170C;
begin
  Sub_0054165C;
  FDirty := True;
end;

{ 0x54171C }
procedure TOSWInstancePoolCollection.Sub_0054171C;
begin
  FDirty := False;
end;

{ 0x541754 / 0x541724: only the unit init counter }

end.
