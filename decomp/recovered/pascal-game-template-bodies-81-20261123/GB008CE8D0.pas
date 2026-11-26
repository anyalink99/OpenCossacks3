unit GB008CE8D0;
interface
type
TR8 = record A, B: Integer; end;
TRec = record S: AnsiString; C: TR8; end;
TS = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  function V14: Integer; virtual; abstract;
end;
TM = class(TObject)
  Pad0: array[0..$218-5] of Byte;
  F218: TS;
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
  procedure w31; virtual; abstract;
  procedure w32; virtual; abstract;
  procedure w33; virtual; abstract;
  procedure w34; virtual; abstract;
  procedure w35; virtual; abstract;
  procedure w36; virtual; abstract;
  procedure w37; virtual; abstract;
  procedure w38; virtual; abstract;
  procedure w39; virtual; abstract;
  procedure w40; virtual; abstract;
  procedure w41; virtual; abstract;
  procedure w42; virtual; abstract;
  procedure w43; virtual; abstract;
  procedure w44; virtual; abstract;
  procedure w45; virtual; abstract;
  procedure w46; virtual; abstract;
  procedure w47; virtual; abstract;
  procedure w48; virtual; abstract;
  procedure w49; virtual; abstract;
  procedure w50; virtual; abstract;
  procedure w51; virtual; abstract;
  procedure VD0(I: Integer); virtual; abstract;
end;
TG = class(TObject)
  Pad0: array[0..$2F8-5] of Byte;
  F2F8: TM;
  procedure dep_008CED18(const S: AnsiString; const C: TR8);
end;
var
  dep_00905C18: TG;
  dep_00905C04: Boolean;
  dep_008FB854: TR8;
  dep_008FB85C: AnsiString;
procedure dep_008CFE94(const S, T: AnsiString);
function sub_008CE8D0(const S: AnsiString): AnsiString;
implementation
procedure TG.dep_008CED18(const S: AnsiString; const C: TR8); begin end;
procedure dep_008CFE94(const S, T: AnsiString); begin end;
function sub_008CE8D0(const S: AnsiString): AnsiString;
begin
  if dep_00905C18 <> nil then begin
    dep_00905C18.dep_008CED18(S, dep_008FB854);
    with dep_00905C18.F2F8 do VD0(F218.V14 - 1);
  end;
  if dep_00905C04 then
    dep_008CFE94(S, dep_008FB85C);
  Result := S;
end;
end.
