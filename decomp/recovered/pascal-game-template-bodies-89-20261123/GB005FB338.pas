unit GB005FB338;
//SYM sub_005FB338
interface
type
TB = class(TObject) function dep_005F0D28(A: Integer): TObject; end;
function dep_005F0A7C: TB;
procedure sub_005FB338(A: Integer); stdcall;
implementation
function TB.dep_005F0D28(A: Integer): TObject; begin Result := nil; end;
function dep_005F0A7C: TB; begin Result := nil; end;
procedure sub_005FB338(A: Integer); stdcall;
begin
  dep_005F0A7C.dep_005F0D28(A).Free;
end;
end.
