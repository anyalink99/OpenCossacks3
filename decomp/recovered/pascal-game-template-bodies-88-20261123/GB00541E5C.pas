unit GB00541E5C;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(S: TObject); virtual;
  procedure V3; virtual;
  procedure NotifyChange(S: TObject); virtual;
end;
TC00541868 = class(TV)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  procedure Assign(S: TObject); override;
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.Assign(S: TObject); begin end;
procedure TV.V3; begin end;
procedure TV.NotifyChange(S: TObject); begin end;
procedure TC00541868.Assign(S: TObject);
begin
  if S is TC00541868 then begin
    F18 := TC00541868(S).F18;
    F1C := TC00541868(S).F1C;
    F20 := TC00541868(S).F20;
    F24 := TC00541868(S).F24;
    NotifyChange(Self);
  end else
    inherited Assign(S);
end;
end.
