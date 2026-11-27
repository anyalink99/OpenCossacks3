unit GB00515E40;
interface
type
TDum = record
  D1: array[0..1] of Byte;
  D2: array[0..2] of Byte;
  D3: array[0..3] of Byte;
  D4: array[0..4] of Byte;
  D5: array[0..5] of Byte;
  D6: array[0..6] of Byte;
  D7: array[0..7] of Byte;
end;
TRec = record
  A, B, C: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$80-5] of Byte;
  F80: array of TRec;
  procedure sub_00515E40(N: Integer; const R: TRec);
end;
implementation
procedure TX.sub_00515E40(N: Integer; const R: TRec);
begin
  if N > High(F80) then
    SetLength(F80, N + 1);
  F80[N] := R;
end;
end.
