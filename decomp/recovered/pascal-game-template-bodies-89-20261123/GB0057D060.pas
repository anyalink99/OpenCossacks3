unit GB0057D060;
interface
type
TA = class(TObject)
  procedure w0; virtual; abstract;
  procedure w1; virtual; abstract;
  procedure w2; virtual; abstract;
  procedure w3; virtual; abstract;
  procedure w4; virtual; abstract;
  procedure w5; virtual; abstract;
  procedure w6; virtual; abstract;
  procedure w7; virtual; abstract;
  procedure w8; virtual; abstract;
  procedure w9; virtual; abstract;
  procedure w10; virtual; abstract;
  procedure w11; virtual; abstract;
  procedure w12; virtual; abstract;
  procedure w13; virtual; abstract;
  procedure w14; virtual; abstract;
  procedure w15; virtual; abstract;
  procedure w16; virtual; abstract;
  procedure w17; virtual; abstract;
  procedure w18; virtual; abstract;
  procedure w19; virtual; abstract;
  procedure w20; virtual; abstract;
  procedure w21; virtual; abstract;
  procedure w22; virtual; abstract;
  procedure w23; virtual; abstract;
  procedure w24; virtual; abstract;
  procedure w25; virtual; abstract;
  procedure w26; virtual; abstract;
  procedure w27; virtual; abstract;
  procedure w28; virtual; abstract;
  procedure w29; virtual; abstract;
  procedure w30; virtual; abstract;
  procedure V7C; virtual; abstract;
end;
TB = class(TObject)
  procedure dep_0057AFFC;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TB;
  F34: TA;
  Pad1: array[0..$3C-$38-1] of Byte;
  F3C: Byte;
  procedure sub_0057D060;
end;
implementation
procedure TB.dep_0057AFFC; begin end;
procedure TX.sub_0057D060;
begin
  if F3C = 1 then begin F34.V7C; Exit; end
  else if F3C = 2 then F30.dep_0057AFFC;
end;
end.
