unit GB00569104;
//M TX.sub_00569104
interface
type
TR = class(TObject)
  function dep_00562358: Integer;
end;
TA0 = class(TObject)
  Pad0: array[0..$164-$4-1] of Byte;
  F164: Single;
  function dep_005658F4(B: Integer; A: Single): TR;
  procedure dep_005524C0(var D: Double);
  procedure dep_00565974(P: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$A0-$4-1] of Byte;
  FA0: TA0;
  FA4: Integer;
  FA8: Integer;
  Pad1: array[0..$108-$AC-1] of Byte;
  F108: Double;
  F110: Double;
  F118: Double;
  procedure dep_00568A78;
  procedure dep_00568920;
  procedure sub_00569104(P1: Integer; A: Single);
end;
implementation
function TR.dep_00562358: Integer; begin Result := 0; end;
function TA0.dep_005658F4(B: Integer; A: Single): TR; begin Result := nil; end;
procedure TA0.dep_005524C0(var D: Double); begin end;
procedure TA0.dep_00565974(P: Integer); begin end;
procedure TX.dep_00568A78; begin end;
procedure TX.dep_00568920; begin end;
procedure TX.sub_00569104(P1: Integer; A: Single);
var L: TA0;
begin
  L := FA0;
  L.F164 := A;
  FA8 := L.dep_005658F4(FA4, A).dep_00562358;
  dep_00568A78;
  if F110 > F118 then begin
    FA0.dep_005524C0(F108);
    F118 := F110;
  end;
  FA0.dep_00565974(P1);
  dep_00568920;
end;
end.
