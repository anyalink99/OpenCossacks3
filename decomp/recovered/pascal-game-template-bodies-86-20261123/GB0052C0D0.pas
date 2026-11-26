unit GB0052C0D0;
interface
type
TSub = packed record F0, F1, F2, F3: Byte; Pad: array[0..$14] of Byte; end;
TRec = packed record A: TSub; B: TSub; Pad: Word; F34: Integer; F38: Byte; end;
TP = class(TObject)
  function dep_0051F254: Boolean;
  function dep_0051F270: Boolean;
end;
TG = class(TObject)
  function dep_0052260C(const S: string; var R: TRec; var B: TSub): Integer;
end;
TX = class(TObject)
  function dep_00529754(P1: Pointer; P2: TP; var A: TSub; B, C: Byte): Boolean;
  function dep_0052988C(P1: Pointer; P2: TP; var R: TRec; B, C: Byte): Boolean;
  function dep_00529208(var R: TRec): Boolean;
  function sub_0052C0D0(P1: Pointer; P2: TP; A: TP): Boolean;
end;
procedure dep_005290BC(var R: TRec);
function dep_00522100: TG;
implementation
function TP.dep_0051F254: Boolean; begin Result := False; end;
function TP.dep_0051F270: Boolean; begin Result := False; end;
function TG.dep_0052260C(const S: string; var R: TRec; var B: TSub): Integer; begin Result := 0; end;
function TX.dep_00529754(P1: Pointer; P2: TP; var A: TSub; B, C: Byte): Boolean; begin Result := False; end;
function TX.dep_0052988C(P1: Pointer; P2: TP; var R: TRec; B, C: Byte): Boolean; begin Result := False; end;
function TX.dep_00529208(var R: TRec): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: TRec); begin end;
function dep_00522100: TG; begin Result := nil; end;
function TX.sub_0052C0D0(P1: Pointer; P2: TP; A: TP): Boolean;
var W: packed record B: Boolean; L: TRec; end;
begin
  P1 := P1; P1 := P1; P2 := P2; Self := Self; Self := Self;
  W.B := False;
  if P2.dep_0051F254 and A.dep_0051F270 then begin
    dep_005290BC(W.L);
    if dep_0052988C(P1, P2, W.L, 0, 0) and dep_00529754(P1, A, W.L.B, 1, W.L.A.F1) then begin
      W.L.F34 := dep_00522100.dep_0052260C('and', W.L, W.L.B);
      if dep_00529208(W.L) then W.B := True;
    end;
  end;
  Result := W.B;
end;
end.
