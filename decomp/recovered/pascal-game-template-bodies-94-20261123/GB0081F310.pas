unit GB0081F310;
interface
type
TR = record A: array[0..5] of Single; end;
TQ = record A: array[0..3] of Single; end;
TX = class(TObject)
  function dep_0081F858: TR;
  function dep_0081F87C: TQ;
  function sub_0081F310(P: TX; A, B: Integer): Boolean;
end;
function dep_004C5608(const A: TR; const B: TQ): Byte;
implementation
function TX.dep_0081F858: TR; begin end;
function TX.dep_0081F87C: TQ; begin end;
function dep_004C5608(const A: TR; const B: TQ): Byte; begin Result := 0; end;
function TX.sub_0081F310(P: TX; A, B: Integer): Boolean;
begin
  Result := dep_004C5608(dep_0081F858, P.dep_0081F87C) <> 0;
end;
end.
