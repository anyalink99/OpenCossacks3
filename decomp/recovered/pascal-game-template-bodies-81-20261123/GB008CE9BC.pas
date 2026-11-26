unit GB008CE9BC;
interface
type
TS = class(TObject)
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;  function Count: Integer; virtual; abstract;
end;
TM = class(TObject)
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
  procedure VBC; virtual; abstract;
  procedure VC0; virtual; abstract;
  procedure VC4; virtual; abstract;
  procedure VC8; virtual; abstract;
  procedure VCC; virtual; abstract;  procedure Vd0(I: Integer); virtual; abstract;
end;
TMM = class(TM)
  Pad: array[0..$218-4-1] of Byte;
  F218: TS;
end;
TR = record F0, F4: Integer; end;
TF = class(TObject)
  Pad: array[0..$2F8-4-1] of Byte;
  F2F8: TMM;
  procedure dep_008CED18(const S: AnsiString; const R: TR);
end;
var dep_00905C18: TF;
var dep_00905C04: Boolean;
var dep_008FB884: TR;
var dep_008FB88C: Integer;
procedure dep_008CFE94(const S: AnsiString; X: Integer);
function sub_008CE9BC(const S: AnsiString): AnsiString;
implementation
procedure TF.dep_008CED18(const S: AnsiString; const R: TR); begin end;
procedure dep_008CFE94(const S: AnsiString; X: Integer); begin end;
function sub_008CE9BC(const S: AnsiString): AnsiString;
begin
  if dep_00905C18 <> nil then
  begin
    dep_00905C18.dep_008CED18(S, dep_008FB884);
    dep_00905C18.F2F8.Vd0(dep_00905C18.F2F8.F218.Count - 1);
  end;
  if dep_00905C04 then
    dep_008CFE94(S, dep_008FB88C);
  Result := S;
end;
end.
