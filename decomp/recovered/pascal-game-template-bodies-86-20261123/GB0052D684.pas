unit GB0052D684;
interface
{$A-}
type
TBase = object B0, B1, B2, B3: Byte; procedure dep_0051B584(B: Byte); end;
TSub = object(TBase) Pad: array[4..$1A] of Byte; end;
TPH = object F: Pointer; procedure dep_0051B4DC(P: Pointer); end;
TCmd = object(TBase)
  Pad4: array[4..$C] of Byte; P0D: TPH; Pad11: array[$11..$13] of Byte; P14: Pointer; B18: Byte;
  Sub19: TSub; I34: Integer; B38: Byte;
end;
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
end;
TX = class(TObject)
  function dep_00529208(var R: TCmd): Boolean;
  procedure dep_0052A980(P: Pointer; O: TQ; A, B: Integer);
  function sub_0052D684(P1: Pointer; P2, A1, A2, A3: TQ): Boolean;
end;
procedure dep_005290BC(var R: TCmd);
function dep_00522100(var X: TSub): Integer; stdcall;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer;
procedure dep_00528FD8;
implementation
{$W+}
procedure TBase.dep_0051B584(B: Byte); begin end;
procedure TPH.dep_0051B4DC(P: Pointer); begin end;
function TX.dep_00529208(var R: TCmd): Boolean; begin Result := False; end;
procedure TX.dep_0052A980(P: Pointer; O: TQ; A, B: Integer); begin end;
procedure dep_005290BC(var R: TCmd); begin end;
function dep_00522100(var X: TSub): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(A: Integer; const S: AnsiString; var R: TCmd): Integer; begin Result := 0; end;
procedure dep_00528FD8; begin end;
function TX.sub_0052D684(P1: Pointer; P2, A1, A2, A3: TQ): Boolean;
var L: packed record Res: Boolean; R: TCmd; end;
begin
  L.Res := False;
  if (P1 <> nil) and (P2 <> nil) and (A1 <> nil) and (A2 <> nil) and (A3 <> nil) then begin
    dep_0052A980(P1, A3, A3.F18, 0);
    dep_0052A980(P1, A2, A2.F18, 0);
    dep_0052A980(P1, A1, A1.F18, 0);
    dep_0052A980(P1, P2, P2.F18, 0);
    dep_005290BC(L.R);
    L.R.dep_0051B584(3);
    L.R.B1 := 3;
    L.R.P0D.dep_0051B4DC(@dep_00528FD8);
    L.R.B18 := 1;
    L.R.I34 := dep_0052260C(dep_00522100(L.R.Sub19), 'call', L.R);
    if dep_00529208(L.R) then L.Res := True;
  end;
  Result := L.Res;
end;
end.
