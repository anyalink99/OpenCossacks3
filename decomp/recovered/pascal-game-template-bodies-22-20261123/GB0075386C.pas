unit GB0075386C;
interface
type
TW0075386C_0 = class;
TV0075386C = class;
TW0075386C_0 = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: Integer;
end;
TV0075386C = class(TObject)
  function dep_00753820: TW0075386C_0;
  function sub_0075386C: Integer;
end;
implementation
function TV0075386C.dep_00753820: TW0075386C_0;
begin Result := nil; end;
function TV0075386C.sub_0075386C: Integer;
begin
  Result := dep_00753820.FB8;
end;
end.
