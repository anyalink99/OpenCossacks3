unit GB00543224;
interface
type TM004E64FC = class(TObject) class procedure dep_004E64FC(const P0: AnsiString; const P1: AnsiString; P2: TClass); end; TM004E64FCC = class of TM004E64FC;
var dep_00542A60: TClass;
var dep_004E62A8: TM004E64FCC;
procedure sub_00543224;
implementation
class procedure TM004E64FC.dep_004E64FC(const P0: AnsiString; const P1: AnsiString; P2: TClass);
begin end;
procedure sub_00543224;
begin end;
initialization
  dep_004E62A8.dep_004E64FC('tga', 'Targa', dep_00542A60);
end.
