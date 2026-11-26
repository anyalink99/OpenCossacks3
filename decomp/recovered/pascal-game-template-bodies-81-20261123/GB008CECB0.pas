unit GB008CECB0;
//SYM sub_008CECB0
interface
type
TR8 = record A, B: Integer; end;
TF = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  function V5: Integer; virtual; abstract;
end;
TM = class(TObject)
  Pad0: array[0..$218-5] of Byte;
  F218: TF;
  procedure W0; virtual; abstract;
  procedure W1; virtual; abstract;
  procedure W2; virtual; abstract;
  procedure W3; virtual; abstract;
  procedure W4; virtual; abstract;
  procedure W5; virtual; abstract;
  procedure W6; virtual; abstract;
  procedure W7; virtual; abstract;
  procedure W8; virtual; abstract;
  procedure W9; virtual; abstract;
  procedure W10; virtual; abstract;
  procedure W11; virtual; abstract;
  procedure W12; virtual; abstract;
  procedure W13; virtual; abstract;
  procedure W14; virtual; abstract;
  procedure W15; virtual; abstract;
  procedure W16; virtual; abstract;
  procedure W17; virtual; abstract;
  procedure W18; virtual; abstract;
  procedure W19; virtual; abstract;
  procedure W20; virtual; abstract;
  procedure W21; virtual; abstract;
  procedure W22; virtual; abstract;
  procedure W23; virtual; abstract;
  procedure W24; virtual; abstract;
  procedure W25; virtual; abstract;
  procedure W26; virtual; abstract;
  procedure W27; virtual; abstract;
  procedure W28; virtual; abstract;
  procedure W29; virtual; abstract;
  procedure W30; virtual; abstract;
  procedure W31; virtual; abstract;
  procedure W32; virtual; abstract;
  procedure W33; virtual; abstract;
  procedure W34; virtual; abstract;
  procedure W35; virtual; abstract;
  procedure W36; virtual; abstract;
  procedure W37; virtual; abstract;
  procedure W38; virtual; abstract;
  procedure W39; virtual; abstract;
  procedure W40; virtual; abstract;
  procedure W41; virtual; abstract;
  procedure W42; virtual; abstract;
  procedure W43; virtual; abstract;
  procedure W44; virtual; abstract;
  procedure W45; virtual; abstract;
  procedure W46; virtual; abstract;
  procedure W47; virtual; abstract;
  procedure W48; virtual; abstract;
  procedure W49; virtual; abstract;
  procedure W50; virtual; abstract;
  procedure W51; virtual; abstract;
  procedure W52(I: Integer); virtual; abstract;
end;
TG = class(TObject)
  Pad0: array[0..$2F8-5] of Byte;
  F2F8: TM;
  procedure dep_008CED18(const S: AnsiString; const C: TR8);
end;
var
  dep_00905C18: TG;
  dep_00905C04: Boolean;
  dep_008FB848: TR8;
  dep_008FB850: Integer;
procedure dep_008CFE94(const S: AnsiString; X: Integer);
function sub_008CECB0(const S: AnsiString): AnsiString;
implementation
procedure TG.dep_008CED18(const S: AnsiString; const C: TR8); begin end;
procedure dep_008CFE94(const S: AnsiString; X: Integer); begin end;
function sub_008CECB0(const S: AnsiString): AnsiString;
var M: TM;
begin
  if dep_00905C18 <> nil then begin
    dep_00905C18.dep_008CED18(S, dep_008FB848);
    M := dep_00905C18.F2F8;
    M.W52(M.F218.V5 - 1);
  end;
  if dep_00905C04 then
    dep_008CFE94(S, dep_008FB850);
  Result := S;
end;
end.
