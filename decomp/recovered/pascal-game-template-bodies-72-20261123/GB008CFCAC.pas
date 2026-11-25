unit GB008CFCAC;
{$G+}
{$I-}
interface
uses GC008CFCAC;
var
  dep_00905A38: TextFile;
  dep_00905C05: Boolean;
  dep_00905C08: Integer;
  dep_00905C0C: Boolean;
  dep_00905C10: AnsiString;
function dep_0040D0A4(const S: AnsiString): AnsiString;
function dep_00411B58(const S: AnsiString): AnsiString;
function dep_00891EE0: AnsiString;
function dep_004C322C(const S: AnsiString): Boolean;
function dep_0040F008: TDateTime;
function dep_0040FC98(const Fmt: AnsiString; DT: TDateTime): AnsiString;
procedure sub_008CFCAC;
implementation
function dep_0040D0A4(const S: AnsiString): AnsiString; begin end;
function dep_00411B58(const S: AnsiString): AnsiString; begin end;
function dep_00891EE0: AnsiString; begin end;
function dep_004C322C(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0040F008: TDateTime; begin Result := 0; end;
function dep_0040FC98(const Fmt: AnsiString; DT: TDateTime): AnsiString; begin end;
procedure sub_008CFCAC;
var S1, S2, S3: AnsiString;
begin
  if not dep_00905C05 then
  begin
    if dep_00905C0C then
      S1 := dep_00411B58(dep_0040D0A4(dep_00900034.dep_0047CF44)) + '\' + 'log' + '\'
    else
      S1 := dep_00891EE0 + 'log' + '\';
    dep_004C322C(S1);
    if dep_00905C10 = '' then
      S3 := dep_0040FC98('yy.mm.dd.hh.nn.ss', dep_0040F008) + '.log'
    else
      S3 := dep_00905C10 + '_' + dep_0040FC98('yymmdd_hhnnss', dep_0040F008) + '.log';
    S2 := S1 + S3;
    AssignFile(dep_00905A38, S2);
    Append(dep_00905A38);
    if IOResult <> 0 then
      Rewrite(dep_00905A38);
    dep_00905C05 := True;
    dep_00905C08 := 0;
  end;
end;
end.
