unit GB005706AC;
interface
var dep_008F6F78: Boolean;
var dep_008F6F7C: Boolean;
var dep_008F6F80: Boolean;
var dep_008F6F84: Boolean;
var dep_008F6F88: Boolean;
function dep_0056F548(const S: AnsiString): Boolean;
function dep_0056FC20(const S: AnsiString): Boolean;
function dep_005700C4(const S: AnsiString): Boolean;
function dep_00570234(const S: AnsiString): Boolean;
function dep_00570324(const S: AnsiString): Boolean;
function sub_005706AC: Boolean;
implementation
function dep_0056F548(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0056FC20(const S: AnsiString): Boolean; begin Result := False; end;
function dep_005700C4(const S: AnsiString): Boolean; begin Result := False; end;
function dep_00570234(const S: AnsiString): Boolean; begin Result := False; end;
function dep_00570324(const S: AnsiString): Boolean; begin Result := False; end;
function sub_005706AC: Boolean;
begin
  Result := (not dep_008F6F78 or dep_0056F548('ogg.dll'))
    and (not dep_008F6F7C or dep_0056FC20('vorbis.dll'))
    and (not dep_008F6F80 or dep_005700C4('vcedit.dll'))
    and (not dep_008F6F84 or dep_00570234('vorbisenc.dll'))
    and (not dep_008F6F88 or dep_00570324('vorbisfile.dll'));
end;
end.
