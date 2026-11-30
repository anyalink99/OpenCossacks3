unit GB00762D88_R2b;
//sym TX.sub_00762D88
interface
type
TR8 = record A, B: Integer; end;
TE = class(TObject)
  F4: Integer;
  F8: TR8;
  F10, F14, F18: Integer;
end;
PEArr = ^TEArr;
TEArr = array[0..1000] of TE;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: PEArr;
  procedure dep_00762DF8(W, H: Integer);
  procedure sub_00762D88(Src: TX);
end;
implementation
procedure TX.dep_00762DF8(W, H: Integer); begin end;
procedure TX.sub_00762D88(Src: TX);
var I: Integer;
begin
  if Src <> nil then begin
    dep_00762DF8(Src.F8, Src.FC);
    for I := 0 to Src.F4 - 1 do
    begin
      F10^[I].F8 := Src.F10^[I].F8;
      F10^[I].F10 := Src.F10^[I].F10;
      F10^[I].F14 := Src.F10^[I].F14;
      F10^[I].F18 := Src.F10^[I].F18;
    end;
  end;
end;
end.
