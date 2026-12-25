unit TntComCtrls;

interface

uses
  Classes, ComCtrls;

type
  TTntTabSheet = class(TTabSheet)
  private
    FPad228: array[0..3] of Byte;
    procedure SetCaption(const Value: WideString); // @0075F0C4
  public
    property Caption: WideString write SetCaption;
  end;

  TTntPageControl = class(TPageControl)
  private
    FPad280: array[0..3] of Byte;
  end;

implementation

procedure TTntTabSheet.SetCaption(const Value: WideString); {@0075F0C4}
begin
end;

end.
