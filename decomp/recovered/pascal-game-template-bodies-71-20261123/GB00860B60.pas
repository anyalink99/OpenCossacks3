unit GB00860B60;
interface
type
TV00860B60 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Double;
  F18: Double;
  Pad1: array[0..7] of Byte;
  F28: Double;
  F30: Byte;
  F31: Boolean;
  function sub_00860B60: AnsiString;
end;
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString;
implementation
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
function TV00860B60.sub_00860B60: AnsiString;
begin
  if not F31 then
    case F30 of
      0: Result := FC + dep_0040DDF8(' (OneShot ST=%g)', [F10]);
      1: Result := FC + dep_0040DDF8(' (Continuous ST=%g ET=%g)', [F10, F18]);
      2: Result := FC + dep_0040DDF8(' (Periodic ST=%g ET=%g P=%g)', [F10, F18, F28]);
    end;
end;
end.
