unit GB00552380;
interface
type
TV = class(TObject)
  procedure dep_004FAE10(A, V: Integer);
end;
{$A1}
TX = class(TObject)
  Pad: array[0..$E4-4-1] of Byte;
  FE4: Integer;
  FE8: Integer;
  FEC: Boolean;
  Pad2: array[0..2] of Byte;
  FF0: Integer;
  Pad3: array[0..$14C-$F4-1] of Byte;
  F14C: Integer;
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure V54; virtual; abstract;
  procedure V58; virtual; abstract;
  procedure V5C; virtual; abstract;
  procedure V60; virtual; abstract;
  procedure V64; virtual; abstract;
  procedure V68; virtual; abstract;
  procedure V6C; virtual; abstract;
  procedure V70; virtual; abstract;
  procedure V74; virtual; abstract;
  procedure V78; virtual; abstract;
  procedure V7C; virtual; abstract;
  procedure V80; virtual; abstract;
  procedure V84; virtual; abstract;
  procedure V88; virtual; abstract;
  procedure V8C; virtual; abstract;
  procedure V90; virtual; abstract;
  procedure V94; virtual; abstract;
  procedure V98; virtual; abstract;
  procedure V9C; virtual; abstract;
  procedure VA0; virtual; abstract;
  procedure VA4; virtual; abstract;
  procedure VA8; virtual; abstract;
  procedure VAC; virtual; abstract;
  procedure VB0; virtual; abstract;
  procedure VB4; virtual; abstract;
  procedure VB8; virtual; abstract;
  function VBC: TV; virtual; abstract;
  procedure sub_00552380(A: Integer);
end;
{$A8}
implementation
procedure TV.dep_004FAE10(A, V: Integer); begin end;
procedure TX.sub_00552380(A: Integer);
var N, K, T, U, V: Integer;
begin
  if not FEC then
  begin
    N := F14C;
    if N = 1 then
      V := FF0
    else
    begin
      K := N - 1;
      T := (K * 1 + FE4) div N;
      U := (FE8 - K) div N;
      V := FF0 div N;
      if V > U then
        V := U
      else if V < T then
        V := T;
    end;
  end
  else
    V := 0;
  VBC.dep_004FAE10(A * 1, V);
end;
end.
