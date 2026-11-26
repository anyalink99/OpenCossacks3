unit GB008CEA24;
interface
type
TSt = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual;
  function V5: Integer; virtual;
end;
TM = class(TObject)
  Pad0: array[0..$218-5] of Byte;
  F218: TSt;
  procedure W00; virtual; procedure W01; virtual; procedure W02; virtual; procedure W03; virtual;
  procedure W04; virtual; procedure W05; virtual; procedure W06; virtual; procedure W07; virtual;
  procedure W08; virtual; procedure W09; virtual; procedure W10; virtual; procedure W11; virtual;
  procedure W12; virtual; procedure W13; virtual; procedure W14; virtual; procedure W15; virtual;
  procedure W16; virtual; procedure W17; virtual; procedure W18; virtual; procedure W19; virtual;
  procedure W20; virtual; procedure W21; virtual; procedure W22; virtual; procedure W23; virtual;
  procedure W24; virtual; procedure W25; virtual; procedure W26; virtual; procedure W27; virtual;
  procedure W28; virtual; procedure W29; virtual; procedure W30; virtual; procedure W31; virtual;
  procedure W32; virtual; procedure W33; virtual; procedure W34; virtual; procedure W35; virtual;
  procedure W36; virtual; procedure W37; virtual; procedure W38; virtual; procedure W39; virtual;
  procedure W40; virtual; procedure W41; virtual; procedure W42; virtual; procedure W43; virtual;
  procedure W44; virtual; procedure W45; virtual; procedure W46; virtual; procedure W47; virtual;
  procedure W48; virtual; procedure W49; virtual; procedure W50; virtual; procedure W51; virtual;
  procedure W52(I: Integer); virtual;
end;
TF = class(TObject)
  Pad0: array[0..$2F8-5] of Byte;
  F2F8: TM;
  procedure dep_008CED18(const S: AnsiString; var C: Integer);
end;
var
  dep_00905C18: TF;
  dep_00905C04: Boolean;
  dep_008FB890: Integer;
  dep_008FB898: Integer;
procedure dep_008CFE94(const S: AnsiString; C: Integer);
function sub_008CEA24(const S: AnsiString): AnsiString;
implementation
procedure TSt.V0; begin end; procedure TSt.V1; begin end; procedure TSt.V2; begin end; procedure TSt.V3; begin end; procedure TSt.V4; begin end;
function TSt.V5: Integer; begin Result := 0; end;
procedure TM.W00; begin end; procedure TM.W01; begin end; procedure TM.W02; begin end; procedure TM.W03; begin end;
procedure TM.W04; begin end; procedure TM.W05; begin end; procedure TM.W06; begin end; procedure TM.W07; begin end;
procedure TM.W08; begin end; procedure TM.W09; begin end; procedure TM.W10; begin end; procedure TM.W11; begin end;
procedure TM.W12; begin end; procedure TM.W13; begin end; procedure TM.W14; begin end; procedure TM.W15; begin end;
procedure TM.W16; begin end; procedure TM.W17; begin end; procedure TM.W18; begin end; procedure TM.W19; begin end;
procedure TM.W20; begin end; procedure TM.W21; begin end; procedure TM.W22; begin end; procedure TM.W23; begin end;
procedure TM.W24; begin end; procedure TM.W25; begin end; procedure TM.W26; begin end; procedure TM.W27; begin end;
procedure TM.W28; begin end; procedure TM.W29; begin end; procedure TM.W30; begin end; procedure TM.W31; begin end;
procedure TM.W32; begin end; procedure TM.W33; begin end; procedure TM.W34; begin end; procedure TM.W35; begin end;
procedure TM.W36; begin end; procedure TM.W37; begin end; procedure TM.W38; begin end; procedure TM.W39; begin end;
procedure TM.W40; begin end; procedure TM.W41; begin end; procedure TM.W42; begin end; procedure TM.W43; begin end;
procedure TM.W44; begin end; procedure TM.W45; begin end; procedure TM.W46; begin end; procedure TM.W47; begin end;
procedure TM.W48; begin end; procedure TM.W49; begin end; procedure TM.W50; begin end; procedure TM.W51; begin end;
procedure TM.W52(I: Integer); begin end;
procedure TF.dep_008CED18(const S: AnsiString; var C: Integer); begin end;
procedure dep_008CFE94(const S: AnsiString; C: Integer); begin end;
function sub_008CEA24(const S: AnsiString): AnsiString;
begin
  if dep_00905C18 <> nil then begin
    dep_00905C18.dep_008CED18(S, dep_008FB890);
    dep_00905C18.F2F8.W52(dep_00905C18.F2F8.F218.V5 - 1);
  end;
  if dep_00905C04 then
    dep_008CFE94(S, dep_008FB898);
  Result := S;
end;
end.
