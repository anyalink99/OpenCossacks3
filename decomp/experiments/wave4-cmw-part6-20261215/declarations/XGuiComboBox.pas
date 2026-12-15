unit XGuiComboBox;

interface

uses Classes, OSWParents;

type
  TXGuiComboBox = class(TOSWImageGuiControl)
  public
    FListBox: TObject;
    FOnChange: TNotifyEvent;
  end;

implementation

end.
