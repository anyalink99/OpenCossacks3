unit GB005292CC;
interface
type
  TD = packed object
    D: array[0..3] of Byte;
    procedure dep_0051B4DC(V: Integer);
  end;
  TL = packed object
    K: Byte;
    F1: Byte;
    Pad0: array[2..3] of Byte;
    F4: Byte;
    F5: Byte;
    Pad1: array[6..8] of Byte;
    FD9: TD;
    FDD: TD;
    Pad2: array[$11..$18] of Byte;
    procedure dep_0051B584(AK: Byte);
  end;
  PTL = ^TL;
  TR = packed object(TL)
    Pad3: array[$19..$1A] of Byte;
    F1B: Integer;
    Pad4: Byte;
  end;
  TK = class(TObject)
    function dep_0051F34C: Boolean;
  end;
  TA = class(TObject)
    Pad0: array[0..$18-5] of Byte;
    F18: TK;
    Pad2: array[0..$30-$1C-1] of Byte;
    F30: Variant;
    function dep_0051F254: Boolean;
    function dep_0051F21C: Boolean;
    function dep_00520808: Integer;
  end;
  TM = class(TObject)
    function dep_0052260C(const S: AnsiString; var L: TL; const R: TR): Integer;
  end;
  TX = class(TObject)
    function dep_0052988C(P1: TObject; P2: TA; var L: TL; X: Byte; Y: Integer): Boolean;
    function dep_00529754(P1: TObject; P2: TA; var R: TR; X: Byte; Y: Integer): Boolean;
    function dep_00529208(var L: TL): Boolean;
    function dep_00529718(P2: TA): Byte;
    function sub_005292CC(P1: TObject; P2: TA; B: Byte; P3: PTL): Boolean;
  end;
procedure dep_005290BC(var L: TL);
function dep_00522100: TM;
implementation
procedure dep_005290BC(var L: TL); begin end;
function dep_00522100: TM; begin Result := nil; end;
procedure TD.dep_0051B4DC(V: Integer); begin end;
procedure TL.dep_0051B584(AK: Byte); begin end;
function TK.dep_0051F34C: Boolean; begin Result := False; end;
function TA.dep_0051F254: Boolean; begin Result := False; end;
function TA.dep_0051F21C: Boolean; begin Result := False; end;
function TA.dep_00520808: Integer; begin Result := 0; end;
function TM.dep_0052260C(const S: AnsiString; var L: TL; const R: TR): Integer; begin Result := 0; end;
function TX.dep_0052988C(P1: TObject; P2: TA; var L: TL; X: Byte; Y: Integer): Boolean; begin Result := False; end;
function TX.dep_00529754(P1: TObject; P2: TA; var R: TR; X: Byte; Y: Integer): Boolean; begin Result := False; end;
function TX.dep_00529208(var L: TL): Boolean; begin Result := False; end;
function TX.dep_00529718(P2: TA): Byte; begin Result := 0; end;
function TX.sub_005292CC(P1: TObject; P2: TA; B: Byte; P3: PTL): Boolean;
var R: TR; L: TL; RA: Integer absolute R; LA: Integer absolute L;
begin
  Result := False;
  if (P1 = nil) or (P2 = nil) then Exit;
  dep_005290BC(L);
  if P3 = nil then
  begin
    if P2.dep_0051F21C then
    begin
      with TA(Pointer(P2)) do
      if F30 = 1 then
      begin
        R.F1B := dep_00522100.dep_0052260C('f.load.1', L, R);
        if not dep_00529208(L) then Exit;
      end
      else if P2.F30 = 0 then
      begin
        R.F1B := dep_00522100.dep_0052260C('f.load.0', L, R);
        if not dep_00529208(L) then Exit;
      end
      else
      begin
        if P2.F18.dep_0051F34C then
        begin
          L.dep_0051B584(2);
          L.F1 := 3;
          L.FD9.dep_0051B4DC(dep_00520808);
          R.F1B := dep_00522100.dep_0052260C('f.load.f', L, R);
        end
        else
        begin
          L.dep_0051B584(2);
          L.F1 := 3;
          L.FD9.dep_0051B4DC(dep_00520808);
          R.F1B := dep_00522100.dep_0052260C('f.load.i', L, R);
        end;
        if not dep_00529208(L) then Exit;
      end;
      Result := True;
      Exit;
    end;
    if not P2.dep_0051F254 then Exit;
    if dep_00529718(P2) = 1 then
    begin
      if not dep_00529754(P1, P2, R, B, 3) then Exit;
      L.dep_0051B584(2);
      L.F4 := 1;
      L.F5 := 4;
      L.FD9.dep_0051B4DC(-4);
      L.F1 := 3;
      R.F1B := dep_00522100.dep_0052260C('mov.u', L, R);
      if not dep_00529208(L) then Exit;
      R.dep_0051B584(0);
      R.F1B := dep_00522100.dep_0052260C('f.load.i', L, R);
      if not dep_00529208(L) then Exit;
    end
    else
    begin
      if not dep_0052988C(P1, P2, L, B, 0) then Exit;
      if P2.F18.dep_0051F34C then
        R.F1B := dep_00522100.dep_0052260C('f.load.f', L, R)
      else
        R.F1B := dep_00522100.dep_0052260C('f.load.i', L, R);
      if not dep_00529208(L) then Exit;
    end;
    Result := True;
    Exit;
  end;
  if P2.dep_0051F21C then
  begin
    P3^.dep_0051B584(2);
    P3^.F1 := 3;
    P3^.FD9.dep_0051B4DC(P2.dep_00520808);
    Result := True;
    Exit;
  end;
  if not P2.dep_0051F254 then Exit;
  if dep_00529718(P2) = 1 then
  begin
    if not dep_00529754(P1, P2, R, B, 3) then Exit;
    L.dep_0051B584(2);
    L.F4 := 1;
    L.F5 := 4;
    L.FD9.dep_0051B4DC(-4);
    L.F1 := 3;
    R.F1B := dep_00522100.dep_0052260C('mov.u', L, R);
    if not dep_00529208(L) then Exit;
    P3^ := L;
  end
  else
    if not dep_0052988C(P1, P2, P3^, B, 0) then Exit;
  Result := True;
end;
end.
