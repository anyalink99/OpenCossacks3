unit GB004F7544p20;
interface
type
TQ = class(TObject)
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
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C; virtual; abstract;
  procedure V010; virtual; abstract;
  procedure V014; virtual; abstract;
  procedure V018; virtual; abstract;
  procedure V01C; virtual; abstract;
  procedure V020; virtual; abstract;
  procedure V024; virtual; abstract;
  procedure V028; virtual; abstract;
  procedure V02C; virtual; abstract;
  procedure V030; virtual; abstract;
  procedure V034; virtual; abstract;
  procedure V038; virtual; abstract;
  procedure V03C; virtual; abstract;
  procedure V040; virtual; abstract;
  procedure V044; virtual; abstract;
  procedure V048; virtual; abstract;
  procedure V04C; virtual; abstract;
  procedure V050; virtual; abstract;
  procedure V054(P: Integer); virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  F: TQ;
  procedure sub_004F7544(P: Integer);
end;
implementation
procedure TQ.S00; begin end;
procedure TQ.S01; begin end;
procedure TQ.S02; begin end;
procedure TQ.S03; begin end;
procedure TQ.S04; begin end;
procedure TQ.S05; begin end;
procedure TQ.S06; begin end;
procedure TQ.S07; begin end;
procedure TQ.S08; begin end;
procedure TQ.S09; begin end;
procedure TQ.S10; begin end;
procedure TQ.S11; begin end;
procedure TQ.S12; begin end;
procedure TQ.S13; begin end;
procedure TQ.S14; begin end;
procedure TQ.S15; begin end;
procedure TQ.S16; begin end;
procedure TQ.S17; begin end;
procedure TQ.S18; begin end;
procedure TQ.S19; begin end;
procedure TX.sub_004F7544(P: Integer);
begin
  F.V054(P);
end;
end.
