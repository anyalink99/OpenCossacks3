unit GB005A9708;
interface
type
TV005A9708 = class;
TW005A9708_1 = class;
TV005A9708 = class(TObject)
  procedure dep_0086C5E4(P0: TObject);
  procedure dep_005A9588(P0: Integer; P1: TObject);
  procedure sub_005A9708(A: TW005A9708_1);
end;
TW005A9708_1 = class(TObject)
  function dep_00895430(const P0: AnsiString): Integer;
end;
implementation
procedure TV005A9708.dep_0086C5E4(P0: TObject);
begin end;
procedure TV005A9708.dep_005A9588(P0: Integer; P1: TObject);
begin end;
function TW005A9708_1.dep_00895430(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TV005A9708.sub_005A9708(A: TW005A9708_1);
begin
  if Pointer(A) = nil then Exit;
  dep_0086C5E4(A);
  dep_005A9588(A.dep_00895430('setup'), Self);
end;
end.
