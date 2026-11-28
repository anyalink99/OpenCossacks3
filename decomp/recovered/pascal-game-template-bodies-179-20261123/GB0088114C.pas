unit GB0088114C;
interface
type
TQ = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TQ;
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
  procedure V054; virtual; abstract;
  procedure V058; virtual; abstract;
  procedure V05C; virtual; abstract;
  procedure V060; virtual; abstract;
  procedure V064; virtual; abstract;
  procedure V068; virtual; abstract;
  procedure V06C; virtual; abstract;
  procedure V070; virtual; abstract;
  procedure V074; virtual; abstract;
  procedure V078; virtual; abstract;
  procedure V07C; virtual; abstract;
  procedure V080; virtual; abstract;
  procedure V084; virtual; abstract;
  procedure V088(P, Q: Integer); virtual; abstract;
  procedure M(P, Q: Integer);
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
procedure TX.M(P, Q: Integer);
begin
  if (F10 <> nil) and (F10.F44 = 0) then
    V088(P, Q);
end;
end.
