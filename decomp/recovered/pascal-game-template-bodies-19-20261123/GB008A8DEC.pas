unit GB008A8DEC;
interface
type TD00410DD4 = class(TObject) constructor dep_00410DD4(const P0: AnsiString); end; TD00410DD4C = class of TD00410DD4;
type
TV008A8DEC = class;
TP008A8DEC = class(TObject) constructor Create; end;
TV008A8DEC = class(TP008A8DEC)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  procedure dep_008A9274;
  constructor Create(A: Integer);
end;
var dep_0040AF14: TD00410DD4C;
procedure dep_00404D54(P0: TObject);
implementation
constructor TD00410DD4.dep_00410DD4(const P0: AnsiString);
begin end;
procedure TV008A8DEC.dep_008A9274;
begin end;
procedure dep_00404D54(P0: TObject);
begin end;
constructor TP008A8DEC.Create;
begin end;
constructor TV008A8DEC.Create(A: Integer);
begin
  inherited Create;
  if A = 0 then begin
dep_00404D54(dep_0040AF14.dep_00410DD4('TSynWordWrapPlugin must be owned by TCustomSynEdit'));
end;
  F20 := A;
  dep_008A9274;
end;
end.
