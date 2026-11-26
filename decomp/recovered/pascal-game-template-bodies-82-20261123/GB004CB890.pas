unit GB004CB890;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TPArr = array[0..0] of Pointer;
PPArr = ^TPArr;
TL = class(TObject)
  F4: Integer;
  F8: PPArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS;
  Pad1: array[0..$54-$3D-1] of Byte;
  F54: TS;
  Pad2: array[0..$60-$55-1] of Byte;
  F60: TL;
  procedure sub_004CB890;
end;
implementation
procedure TX.sub_004CB890;
var S: TS; I: Integer; P: PPArr;
begin
  S := [e1, e2];
  if S * F54 <> S then begin
    F54 := F54 + S;
    if (F60 <> nil) and not (e5 in F3C) then
      with F60 do begin
        P := F8;
        for I := 0 to FC - 1 do
          TX(P^[I]).sub_004CB890;
      end;
  end;
end;
end.
