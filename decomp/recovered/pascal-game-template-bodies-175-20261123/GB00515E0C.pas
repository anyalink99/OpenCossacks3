unit GB00515E0C;
interface
type
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Boolean;
  procedure S00;
  procedure S01;
  procedure S02;
  procedure S03;
  procedure S04;
  procedure S05;
  procedure S06;
  procedure S07;
  procedure S08;
  procedure S09;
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
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure sub_00515E0C(Value: Boolean);
end;
implementation
procedure TX.S00; begin end;
procedure TX.S01; begin end;
procedure TX.S02; begin end;
procedure TX.S03; begin end;
procedure TX.S04; begin end;
procedure TX.S05; begin end;
procedure TX.S06; begin end;
procedure TX.S07; begin end;
procedure TX.S08; begin end;
procedure TX.S09; begin end;
procedure TX.S10; begin end;
procedure TX.S11; begin end;
procedure TX.S12; begin end;
procedure TX.S13; begin end;
procedure TX.S14; begin end;
procedure TX.S15; begin end;
procedure TX.S16; begin end;
procedure TX.S17; begin end;
procedure TX.S18; begin end;
procedure TX.S19; begin end;
procedure TX.S20; begin end;
procedure TX.S21; begin end;
procedure TX.S22; begin end;
procedure TX.S23; begin end;
procedure TX.S24; begin end;
procedure TX.S25; begin end;
procedure TX.S26; begin end;
procedure TX.S27; begin end;
procedure TX.S28; begin end;
procedure TX.S29; begin end;

procedure TX.sub_00515E0C(Value: Boolean);
begin
  if Value <> F40 then begin
    F40 := Value;
    V20;
  end;
end;
end.
