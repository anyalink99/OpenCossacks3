unit GB005F4328;
interface
type TS = class(TObject)
  procedure dep_004CFEF4;
  procedure dep_004CFEF8;
end;
TX = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TS;
  procedure dep_005F40E4(var A: Integer);
  function dep_004C9D90: Integer;
  procedure dep_005F4140(A, B: Integer);
  procedure dep_00869330(var A: Integer; B: Boolean; C: Boolean);
  procedure sub_005F4328(var A: Integer; B: Boolean; C: Boolean);
end;

implementation
procedure TS.dep_004CFEF4; begin end;
procedure TS.dep_004CFEF8; begin end;
procedure TX.dep_005F40E4(var A: Integer); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
procedure TX.dep_005F4140(A, B: Integer); begin end;
procedure TX.dep_00869330(var A: Integer; B: Boolean; C: Boolean); begin end;
procedure TX.sub_005F4328(var A: Integer; B: Boolean; C: Boolean);
begin
  F5C.dep_004CFEF4;
  try
    dep_005F40E4(A);
    if dep_004C9D90 > 1 then dep_005F4140(0, dep_004C9D90 - 1);
  except
  end;
  F5C.dep_004CFEF8;
  dep_00869330(A, B, C);
end;
end.
