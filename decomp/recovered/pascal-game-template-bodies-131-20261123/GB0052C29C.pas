unit GB0052C29C;
interface
type
  TL = packed record
    D: array[0..24] of Byte;
  end;
  TD = packed object
    D: array[$D..$1A] of Byte;
    procedure dep_0051B4DC(V: Integer);
  end;
  TR = packed object
    K: Byte;
    F1: Byte;
    Pad0: array[2..$C] of Byte;
    FD: TD;
    F1B: Integer;
    Pad1: Byte;
    procedure dep_0051B584(AK: Byte);
  end;
  TK = class(TObject)
    function dep_0051F2C8: Boolean;
  end;
  TA = class(TObject)
    Pad0: array[0..$18-5] of Byte;
    F18: TK;
    Pad1: array[0..3] of Byte;
    F20: Integer;
    Pad2: array[0..$30-$24-1] of Byte;
    F30: Variant;
    function dep_0051F254: Boolean;
    function dep_0051F270: Boolean;
    function dep_0051F21C: Boolean;
    function dep_0051F4A8: Boolean;
  end;
  TM = class(TObject)
    function dep_0052260C(const S: AnsiString; var L: TL; const R: TR): Integer;
  end;
  TX = class(TObject)
    function dep_0052988C(P1: TObject; P2: TA; var L: TL; X, Y: Integer): Boolean;
    function dep_00529754(P1: TObject; P3: TA; var R: TR; X, Y: Integer): Boolean;
    function dep_00529208(var L: TL): Boolean;
    function sub_0052C29C(P1: TObject; P2: TA; P3: TA): Boolean;
  end;
procedure dep_005290BC(var L: TL);
function dep_00522100: TM;
implementation
procedure dep_005290BC(var L: TL); begin end;
procedure TR.dep_0051B584(AK: Byte); begin end;
procedure TD.dep_0051B4DC(V: Integer); begin end;
function dep_00522100: TM; begin Result := nil; end;
function TK.dep_0051F2C8: Boolean; begin Result := False; end;
function TA.dep_0051F254: Boolean; begin Result := False; end;
function TA.dep_0051F270: Boolean; begin Result := False; end;
function TA.dep_0051F21C: Boolean; begin Result := False; end;
function TA.dep_0051F4A8: Boolean; begin Result := False; end;
function TM.dep_0052260C(const S: AnsiString; var L: TL; const R: TR): Integer; begin Result := 0; end;
function TX.dep_0052988C(P1: TObject; P2: TA; var L: TL; X, Y: Integer): Boolean; begin Result := False; end;
function TX.dep_00529754(P1: TObject; P3: TA; var R: TR; X, Y: Integer): Boolean; begin Result := False; end;
function TX.dep_00529208(var L: TL): Boolean; begin Result := False; end;
function TX.sub_0052C29C(P1: TObject; P2: TA; P3: TA): Boolean;
var R: TR; L: TL; RA: Integer absolute R; LA: Integer absolute L;
begin
  Result := False;
  if not P2.dep_0051F254 then Exit;
  if not P3.dep_0051F270 then Exit;
  if not P3.F18.dep_0051F2C8 then Exit;
  if P3.dep_0051F21C and (P3.F30 = 0) then
  begin
    Result := True;
    Exit;
  end;
  dep_005290BC(L);
  if not dep_0052988C(P1, P2, L, 0, 0) then Exit;
  if P3.dep_0051F21C then
  begin
    if not P3.dep_0051F4A8 then Exit;
    if P3.F30 = 1 then
    begin
      R.dep_0051B584(0);
      R.F1B := dep_00522100.dep_0052260C('shl.1', L, R);
    end
    else
    begin
      if (P3.F20 < 0) or (P3.F20 > 255) then Exit;
      R.dep_0051B584(3);
      R.F1 := 1;
      R.FD.dep_0051B4DC(P3.F20);
      R.F1B := dep_00522100.dep_0052260C('shl.c8', L, R);
    end;
  end
  else
  begin
    if not dep_00529754(P1, P3, R, 1, 0) then Exit;
    R.dep_0051B584(0);
    R.F1B := dep_00522100.dep_0052260C('shl.cl', L, R);
  end;
  if not dep_00529208(L) then Exit;
  Result := True;
end;
end.
