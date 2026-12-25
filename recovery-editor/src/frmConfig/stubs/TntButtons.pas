unit TntButtons;

interface

uses
  Classes, Buttons;

type
  TTntSpeedButton = class(TSpeedButton)
  private
    FPad188: array[0..7] of Byte;
    procedure SetCaption(const Value: WideString); // @0075DD44
  public
    property Caption: WideString write SetCaption;
  end;

implementation

procedure TTntSpeedButton.SetCaption(const Value: WideString); {@0075DD44}
begin
end;

end.
