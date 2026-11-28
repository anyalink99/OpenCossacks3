unit GB0086E05C;
interface
type
  TXAnimationCycleOwner = class(TObject)
    function dep_0086E5E4: Integer;
  end;
  TXAnimationCycleItem = class(TObject)
  public
    F4: TXAnimationCycleOwner;
    F8: AnsiString;
    FC: Integer;
    F10: Integer;
    F14: array[0..6] of Integer;
    F30: Integer;
    constructor Create(AOwner: TXAnimationCycleOwner);
  end;
implementation
uses SysUtils;
function TXAnimationCycleOwner.dep_0086E5E4: Integer; begin Result := 0; end;
constructor TXAnimationCycleItem.Create(AOwner: TXAnimationCycleOwner);
begin
  inherited Create;
  F4 := AOwner;
  if F4 <> nil then
    F8 := Format('AnimationCycle%d', [F4.dep_0086E5E4]);
  FC := 1;
  F10 := -1;
  F30 := -1;
end;
end.
