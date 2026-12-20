unit XGlobalCover;
{$I oc3.inc}

{ Classes of the native unit XGlobalCover (code 0x72D55C..0x72D628): persistent lists of the global map cover.
  Ported from the disassembly of decomp/game-g/cossacks.exe. Streamed through TPersistentObjectList (layout
  unchanged from port/decl). }

interface

uses OSWPersistentClasses;

type
  { adds no fields to TPersistentObjectList }
  TXGlobalPatternList = class(TPersistentObjectList)
  public
    destructor Destroy; override;               { 0x72D55C }
  end;

  TXGlobalTileList = class(TPersistentObjectList)
  private
    FProject: TObject;                          { 1C }
  public
    constructor Create; override;               { 0x72D588 }
    destructor Destroy; override;               { 0x72D5C4 }
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

{ 0x72D55C: Clean (VMT slot $4C), then inherited }
destructor TXGlobalPatternList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x72D588 }
constructor TXGlobalTileList.Create;
begin
  inherited Create;
  FProject := nil;
end;

{ 0x72D5C4: Clean (VMT slot $4C), then inherited }
destructor TXGlobalTileList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

end.
