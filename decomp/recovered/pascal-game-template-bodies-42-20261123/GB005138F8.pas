unit GB005138F8;
interface
var dep_00512BE0: TClass;
var dep_00512CEC: TClass;
var dep_00512DF8: TClass;
procedure dep_00512FA4(const P0: AnsiString; const P1: AnsiString; P2: TClass);
procedure sub_005138F8;
implementation
procedure dep_00512FA4(const P0: AnsiString; const P1: AnsiString; P2: TClass);
begin end;
procedure sub_005138F8;
begin end;
initialization
  dep_00512FA4('wav', 'Windows WAV files', dep_00512BE0);
  dep_00512FA4('mp3', 'MPEG Layer3 files', dep_00512CEC);
  dep_00512FA4('ogg', 'Vorbis OGG files', dep_00512DF8);
end.
