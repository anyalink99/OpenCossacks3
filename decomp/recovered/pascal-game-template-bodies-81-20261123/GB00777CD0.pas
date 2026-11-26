unit GB00777CD0;
interface
type
TT = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TU = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TT;
end;
TV = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: Single;
end;
TX = class(TObject)
  Pad0: array[0..$11C-5] of Byte;
  F11C: TV;
  function dep_00777A30: TU;
  function sub_00777CD0: Single;
end;
implementation
function TX.dep_00777A30: TU; begin Result := nil; end;
function TX.sub_00777CD0: Single;
var T: TT;
begin
  T := dep_00777A30.FA0;
  Result := Sqrt(Sqr(T.F4) + Sqr(T.F8)) + Sqrt(Sqr(F11C.F118) * 2.0) * 2.0;
end;
end.
