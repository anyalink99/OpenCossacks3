unit GB007CA4F8;
{$G+}
interface
uses GC007CA4F8;
type
TR = record A, B: TPt; end;
TX = class(TObject)
  procedure dep_007CA4E4(P: Integer);
  procedure dep_007C4F50(const R: TR);
  procedure sub_007CA4F8(P: Integer);
end;
implementation
procedure TX.dep_007CA4E4(P: Integer); begin end;
procedure TX.dep_007C4F50(const R: TR); begin end;
procedure TX.sub_007CA4F8(P: Integer);
var R: TR;
begin
  R.A := dep_008FA508.FD8;
  R.B := dep_008FA508.FE0;
  dep_007CA4E4(P);
  dep_007C4F50(R);
end;
end.
