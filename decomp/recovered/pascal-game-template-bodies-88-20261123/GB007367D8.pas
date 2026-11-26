unit GB007367D8;
interface
type
TQ = class(TObject)
  procedure dep_007182AC;
end;
TX = class(TObject)
  Pad: array[0..$70-4-1] of Byte;
  F70: TQ;
  procedure V00; virtual; procedure V01; virtual; procedure V02; virtual; procedure V03; virtual;
  procedure V04; virtual; procedure V05; virtual; procedure V06; virtual; procedure V07; virtual;
  procedure V08; virtual; procedure V09; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual;
  function GetN: AnsiString; virtual;
  procedure dep_005B6320;
  procedure sub_007367D8;
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
procedure TQ.dep_007182AC; begin end;
procedure TX.V00; begin end; procedure TX.V01; begin end; procedure TX.V02; begin end; procedure TX.V03; begin end;
procedure TX.V04; begin end; procedure TX.V05; begin end; procedure TX.V06; begin end; procedure TX.V07; begin end;
procedure TX.V08; begin end; procedure TX.V09; begin end; procedure TX.V10; begin end; procedure TX.V11; begin end;
procedure TX.V12; begin end;
function TX.GetN: AnsiString; begin end;
procedure TX.dep_005B6320; begin end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
procedure TX.sub_007367D8;

begin
  dep_005B6320;
  F70.dep_007182AC;
  dep_008CECB0(dep_0040DDF8('RecordManager: PublicSrvSendChecksum(%s)', [GetN]));

end;
end.
