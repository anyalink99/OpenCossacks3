unit GB00568FF8;
interface
type
TR = record F0: Double; F8: Double; end;
TA0 = class(TObject)
  procedure dep_005524C0(const R: TR);
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA0;
  Pad1: array[0..$118-$A4-1] of Byte;
  F118: Double;
  procedure dep_00568A78;
  procedure dep_00568920;
  procedure sub_00568FF8(const A: TR);
end;
implementation
procedure TA0.dep_005524C0(const R: TR); begin end;
procedure TX.dep_00568A78; begin end;
procedure TX.dep_00568920; begin end;
procedure TX.sub_00568FF8(const A: TR);
var L: TR;
begin
  if A.F8 > F118 then begin
    dep_00568A78;
    L := A;
    L.F0 := L.F8 - F118;
    FA0.dep_005524C0(L);
    F118 := A.F8;
    dep_00568920;
  end;
end;
end.
