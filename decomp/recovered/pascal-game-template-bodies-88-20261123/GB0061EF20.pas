unit GB0061EF20;
interface
type
TXRotationBehaviour = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
  Pad1: array[0..3] of Byte;
  F54: Integer;
  function M21(const N: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TXRotationBehaviour.M21(const N: AnsiString): Integer;
begin
  Result := 0;
  if dep_0040BE30(N, 'TargetObj') then
    Result := F4C
  else if dep_0040BE30(N, 'ReachedObj') then
    Result := F54;
end;
end.
