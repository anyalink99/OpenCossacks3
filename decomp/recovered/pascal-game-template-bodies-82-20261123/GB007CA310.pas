unit GB007CA310;
interface
type
TP8 = record X, Y: Integer; end;
TR16 = record A, B: TP8; end;
TG = class(TObject)
  Pad0: array[0..$D8-5] of Byte;
  FD8: TP8;
  FE0: TP8;
end;
PG = ^TG;
TX = class(TObject)
  procedure dep_007CA2FC(P: Integer);
  procedure dep_007C4F50(const R: TR16);
  procedure sub_007CA310(P: Integer);
end;
var dep_008FC414: PG;
implementation
procedure TX.dep_007CA2FC(P: Integer); begin end;
procedure TX.dep_007C4F50(const R: TR16); begin end;
procedure TX.sub_007CA310(P: Integer);
var R: TR16;
begin
  R.A := dep_008FC414^.FD8;
  R.B := TG(Pointer(dep_008FC414)^).FE0;
  dep_007CA2FC(P);
  dep_007C4F50(R);
end;
end.
