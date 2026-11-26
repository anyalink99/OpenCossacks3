unit GB0081F3A0;
interface
type
TR16 = record A, B, C, D: Integer; end;
TR24 = record A, B, C, D, E, F: Integer; end;
TK = class(TObject)
end;
TX = class(TObject)
  function dep_0081F87C: TR16;
  function sub_0081F3A0(P1: TK; P2: Integer; A1: Integer): Boolean;
end;
function dep_0081F858(P: TK): TR24;
function dep_004C5628(const A: TR16; const B: TR24): Boolean;
implementation
function dep_0081F858(P: TK): TR24; begin end;
function dep_004C5628(const A: TR16; const B: TR24): Boolean; begin Result := False; end;
function TX.dep_0081F87C: TR16; begin end;
function TX.sub_0081F3A0(P1: TK; P2: Integer; A1: Integer): Boolean;
begin
  Result := dep_004C5628(dep_0081F87C, dep_0081F858(P1)) <> False;
end;
end.
