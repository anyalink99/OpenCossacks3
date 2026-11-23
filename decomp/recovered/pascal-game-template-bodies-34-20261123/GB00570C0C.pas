unit GB00570C0C;
interface
type
TV00570C0C = class(TObject) function sub_00570C0C: Boolean; end;
function dep_0040CEB0(const P0: AnsiString): Boolean;
implementation
function dep_0040CEB0(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00570C0C.sub_00570C0C: Boolean;
begin
  if (not dep_0040CEB0('ogg.dll')) or (not dep_0040CEB0('vorbis.dll')) or (not dep_0040CEB0('vorbisfile.dll')) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
