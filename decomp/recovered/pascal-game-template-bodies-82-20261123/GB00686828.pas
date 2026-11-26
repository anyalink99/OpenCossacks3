unit GB00686828;
interface
type
TB = class(TObject)
  procedure dep_005B67CC(A: Integer; B: Integer; const S: AnsiString);
end;
TA = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TB;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
function dep_00705944: TOb;
procedure sub_00686828(A: Integer; B: Integer; S: AnsiString); stdcall;
implementation
procedure TB.dep_005B67CC(A: Integer; B: Integer; const S: AnsiString); begin end;
function dep_00705944: TOb; begin Result := nil; end;
procedure sub_00686828(A: Integer; B: Integer; S: AnsiString); stdcall;
begin
  dep_00705944.F4C.F6C.dep_005B67CC(A, B, S);
end;
end.
