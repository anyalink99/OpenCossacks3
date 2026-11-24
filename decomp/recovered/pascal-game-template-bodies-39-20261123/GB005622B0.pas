unit GB005622B0;
interface
type TD00560AF4 = class(TObject) constructor dep_00560AF4(P0: TObject); end; TD00560AF4C = class of TD00560AF4;
type
TW005622B0_0 = class;
TV005622B0 = class;
TW005622B0_2 = class;
TW005622B0_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV005622B0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005622B0_2;
  Pad1: array[0..7] of Byte;
  F18: Byte;
  function sub_005622B0: Integer;
end;
TW005622B0_2 = class(TObject)
  function dep_0089DD90(P0: TObject): Integer;
end;
var dep_0055FF98: TD00560AF4C;
implementation
constructor TD00560AF4.dep_00560AF4(P0: TObject);
begin end;
function TW005622B0_2.dep_0089DD90(P0: TObject): Integer;
begin Result := 0; end;
function TV005622B0.sub_005622B0: Integer;
var L0: TW005622B0_0;
begin
  L0 := TW005622B0_0(dep_0055FF98.dep_00560AF4(Self));
  L0.F8 := FC.dep_0089DD90(L0);
  F18 := 0;
  Result := Integer(L0);
end;
end.
