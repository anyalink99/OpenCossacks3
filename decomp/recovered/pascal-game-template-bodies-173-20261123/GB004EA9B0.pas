unit GB004EA9B0;
interface
type
  TE = class(TObject) end;
  TDE = class(TE) constructor dep_00410E10(const Msg: AnsiString; const Args: array of const); end;
  TDEC = class of TDE;
  TY = class(TObject)
    procedure dep_00434E90(V: Integer);
  end;
  TC004E62A8 = class(TObject)
    class procedure dep_004E659C(const S: string; X: TY; Y: Integer);
  end;
  TCb = procedure(Sender: TObject; var S: string) of object;
  TX = class(TObject)
    FPad: array[0..6] of Integer;
    FOnLoad: TCb;
    function dep_004EA8F4: TY;
    procedure M(const AFileName: string);
  end;
var
  dep_008FCBE8: Pointer;
  dep_004E91E4: TDEC;
function dep_00407AE0(R: Pointer): AnsiString;
function dep_004C3618(const S: string): Boolean;
implementation
constructor TDE.dep_00410E10(const Msg: AnsiString; const Args: array of const); begin end;
function dep_00407AE0(R: Pointer): AnsiString; begin end;
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
procedure TY.dep_00434E90(V: Integer); begin end;
class procedure TC004E62A8.dep_004E659C(const S: string; X: TY; Y: Integer); begin end;
function TX.dep_004EA8F4: TY; begin Result := nil; end;
procedure TX.M(const AFileName: string);
var
  FileName: string;
begin
  FileName := AFileName;
  if Assigned(FOnLoad) then FOnLoad(Self, FileName);
  if dep_004C3618(FileName) then
    TC004E62A8.dep_004E659C(FileName, dep_004EA8F4, 0)
  else
  begin
    dep_004EA8F4.dep_00434E90(0);
    raise dep_004E91E4.dep_00410E10(dep_00407AE0(dep_008FCBE8), [AFileName]);
  end;
end;
end.