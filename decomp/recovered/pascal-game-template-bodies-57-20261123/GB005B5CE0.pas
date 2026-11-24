unit GB005B5CE0;
interface
type
TV005B5CE0 = class;
TV005B5CE0 = class(TObject)
  Pad0: array[0..207] of Byte;
  FD4: Byte;
  Pad1: array[0..2] of Byte;
  FD8: Integer;
  FDC: Integer;
  function dep_005BB11C: AnsiString;
  function dep_005BB154: Word;
  procedure dep_005B5DB8(const P0: AnsiString; P1: Integer);
  procedure sub_005B5CE0(A: Integer; B: Integer);
end;
implementation
function TV005B5CE0.dep_005BB11C: AnsiString;
begin Result := ''; end;
function TV005B5CE0.dep_005BB154: Word;
begin Result := 0; end;
procedure TV005B5CE0.dep_005B5DB8(const P0: AnsiString; P1: Integer);
begin end;
procedure TV005B5CE0.sub_005B5CE0(A: Integer; B: Integer);
begin
  FD4 := 1;
  FD8 := A;
  FDC := 0;
  dep_005B5DB8(dep_005BB11C, dep_005BB154);
end;
end.
