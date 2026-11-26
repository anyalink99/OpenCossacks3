unit GB00834C28;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(S: TObject); virtual;
end;
TC008331FC = class(TV)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  procedure Assign(S: TObject); override;
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.Assign(S: TObject); begin end;
procedure TC008331FC.Assign(S: TObject);
begin
  if S is TC008331FC then
    with TC008331FC(S) do begin
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
    end;
end;
end.
