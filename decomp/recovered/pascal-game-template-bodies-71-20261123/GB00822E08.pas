//sym TC0081EDE0.V2
//keep ["TC0081EDE0"]
//binds {"GB00822E08.TP00822E08.V2": 5024536}
unit GB00822E08;
interface
type
TP00822E08 = class(TObject)
  procedure V0; virtual; procedure V1; virtual;
  procedure V2(Source: TObject); virtual;
end;
TC0081EDE0 = class(TP00822E08)
  Pad0: array[0..167] of Byte;
  FAC, FB0, FB4, FB8: Integer;
  Pad1: array[0..139] of Byte;
  F148, F149, F14A, F14B, F14C, F14D, F14E: Byte;
  Pad2: Byte;
  F150: Integer;
  F154: Integer;
  Pad3: array[0..7] of Byte;
  F160: Byte;
  Pad4: array[0..6] of Byte;
  F168, F16C, F170, F174, F178, F17C: Integer;
  F180: Double;
  Pad5: array[0..51] of Byte;
  F1BC: Integer;
  procedure dep_008214D8;
  procedure V2(Source: TObject); override;
end;
implementation
procedure TP00822E08.V0; begin end; procedure TP00822E08.V1; begin end;
procedure TP00822E08.V2(Source: TObject); begin end;
procedure TC0081EDE0.dep_008214D8; begin end;
procedure TC0081EDE0.V2(Source: TObject);
begin
  if Source is TC0081EDE0 then begin
    with TC0081EDE0(Source) do begin
      Self.FAC := FAC; Self.FB0 := FB0; Self.FB4 := FB4; Self.FB8 := FB8;
      Self.F148 := F148; Self.F149 := F149; Self.F14A := F14A; Self.F14B := F14B; Self.F14C := F14C;
      Self.F14D := Self.F14B; Self.F14E := Self.F14C;
      Self.F150 := F150; Self.F1BC := F1BC; Self.F154 := F154; Self.F160 := F160;
      Self.F168 := F168; Self.F16C := F16C; Self.F170 := F170; Self.F174 := F174;
      Self.F178 := F178; Self.F17C := F17C; Self.F180 := F180;
    end;
    dep_008214D8;
  end else
    inherited V2(Source);
end;
end.
