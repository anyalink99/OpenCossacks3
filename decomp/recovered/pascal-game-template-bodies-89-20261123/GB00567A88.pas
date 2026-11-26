unit GB00567A88;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TS;
  procedure dep_00567E0C;
  procedure dep_00567DB0;
  procedure SetLODActorLoaded(Value: Boolean);
end;
implementation
procedure TX.dep_00567E0C; begin end;
procedure TX.dep_00567DB0; begin end;
procedure TX.SetLODActorLoaded(Value: Boolean);
begin
  if e0 in F14 then begin
    if not Value then dep_00567E0C else Include(F14, e1);
  end else if Value then dep_00567DB0;
end;
end.
