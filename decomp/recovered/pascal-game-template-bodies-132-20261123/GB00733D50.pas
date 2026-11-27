unit GB00733D50;
interface
uses GC00733D50;
type
TC = class(TObject)
  procedure dep_005B4620(const Buf; Count: Integer);
  procedure dep_005B4838(I: Integer);
  procedure dep_005B468C(V: Single);
end;
TX = class(TObject)
  Pad: array[4..$117] of Byte;
  F118: TC;
  procedure sub_00733D50(Idx: Integer);
end;
procedure dep_008CE250(A, B: Pointer);
implementation
procedure TC.dep_005B4620(const Buf; Count: Integer); begin end;
procedure TC.dep_005B4838(I: Integer); begin end;
procedure TC.dep_005B468C(V: Single); begin end;
procedure dep_008CE250(A, B: Pointer); begin end;
procedure TX.sub_00733D50(Idx: Integer);
var B: Byte;
begin
  if F118 = nil then Exit;
  if (Idx < 0) or (Idx > 7) then Exit;
  B := 6;
  F118.dep_005B4620(B, 1);
  F118.dep_005B4838(Idx);
  case Idx of
    0: F118.dep_005B468C(dep_0090448C);
    1: F118.dep_005B468C(dep_00904490);
    2: F118.dep_005B468C(dep_00904494);
    3: F118.dep_005B468C(dep_00904498);
    4: F118.dep_005B468C(dep_0090449C);
    5: F118.dep_005B468C(dep_009044A0);
    6: F118.dep_005B468C(dep_009044A4);
    7: F118.dep_005B468C(dep_009044A8);
  else
    dep_008CE250(nil, nil);
  end;
end;
end.
