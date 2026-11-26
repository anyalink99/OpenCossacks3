unit GB00685794;
interface
type
TB = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TB;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
  Pad1: array[0..$74-$50-1] of Byte;
  F74: Integer;
end;
function sub_00685794: Integer;
function dep_00705944: TOb;
implementation
function dep_00705944: TOb; begin Result := nil; end;
function sub_00685794: Integer;
begin
  dep_00705944.F74 := dep_00705944.F4C.F6C.F74;
  Result := dep_00705944.F74;
end;
end.
