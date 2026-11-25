//keep ["TC005603CC"]
//binds {"GB00562D18.TP00562D18.Assign": 5576908}
unit GB00562D18;
interface
type
TP00562D18 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
TW1AC = class(TObject) procedure dep_00546A88(O: TObject); end;
TW1B4 = class(TObject) procedure dep_00858E88(O: TObject); end;
TC005603CC = class(TP00562D18)
  Pad0: array[0..$120-5] of Byte;
  F120: TP00562D18;
  Pad1: array[0..$158-$124-1] of Byte;
  F158: TP00562D18;
  F15C, F160, F164: Integer;
  F168: Single;
  F16C: Integer;
  F170: Integer;
  Pad2: array[0..$180-$174-1] of Byte;
  F180, F184: Integer;
  F188, F189: Byte;
  F18C, F190, F194, F198, F19C, F1A0, F1A4, F1A8: Integer;
  F1AC: TW1AC;
  F1B0: Byte;
  F1B4: TW1B4;
  F1B8: Integer;
  Pad3: array[0..$1C4-$1BC-1] of Byte;
  F1C4: Byte;
  F1C8, F1CC, F1D0, F1D4, F1D8, F1DC: Integer;
  procedure dep_00565834(S: Single);
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TP00562D18.V0; begin end;
procedure TP00562D18.V1; begin end;
procedure TP00562D18.Assign(Source: TObject); begin end;
procedure TW1AC.dep_00546A88(O: TObject); begin end;
procedure TW1B4.dep_00858E88(O: TObject); begin end;
procedure TC005603CC.dep_00565834(S: Single); begin end;
procedure TC005603CC.Assign(Source: TObject);
begin
  inherited Assign(Source);
  if Source is TC005603CC then
    with TC005603CC(Source) do begin
      Self.F158.Assign(F158);
      Self.F15C := F15C;
      Self.F160 := F160;
      Self.F170 := F170;
      Self.F164 := F164;
      Self.F120.Assign(F120);
      Self.dep_00565834(F168);
      Self.F180 := F180;
      Self.F184 := F184;
      Self.F188 := F188;
      Self.F189 := F189;
      Self.F18C := F18C;
      Self.F190 := F190;
      Self.F194 := F194;
      Self.F198 := F198;
      Self.F19C := F19C;
      Self.F1A0 := F1A0;
      Self.F1A4 := F1A4;
      Self.F1A8 := F1A8;
      Self.F1AC.dep_00546A88(F1AC);
      Self.F1B4.dep_00858E88(F1B4);
      Self.F1B0 := F1B0;
      Self.F1B8 := F1B8;
      Self.F1C4 := F1C4;
      Self.F1C8 := F1C8;
      Self.F1CC := F1CC;
      Self.F1D0 := F1D0;
      Self.F1D4 := F1D4;
      Self.F1D8 := F1D8;
      Self.F1DC := F1DC;
    end;
end;
end.
