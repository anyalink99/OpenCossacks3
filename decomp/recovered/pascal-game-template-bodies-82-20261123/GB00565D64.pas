unit GB00565D64;
interface
type
TR = class(TObject)
  Pad: array[0..$14-5] of Byte;
  F14: Pointer;
  procedure dep_00562570(N: Integer);
  procedure dep_00562878(Q: Pointer; A1: Integer; A2, A3: Single; A4, A5: Integer);
end;
TX = class(TObject)
  function dep_005658F4(P: Pointer): TR;
  procedure sub_00565D64(P: Pointer; Q: Pointer; A1: Integer; A2, A3: Single; A4, A5: Integer);
end;
implementation
procedure TR.dep_00562570(N: Integer); begin end;
procedure TR.dep_00562878(Q: Pointer; A1: Integer; A2, A3: Single; A4, A5: Integer); begin end;
function TX.dep_005658F4(P: Pointer): TR; begin Result := nil; end;
procedure TX.sub_00565D64(P: Pointer; Q: Pointer; A1: Integer; A2, A3: Single; A4, A5: Integer);
begin
  if dep_005658F4(P).F14 = nil then dep_005658F4(P).dep_00562570(3);
  dep_005658F4(P).dep_00562878(Q, A1, A2, A3, A4, A5);
end;
end.
