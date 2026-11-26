unit GB0087B6A8;
interface
type
TP0087B6A8 = class(TObject)
  Pad0: array[0..11] of Byte;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
TC008795F4 = class(TP0087B6A8)
  F10: Pointer;
  F14: Integer;
  Pad18: array[0..$108-$18-1] of Byte;
  F108: Integer;
  F10C: Integer;
  F110: Integer;
  F114: Integer;
  procedure dep_0087A3B4(P: Pointer);
  procedure dep_0087B47C(Source: TObject);
  procedure dep_0087A434;
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TP0087B6A8.V0; begin end;
procedure TP0087B6A8.V1; begin end;
procedure TP0087B6A8.Assign(Source: TObject); begin end;
procedure TC008795F4.dep_0087A3B4(P: Pointer); begin end;
procedure TC008795F4.dep_0087B47C(Source: TObject); begin end;
procedure TC008795F4.dep_0087A434; begin end;
procedure TC008795F4.Assign(Source: TObject);
begin
  if Source is TC008795F4 then
    with TC008795F4(Source) do begin
      Self.dep_0087A3B4(F10);
      Self.dep_0087B47C(Source);
      Self.F14 := F14;
      Self.F108 := F108;
      Self.F10C := F10C;
      Self.F110 := F110;
      Self.F114 := F114;
      Self.dep_0087A434;
    end;
  inherited Assign(Source);
end;
end.