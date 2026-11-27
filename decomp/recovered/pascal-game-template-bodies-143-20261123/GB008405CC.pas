unit GB008405CC;
//va=8405CC
//size=81
//sym=TX.sub_008405CC
//keep=@TX.sub_008405CC
interface
type
TR8 = record A, B: Integer; end;
TX = class(TObject)
  Pad0: array[0..4] of Byte;
  F9: Boolean;
  Pad1: array[0..1] of Byte;
  FC: Integer;
  F10: Integer;
  F14: TR8;
  F1C: TR8;
  function sub_008405CC(Src: TObject): Boolean;
end;
var dep_00837D60: TClass;
implementation
function TX.sub_008405CC(Src: TObject): Boolean;
begin
  if not F9 and (Src <> Self) and (Src is dep_00837D60) then
  begin
    with TX(Src) do
    begin
      Self.F10 := F10;
      Self.FC := FC;
      Self.F14 := F14;
      Self.F1C := F1C;
      Result := True;
    end;
  end
  else
    Result := False;
end;
end.
