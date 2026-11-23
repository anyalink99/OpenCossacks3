unit GB008640F4;
interface
type
TW008640F4_0 = class;
TW008640F4_1 = class;
TV008640F4 = class;
TW008640F4_0 = class(TObject)
  function dep_0040C758: AnsiString;
end;
TW008640F4_1 = class(TObject)
  procedure dep_00865458(P0: Integer; const P1: AnsiString);
end;
TV008640F4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW008640F4_1;
  procedure sub_008640F4(A: Integer; B: TW008640F4_0);
end;
implementation
function TW008640F4_0.dep_0040C758: AnsiString;
begin Result := ''; end;
procedure TW008640F4_1.dep_00865458(P0: Integer; const P1: AnsiString);
begin end;
procedure TV008640F4.sub_008640F4(A: Integer; B: TW008640F4_0);
var L4: AnsiString;
begin
  L4 := B.dep_0040C758;
  F18.dep_00865458(A, L4);
end;
end.
