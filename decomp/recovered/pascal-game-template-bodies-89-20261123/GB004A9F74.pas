unit GB004A9F74;
//SYM TX.sub_004A9F74
interface
type
TS = record D: array[0..15] of Integer; end;
TR = record D: array[0..8] of Integer; end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004A9F98(const R: TR);
  procedure sub_004A9F74(const P: TS);
end;
procedure dep_004A3DB0(var R: TR; const P: TS);
implementation
procedure TX.dep_004A9F98(const R: TR); begin end;
procedure dep_004A3DB0(var R: TR; const P: TS); begin end;
procedure TX.sub_004A9F74(const P: TS);
var R: TR;
begin
  if F8 > 0 then begin
    dep_004A3DB0(R, P);
    dep_004A9F98(R);
  end;
end;
end.
