unit GB0052A980;
interface
{$A-}
type
TBase = object B0, B1, B2, B3: Byte;
  procedure dep_0051B584(B: Byte); end;
TPH = object F: Pointer;
  procedure dep_0051B4DC(P: Pointer);
  function dep_0051B4EC: Integer; end;
TA = object(TBase) B4, B5: Byte; Pad6: array[6..8] of Byte; P9: TPH; PadD: array[$D..$18] of Byte; end;
TSub = object(TBase) Pad: array[4..$1A] of Byte; end;
TCmd = packed record A: TA; B: TSub; Code: Integer; B38: Byte; end;
TT = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: Integer; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  function V10(X: TT): Boolean; virtual;
  function dep_0051F34C: Boolean;
  function dep_0051F36C: Boolean;
end;
TV = class(TObject)
  Pad0: array[4..$B] of Byte;
  FC: Integer;
  Pad1: array[$10..$17] of Byte;
  F18: TT;
  function dep_0051F270: Boolean;
  function dep_0051F254: Boolean;
  function dep_0051F4A8: Boolean;
  function dep_0051F21C: Boolean;
end;
TX = class(TObject)
  function dep_00529208(var R: TCmd): Boolean;
  function dep_00529718(A: TObject): Byte;
  function dep_00529754(P: Pointer; A: TV; var O; N1, N2: Integer): Boolean;
  function dep_0052988C(P: Pointer; A: TV; var O; N1, N2: Integer): Boolean;
  function dep_00529294(A: TV; var R: TCmd; N: Integer): Boolean;
  function sub_0052A980(P1: Pointer; P2: TV; Q: TT; Flag: Boolean): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100(var X: TSub): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer;
implementation
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure TPH.dep_0051B4DC(P: Pointer); begin end;
function TPH.dep_0051B4EC: Integer; begin Result := 0; end;
procedure TT.V0; begin end;
procedure TT.V1; begin end;
function TT.V2: Integer; begin Result := 0; end;
procedure TT.V3; begin end;
procedure TT.V4; begin end;
procedure TT.V5; begin end;
procedure TT.V6; begin end;
procedure TT.V7; begin end;
procedure TT.V8; begin end;
procedure TT.V9; begin end;
function TT.V10(X: TT): Boolean; begin Result := False; end;
function TT.dep_0051F34C: Boolean; begin Result := False; end;
function TT.dep_0051F36C: Boolean; begin Result := False; end;
function TV.dep_0051F270: Boolean; begin Result := False; end;
function TV.dep_0051F254: Boolean; begin Result := False; end;
function TV.dep_0051F4A8: Boolean; begin Result := False; end;
function TV.dep_0051F21C: Boolean; begin Result := False; end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
function TX.dep_00529718(A: TObject): Byte; begin Result := 0; end;
function TX.dep_00529754(P: Pointer; A: TV; var O; N1, N2: Integer): Boolean; begin Result := False; end;
function TX.dep_0052988C(P: Pointer; A: TV; var O; N1, N2: Integer): Boolean; begin Result := False; end;
function TX.dep_00529294(A: TV; var R: TCmd; N: Integer): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100(var X: TSub): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer; begin Result := 0; end;
function TX.sub_0052A980(P1: Pointer; P2: TV; Q: TT; Flag: Boolean): Boolean;
var I: TCmd; IA: Integer absolute I; K: Integer;
begin
  Result := False;
  if P1 = nil then Exit;
  if not P2.dep_0051F270 then Exit;
  if not Q.V10(P2.F18) then Exit;
  if Flag then begin
    if not P2.dep_0051F254 then Exit;
    if Q <> P2.F18 then Exit;
  end;
  dep_005290BC(I);
  if Q.dep_0051F34C and P2.dep_0051F4A8 then begin
    if Flag then Exit;
    if not dep_00529754(P1, P2, I.A, 0, 3) then Exit;
    I.B.dep_0051B584(0);
    I.Code := dep_0052260C(dep_00522100(I.B), 'push', I);
    if not dep_00529208(I) then Exit;
    I.A.dep_0051B584(2);
    I.A.B4 := 1;
    I.A.B5 := 4;
    I.A.B1 := 3;
    I.Code := dep_0052260C(dep_00522100(I.B), 'f.load.i', I);
    if not dep_00529208(I) then Exit;
    I.Code := dep_0052260C(dep_00522100(I.B), 'f.store.f.pop', I);
    if not dep_00529208(I) then Exit;
  end else begin
    if P2.dep_0051F21C then begin
      if not dep_00529294(P2, I, 3) then Exit;
    end else if Flag then begin
      if not dep_0052988C(P1, P2, I.B, 0, 0) then Exit;
      I.A.dep_0051B584(1);
      I.A.B1 := 3;
      I.A.B2 := 1;
      I.A.B3 := 0;
      if P2.FC = 0 then begin
        I.B.B1 := 3;
        I.Code := dep_0052260C(dep_00522100(I.B), 'lea', I);
        if not dep_00529208(I) then Exit;
      end;
      I.B.dep_0051B584(0);
    end else begin
      case dep_00529718(Q) of
        1..3:
          if dep_00529718(P2) = 3 then begin
            if not dep_0052988C(P1, P2, I.A, 0, 0) then Exit;
          end else
            if not dep_00529754(P1, P2, I.A, 0, 3) then Exit;
      else
        if not dep_0052988C(P1, P2, I.A, 0, 0) then Exit;
        if Q.dep_0051F36C then begin
          if not dep_0052988C(P1, P2, I.A, 0, 0) then Exit;
        end else begin
          I.Code := dep_0052260C(dep_00522100(I.B), 'push', I);
          if Q.V2 > 4 then begin
            I.A.P9.dep_0051B4DC(Pointer((Q.V2 div 4 - 1) * 4 + I.A.P9.dep_0051B4EC));
            K := Q.V2 div 4 - 1;
            if K >= 1 then
              repeat
                if not dep_00529208(I) then Exit;
                I.A.P9.dep_0051B4DC(Pointer(I.A.P9.dep_0051B4EC - 4));
                Dec(K);
              until K = 0;
          end;
        end;
      end;
    end;
    I.Code := dep_0052260C(dep_00522100(I.B), 'push', I);
    if not dep_00529208(I) then Exit;
  end;
  Result := True;
end;
end.
