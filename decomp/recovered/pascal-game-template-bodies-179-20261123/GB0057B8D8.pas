unit GB0057B8D8;
interface
type TOSWFullScreenViewer = class(TObject)
  Pad: array[0..$E0-5] of Byte;
  FStayOnTop: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure S0;
  procedure S1;
  procedure S2;
  procedure S3;
  procedure S4;
  procedure S5;
  procedure S6;
  procedure S7;
  procedure S8;
  procedure S9;
  procedure S10;
  procedure S11;
  procedure S12;
  procedure S13;
  procedure S14;
  procedure S15;
  procedure S16;
  procedure S17;
  procedure S18;
  procedure S19;
  procedure S20;
  procedure S21;
  procedure S22;
  procedure S23;
  procedure S24;
  procedure S25;
  procedure S26;
  procedure S27;
  procedure S28;
  procedure S29;
  procedure Changed(Sender: TObject); virtual;
  procedure SetStayOnTop(Value: Boolean);
end;
implementation
procedure TOSWFullScreenViewer.V0; begin end; procedure TOSWFullScreenViewer.V1; begin end; procedure TOSWFullScreenViewer.V2; begin end; procedure TOSWFullScreenViewer.V3; begin end; procedure TOSWFullScreenViewer.V4; begin end; procedure TOSWFullScreenViewer.V5; begin end; procedure TOSWFullScreenViewer.V6; begin end; procedure TOSWFullScreenViewer.V7; begin end; procedure TOSWFullScreenViewer.V8; begin end; procedure TOSWFullScreenViewer.V9; begin end; procedure TOSWFullScreenViewer.V10; begin end; procedure TOSWFullScreenViewer.V11; begin end; procedure TOSWFullScreenViewer.V12; begin end; procedure TOSWFullScreenViewer.V13; begin end;
procedure TOSWFullScreenViewer.S0; begin end; procedure TOSWFullScreenViewer.S1; begin end; procedure TOSWFullScreenViewer.S2; begin end; procedure TOSWFullScreenViewer.S3; begin end; procedure TOSWFullScreenViewer.S4; begin end; procedure TOSWFullScreenViewer.S5; begin end; procedure TOSWFullScreenViewer.S6; begin end; procedure TOSWFullScreenViewer.S7; begin end; procedure TOSWFullScreenViewer.S8; begin end; procedure TOSWFullScreenViewer.S9; begin end; procedure TOSWFullScreenViewer.S10; begin end; procedure TOSWFullScreenViewer.S11; begin end; procedure TOSWFullScreenViewer.S12; begin end; procedure TOSWFullScreenViewer.S13; begin end; procedure TOSWFullScreenViewer.S14; begin end; procedure TOSWFullScreenViewer.S15; begin end; procedure TOSWFullScreenViewer.S16; begin end; procedure TOSWFullScreenViewer.S17; begin end; procedure TOSWFullScreenViewer.S18; begin end; procedure
  TOSWFullScreenViewer.S19; begin end; procedure TOSWFullScreenViewer.S20; begin end; procedure TOSWFullScreenViewer.S21; begin end; procedure TOSWFullScreenViewer.S22; begin end; procedure TOSWFullScreenViewer.S23; begin end; procedure TOSWFullScreenViewer.S24; begin end; procedure TOSWFullScreenViewer.S25; begin end; procedure TOSWFullScreenViewer.S26; begin end; procedure TOSWFullScreenViewer.S27; begin end; procedure TOSWFullScreenViewer.S28; begin end; procedure TOSWFullScreenViewer.S29; begin end;
procedure TOSWFullScreenViewer.Changed(Sender: TObject); begin end;
procedure TOSWFullScreenViewer.SetStayOnTop(Value: Boolean);
begin
  if FStayOnTop <> Value then
  begin
    FStayOnTop := Value;
    Changed(Self);
  end;
end;
end.