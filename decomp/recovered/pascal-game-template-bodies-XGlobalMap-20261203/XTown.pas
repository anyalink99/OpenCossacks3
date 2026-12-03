unit XTown;

{ The three town lists of the native unit XTown that the generator creates (class-metadata-witness-3/-9
  declarations): the town type collection (VMT 0x71BB5C, TCollection, size 0x1C) with its constructor 0x71BF28 as
  the dep_<VA> boundary dep_0071BF28, the town list (VMT 0x71BD0C) and the fraction list (VMT 0x71BDD8, size 0x20),
  both created by TPersistentObjectList's constructor. Other declarations and methods are outside this
  description. }

interface

uses Classes, OSWPersistentClasses;

type
  TXTownTypeCollection = class(TCollection)
  private
    FProject: TObject;
  public
    constructor dep_0071BF28;                            { Create }
  published
    property Project: TObject read FProject write FProject;
  end;

  TXTownList = class(TPersistentObjectList);

  TXFractionList = class(TPersistentObjectList)
  private
    FProject: TObject;
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

constructor TXTownTypeCollection.dep_0071BF28; begin end;

end.
