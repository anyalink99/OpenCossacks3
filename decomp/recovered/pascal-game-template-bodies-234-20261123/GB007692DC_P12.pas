unit GB007692DC_P12;
//VA 007692DC
//SYM TXAIRegionManager.SetSpacePartition
//NOTE hand-written Pascal: XAIRegion property setter hooking the manager's handler 007692F8 into the space partition's event at +188 (the re-read FSpacePartition is the value just stored, kept in ebx by dcc32)

interface

uses Classes;

type
  TXSpacePartitionEvent = procedure(Sender: TObject; Item: TObject; A, B, C: Integer) of object;

  TXSpacePartition = class(TComponent)
  private
    FFields30: array[$30..$187] of Byte;
    FOnItemMoved: TXSpacePartitionEvent;
  end;

  TXAIRegionManager = class(TComponent)
  private
    FEnabled: Boolean;
    FAIRegions: TObject;
    FCadencer: TObject;
    FPlayers: TObject;
    FSpacePartition: TXSpacePartition;
    procedure dep_007692F8(Sender: TObject; Item: TObject; A, B, C: Integer);
  public
    procedure SetSpacePartition(const Value: TXSpacePartition);
  end;

implementation

procedure TXAIRegionManager.dep_007692F8(Sender: TObject; Item: TObject; A, B, C: Integer);
begin
end;

procedure TXAIRegionManager.SetSpacePartition(const Value: TXSpacePartition);
begin
  FSpacePartition := Value;
  if FSpacePartition <> nil then
    FSpacePartition.FOnItemMoved := dep_007692F8;
end;

end.
