unit XProgressBarCollection;

{ Sixth route (class-metadata-witness-6): an item of the native unit XProgressBarCollection (RTTI unit name). Its two
  Strings are listed by the native InitTable ($C, $10); their names are the XML attribute names ('name', 'filename')
  that the unit's installed XML reader (0x5DCA04) stores into them. Methods are outside this description. }

interface

uses Classes;

type
  TXProgressBarCollectionItem = class(TCollectionItem)
  private
    FName: String;
    FFileName: String;
  end;

type
  { Forty-eighth route (META16): the progress-bar collection; its one own field is set only by the constructor (FTag,
    owner decision 2026-12-07 (b)). }
  TXProgressBarCollection = class(TCollection)
  private
    FTag: Integer;                               { 18 }
  end;

implementation

end.
