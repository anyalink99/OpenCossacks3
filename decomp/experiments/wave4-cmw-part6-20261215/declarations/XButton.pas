unit XButton;

interface

uses Classes;

type
  TXButtonCollection = class(TCollection)
  public
    FFileName: AnsiString;
    FMaterialLibraryInterface: TObject;
    FOnApply: TNotifyEvent;
  end;

implementation

end.
