unit GB00733FB0;
{$G+}
interface
uses GC00733FB0;
type
TW = class(TObject)
  procedure dep_005B4620(var B; N: Integer);
  procedure dep_005B4838(V: Integer);
  procedure dep_005B47B0(V: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: TW;
  procedure sub_00733FB0(P: Integer);
end;
procedure dep_008CE250(B: Boolean; const S: AnsiString);
implementation
procedure TW.dep_005B4620(var B; N: Integer); begin end;
procedure TW.dep_005B4838(V: Integer); begin end;
procedure TW.dep_005B47B0(V: Integer); begin end;
procedure dep_008CE250(B: Boolean; const S: AnsiString); begin end;
procedure TX.sub_00733FB0(P: Integer);
var B: Byte;
begin
  if (F118 <> nil) and (P >= 0) and (P <= 7) then begin
    B := 7;
    F118.dep_005B4620(B, 1);
    F118.dep_005B4838(P);
    case P of
    0: F118.dep_005B47B0(dep_009044AC);
    1: F118.dep_005B47B0(dep_009044B0);
    2: F118.dep_005B47B0(dep_009044B4);
    3: F118.dep_005B47B0(dep_009044B8);
    4: F118.dep_005B47B0(dep_009044BC);
    5: F118.dep_005B47B0(dep_009044C0);
    6: F118.dep_005B47B0(dep_009044C4);
    7: F118.dep_005B47B0(dep_009044C8);
    else dep_008CE250(False, '');
    end;
  end;
end;
end.
