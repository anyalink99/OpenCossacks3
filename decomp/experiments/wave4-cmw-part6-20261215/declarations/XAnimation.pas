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
    TotalCycles: Integer;
    Index: Integer;
    CycleList: TXAnimationCyclesList;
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
    DefaultCycles: TXAnimationCyclesList;
    FTrackPointPresets: TObject;
  end;

implementation

end.
