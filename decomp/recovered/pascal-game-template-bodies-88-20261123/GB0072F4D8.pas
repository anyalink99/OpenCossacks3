unit GB0072F4D8;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(S: TObject); virtual;
end;
TC0072DF14 = class(TV)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10, F14, F18, F1C, F20, F24, F28, F2C, F30, F34, F38, F3C: Integer;
  procedure Assign(S: TObject); override;
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.Assign(S: TObject); begin end;
procedure TC0072DF14.Assign(S: TObject);
begin
  if S is TC0072DF14 then
    with TC0072DF14(S) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
      Self.F20 := F20;
      Self.F24 := F24;
      Self.F28 := F28;
      Self.F2C := F2C;
      Self.F30 := F30;
      Self.F34 := F34;
      Self.F38 := F38;
      Self.F3C := F3C;
    end;
end;
end.
