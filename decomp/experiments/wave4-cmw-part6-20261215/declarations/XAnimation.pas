unit XAnimation;

interface

uses Classes, OSWParents;

type
  TXAnimationCycleOption = (acoSkipActions, acoRandomCycle, acoRandomFrame, acoSmoothAnimation);
  TXAnimationCycleOptions = set of TXAnimationCycleOption;

  TXAnimationCyclesList = class;
  TXAnimationsLibrary = class;

  TXAnimationCycles = class(TXAnimationCycleItem)
  public
    Name: AnsiString;
    FromName: AnsiString;
    Member1225: Integer;
    Index: Integer;
    Member0064: TXAnimationCyclesList;
    Items: TObject;
    Options: TXAnimationCycleOptions;
    CyclesList: Boolean;
  end;

  TXAnimationCyclesList = class(TObject)
  public
    Cycles: array of array of TXAnimationCycles;
    Names: TStringList;
    NamesDirty: Boolean;
    FileName: AnsiString;
    Name: AnsiString;
    LibraryOwner: TXAnimationsLibrary;
  end;

  TXAnimationsLibrary = class(TObject)
  public
    Items: TObject;
    FileName: AnsiString;
    Member0067: TXAnimationCyclesList;
    FField0952: TObject;
  end;

implementation

end.
