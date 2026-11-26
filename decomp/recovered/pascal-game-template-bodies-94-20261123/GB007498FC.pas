unit GB007498FC;
{$G+}
interface
uses GC007498FC;
type
TC007486BC = class(TObject)
  constructor dep_00749260;
end;
TP = class(TObject)
  constructor dep_00749374;
end;
TX = class(TP)
  Pad: array[0..$34-5] of Byte;
  F34: Integer;
  F38: Boolean;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: TC007486BC;
  F4C: AnsiString;
  F50: Integer;
  F54: TVec3;
  F60: TVec3;
  constructor Create;
end;
implementation
constructor TC007486BC.dep_00749260; begin end;
constructor TP.dep_00749374; begin end;
constructor TX.Create;
begin
  inherited dep_00749374;
  F34 := 0;
  F38 := True;
  F3C := 0;
  F40 := 0;
  F44 := 0;
  F4C := '';
  F50 := 0;
  if F48 = nil then F48 := TC007486BC.dep_00749260;
  F54 := dep_008F4A98;
  F60 := dep_008F4A68;
end;
end.
