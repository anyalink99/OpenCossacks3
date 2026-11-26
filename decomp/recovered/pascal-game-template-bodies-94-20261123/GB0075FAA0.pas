unit GB0075FAA0;
interface
type
TC = class(TObject)
  function dep_00425DDC: Integer;
end;
TP = class(TObject)
  constructor Create(C: TC); virtual;
end;
TX = class(TP)
  F4, F8: Integer;
  FC: AnsiString;
  F10: Integer;
  constructor Create(C: TC); override;
end;
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString;
implementation
constructor TP.Create(C: TC); begin end;
function TC.dep_00425DDC: Integer; begin Result := 0; end;
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString; begin end;
constructor TX.Create(C: TC);
begin
  inherited Create(C);
  FC := dep_0040DDF8('PFXManager%d', [C.dep_00425DDC]);
  F10 := 0;
end;
end.
