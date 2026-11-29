unit GB0057119C;
interface
uses GC0057119C;
type
TS = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Boolean;
  Pad1: array[0..$84-$41-1] of Byte;
  F84: Boolean;
  F85: Boolean;
  F86: Boolean;
  F87: Boolean;
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  function sub_0057119C: Boolean;
end;
function dep_0056E2D4(const S: AnsiString): Boolean;
procedure dep_0056F480(A: Integer; var L: Integer; C: Integer);
procedure dep_00570C78;
procedure dep_0056EE64;
function dep_00570C0C: Boolean;
function dep_005707AC: Boolean;
function dep_005706AC: Boolean;
implementation
procedure TS.V00; begin end;
procedure TS.V01; begin end;
procedure TS.V02; begin end;
procedure TS.V03; begin end;
procedure TS.V04; begin end;
procedure TS.V05; begin end;
procedure TS.V06; begin end;
procedure TS.V07; begin end;
procedure TS.V08; begin end;
function dep_0056E2D4(const S: AnsiString): Boolean; begin Result := False; end;
procedure dep_0056F480(A: Integer; var L: Integer; C: Integer); begin end;
procedure dep_00570C78; begin end;
procedure dep_0056EE64; begin end;
function dep_00570C0C: Boolean; begin Result := False; end;
function dep_005707AC: Boolean; begin Result := False; end;
function dep_005706AC: Boolean; begin Result := False; end;
function TS.sub_0057119C: Boolean;
var
  L: Integer;
begin
  try
    Result := False;
    F84 := False;
    if not dep_0056E2D4('openal32.dll') then Exit;
    L := 0;
    dep_0056F480(0, L, 0);
    dep_00570C78;
    dep_00903578($D001);
    dep_00570C78;
    dep_0056EE64;
    F85 := dep_009034A8('AL_EXT_vorbis');
    F87 := dep_009034A8('EAX2.0');
    F84 := True;
    V06;
    V07;
    if F40 then V08;
    if dep_00570C0C and not dep_005707AC then
      F86 := dep_005706AC
    else
      F86 := dep_005707AC;
    Result := True;
  except
    Result := False;
    F84 := False;
  end;
end;
end.
