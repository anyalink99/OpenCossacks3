unit XGuiPageControl;

interface

uses Classes, OSWParents;

type
  TXGuiPageControl = class(TOSWImageGuiControl)
  public
    FActivePageName: AnsiString;
    FOnChange: TNotifyEvent;
  end;

implementation

end.
