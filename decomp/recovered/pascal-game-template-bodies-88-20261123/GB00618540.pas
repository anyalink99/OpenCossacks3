unit GB00618540;
interface
type
TQ = class(TObject)
  function dep_006179F4(const N: AnsiString): Single;
end;
TXConditionMachineBehaviour = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  Pad1: array[0..3] of Byte;
  F20: TQ;
  Pad2: array[0..3] of Byte;
  F28: Double;
  function M22(const N: AnsiString): Single;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TQ.dep_006179F4(const N: AnsiString): Single; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TXConditionMachineBehaviour.M22(const N: AnsiString): Single;
begin
  if dep_0040BE30(N, 'DeltaTime') then
    Result := F18
  else if dep_0040BE30(N, 'ProgressLastTime') then
    Result := F28
  else
    Result := F20.dep_006179F4(N);
end;
end.
