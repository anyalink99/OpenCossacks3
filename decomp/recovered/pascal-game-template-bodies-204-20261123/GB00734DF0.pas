unit GB00734DF0;
interface
type
  TR = class(TObject)
    function dep_005B3E84(var Buf; Count: Integer): Boolean;
    procedure dep_005B4084(Pos: Integer);
  end;
  TL = class(TObject)
    procedure dep_0071749C;
  end;
  TX = class(TObject)
    Pad0: array[0..$70-5] of Byte;
    F70: TL;
    function dep_007359F0(R: TR): Boolean;
    function dep_007346D8(R: TR): Boolean;
    function dep_0073486C(R: TR): Boolean;
    function dep_00734B68(R: TR): Boolean;
    function dep_00734B94(R: TR): Boolean;
    function dep_00734BC0(R: TR): Boolean;
    function dep_00734450(R: TR): Boolean;
    function dep_00734594(R: TR): Boolean;
    function dep_00734778(R: TR): Boolean;
    function dep_00734BFC(R: TR): Boolean;
    function dep_007342F0(R: TR): Boolean;
    function dep_007352B0(R: TR): Boolean;
    function dep_0073503C(R: TR): Boolean;
    function sub_00734DF0(R: TR): Boolean;
  end;
procedure dep_008CE250(B: Boolean; const S: string);
function dep_008CECB0(const S: string): string;
implementation
function TR.dep_005B3E84(var Buf; Count: Integer): Boolean; begin Result := False; end;
procedure TR.dep_005B4084(Pos: Integer); begin end;
procedure TL.dep_0071749C; begin end;
function TX.dep_007359F0(R: TR): Boolean; begin Result := False; end;
function TX.dep_007346D8(R: TR): Boolean; begin Result := False; end;
function TX.dep_0073486C(R: TR): Boolean; begin Result := False; end;
function TX.dep_00734B68(R: TR): Boolean; begin Result := False; end;
function TX.dep_00734B94(R: TR): Boolean; begin Result := False; end;
function TX.dep_00734BC0(R: TR): Boolean; begin Result := False; end;
function TX.dep_00734450(R: TR): Boolean; begin Result := False; end;
function TX.dep_00734594(R: TR): Boolean; begin Result := False; end;
function TX.dep_00734778(R: TR): Boolean; begin Result := False; end;
function TX.dep_00734BFC(R: TR): Boolean; begin Result := False; end;
function TX.dep_007342F0(R: TR): Boolean; begin Result := False; end;
function TX.dep_007352B0(R: TR): Boolean; begin Result := False; end;
function TX.dep_0073503C(R: TR): Boolean; begin Result := False; end;
procedure dep_008CE250(B: Boolean; const S: string); begin end;
function dep_008CECB0(const S: string): string; begin end;
function TX.sub_00734DF0(R: TR): Boolean;
var
  Id: Byte;
begin
  Result := True;
  R.dep_005B4084(0);
  try
    while R.dep_005B3E84(Id, 1) do
    begin
      case Id of
        1: Result := dep_007346D8(R);
        2: Result := dep_0073486C(R);
        10: Result := dep_00734B68(R);
        11: Result := dep_00734B94(R);
        12: Result := dep_00734BC0(R);
        3: Result := dep_00734450(R);
        4: Result := dep_00734594(R);
        5: Result := dep_00734778(R);
        6: Result := dep_00734BFC(R);
        7: Result := dep_007342F0(R);
        8: Result := dep_007352B0(R);
        9: Result := dep_0073503C(R);
        0: Result := dep_007359F0(R);
      else
        Result := False;
        dep_008CE250(False, 'Invalid action id');
      end;
      dep_008CE250(Result, 'Invalid action format');
      if not Result then Exit;
    end;
  except
    dep_008CECB0('OnException: ActionExecutePackage');
    F70.dep_0071749C;
    Result := False;
    Exit;
  end;
end;
end.
