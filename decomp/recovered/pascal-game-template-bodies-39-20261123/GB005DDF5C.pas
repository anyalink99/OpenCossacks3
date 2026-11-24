unit GB005DDF5C;
interface
type TD005DD9D0 = class(TObject) constructor dep_005DD9D0; end; TD005DD9D0C = class of TD005DD9D0;
type
TW005DDF5C_0 = class;
TW005DDF5C_1 = class;
TW005DDF5C_2 = class;
TV005DDF5C = class;
TW005DDF5C_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: AnsiString;
end;
TW005DDF5C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005DDF5C_2;
  procedure dep_0089DD90(P0: TObject);
end;
TW005DDF5C_2 = class(TObject)
  function dep_0040C758: AnsiString;
end;
TV005DDF5C = class(TObject)
  F4: TW005DDF5C_1;
  function sub_005DDF5C(A: Integer; B: Integer): Integer;
end;
var dep_005DD88C: TD005DD9D0C;
implementation
constructor TD005DD9D0.dep_005DD9D0;
begin end;
procedure TW005DDF5C_1.dep_0089DD90(P0: TObject);
begin end;
function TW005DDF5C_2.dep_0040C758: AnsiString;
begin Result := ''; end;
function TV005DDF5C.sub_005DDF5C(A: Integer; B: Integer): Integer;
var L0: TW005DDF5C_0;
begin
  L0 := TW005DDF5C_0(dep_005DD88C.dep_005DD9D0);
  L0.FC := F4.FC.dep_0040C758;
  L0.F8 := '';
  F4.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
