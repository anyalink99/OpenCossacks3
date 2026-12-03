unit XGlobalCover;

{ The global tile list of the native unit XGlobalCover (VMT 0x72D4A4, size 0x20; class-metadata-witness-9's
  declaration) with its constructor 0x72D588 as the dep_<VA> boundary dep_0072D588. Other declarations and methods
  of the unit are outside this description. }

interface

uses OSWPersistentClasses;

type
  TXGlobalTileList = class(TPersistentObjectList)
  private
    FProject: TObject;
  public
    constructor dep_0072D588;                            { Create }
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

constructor TXGlobalTileList.dep_0072D588; begin end;

end.
