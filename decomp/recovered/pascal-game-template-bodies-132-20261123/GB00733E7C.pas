unit GB00733E7C;
{$G+}
interface
uses GC00733E7C;
type
TW = class(TObject)
  procedure dep_005B4620(var B; N: Integer);
  procedure dep_005B4838(V: Integer);
  procedure dep_005B4774(V: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: TW;
  procedure sub_00733E7C(P: Integer);
end;
procedure dep_008CE250(B: Boolean; const S: AnsiString);
implementation
procedure TW.dep_005B4620(var B; N: Integer); begin end;
procedure TW.dep_005B4838(V: Integer); begin end;
procedure TW.dep_005B4774(V: Integer); begin end;
procedure dep_008CE250(B: Boolean; const S: AnsiString); begin end;
procedure TX.sub_00733E7C(P: Integer);
var B: Byte;
begin
  if (F118 <> nil) and (P >= 0) and (P <= 7) then begin
    B := 5;
    F118.dep_005B4620(B, 1);
    F118.dep_005B4838(P);
    case P of
    0: F118.dep_005B4774(dep_00904464);
    1: F118.dep_005B4774(dep_00904468);
    2: F118.dep_005B4774(dep_0090446C);
    3: F118.dep_005B4774(dep_00904470);
    4: F118.dep_005B4774(dep_00904474);
    5: F118.dep_005B4774(dep_00904478);
    6: F118.dep_005B4774(dep_0090447C);
    7: F118.dep_005B4774(dep_00904480);
    else dep_008CE250(False, '');
    end;
  end;
end;
end.
