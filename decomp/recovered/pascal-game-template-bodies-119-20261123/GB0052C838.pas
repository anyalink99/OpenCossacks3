unit GB0052C838;
interface
type
TR19 = packed record
  B: array[0..$1A] of Byte;
end;
TInstr = packed record
  F0: Byte;
  Pad0: array[1..$18] of Byte;
  F19: TR19;
  F34: Integer;
  Pad1: Byte;
end;
TL3 = packed object
  F0: Integer;
  procedure dep_0051B4DC(var X: TR19);
  function dep_0051B46C(B: Byte): Byte;
end;
TO18 = class(TObject)
  Pad0: array[4..$2B] of Byte;
  F2C: Byte;
  F2D: Byte;
  function V0: Integer; virtual;
  function V1: Integer; virtual;
  function V2: Integer; virtual;
  function dep_0051F34C: Boolean;
end;
TOp = class(TObject)
  Pad0: array[4..$17] of Byte;
  F18: TO18;
  Pad1: array[$1C..$1F] of Byte;
  F20: ^TR19;
  function dep_0051F44C: Boolean;
  function dep_0051F47C: Boolean;
  function dep_0051F500: Boolean;
  function dep_0051F4A8: Boolean;
  function dep_0051F21C: Boolean;
end;
TX = class(TObject)
  function dep_005292CC(P2: Integer; A: TOp; X: Integer; P: Pointer): Boolean;
  function dep_00529208(var I: TInstr): Boolean;
  function dep_00529718(A: TOp): Byte;
  function dep_00529754(P2: Integer; A: TOp; P: Pointer; Z: Integer; L: Byte): Boolean;
  function dep_0052988C(P2: Integer; A: TOp; P: Pointer; Z, W: Integer): Boolean;
  function dep_00529294(B: TOp; var R: TR19; L: Byte): Boolean;
  function sub_0052C838(P2: Integer; A, B: TOp): Boolean;
end;
procedure dep_005290BC(var I: TInstr);
function dep_00522100(var R: TR19): Integer; stdcall;
function dep_0052260C(X: Integer; const S: AnsiString; var I: TInstr): Integer;
implementation
procedure TL3.dep_0051B4DC(var X: TR19); begin end;
function TL3.dep_0051B46C(B: Byte): Byte; begin Result := 0; end;
function TO18.V0: Integer; begin Result := 0; end;
function TO18.V1: Integer; begin Result := 0; end;
function TO18.V2: Integer; begin Result := 0; end;
function TO18.dep_0051F34C: Boolean; begin Result := False; end;
function TOp.dep_0051F44C: Boolean; begin Result := False; end;
function TOp.dep_0051F47C: Boolean; begin Result := False; end;
function TOp.dep_0051F500: Boolean; begin Result := False; end;
function TOp.dep_0051F4A8: Boolean; begin Result := False; end;
function TOp.dep_0051F21C: Boolean; begin Result := False; end;
function TX.dep_005292CC(P2: Integer; A: TOp; X: Integer; P: Pointer): Boolean; begin Result := False; end;
function TX.dep_00529208(var I: TInstr): Boolean; begin Result := False; end;
function TX.dep_00529718(A: TOp): Byte; begin Result := 0; end;
function TX.dep_00529754(P2: Integer; A: TOp; P: Pointer; Z: Integer; L: Byte): Boolean; begin Result := False; end;
function TX.dep_0052988C(P2: Integer; A: TOp; P: Pointer; Z, W: Integer): Boolean; begin Result := False; end;
function TX.dep_00529294(B: TOp; var R: TR19; L: Byte): Boolean; begin Result := False; end;
procedure dep_005290BC(var I: TInstr); begin end;
function dep_00522100(var R: TR19): Integer; stdcall; begin Result := 0; end;
function dep_0052260C(X: Integer; const S: AnsiString; var I: TInstr): Integer; begin Result := 0; end;
function TX.sub_0052C838(P2: Integer; A, B: TOp): Boolean;
var
  Instr: TInstr;
  L3: TL3;
  L46: Byte;
  IA: Pointer absolute Instr;
  LA: Pointer absolute L3;
begin
  Result := False;
  if (A.dep_0051F44C and B.dep_0051F44C) or (A.dep_0051F47C and B.dep_0051F47C) or
    ((A.dep_0051F500 or A.dep_0051F4A8) and (B.dep_0051F500 or B.dep_0051F4A8)) then
  begin
    dep_005290BC(Instr);
    if (A.F18.F2C = 3) or (B.F18.F2C = 3) then
    begin
      if not dep_005292CC(P2, A, 0, nil) then Exit;
      if not dep_005292CC(P2, B, 0, @Instr) then Exit;
      if B.F18.dep_0051F34C then
        Instr.F34 := dep_0052260C(dep_00522100(Instr.F19), 'f.cmp.f.pop', Instr)
      else
        Instr.F34 := dep_0052260C(dep_00522100(Instr.F19), 'f.cmp.i.pop', Instr);
      if not dep_00529208(Instr) then Exit;
      dep_005290BC(Instr);
      Instr.F34 := dep_0052260C(dep_00522100(Instr.F19), 'f.store.sw', Instr);
      if not dep_00529208(Instr) then Exit;
      Instr.F34 := dep_0052260C(dep_00522100(Instr.F19), 'sahf', Instr);
      if not dep_00529208(Instr) then Exit;
    end
    else
    begin
      if A.dep_0051F21C and B.dep_0051F21C then
      begin
        L3.dep_0051B4DC(A.F20^);
        L46 := L3.dep_0051B46C(A.F18.F2D);
        L3.dep_0051B4DC(B.F20^);
        if L3.dep_0051B46C(B.F18.F2D) > L46 then
          L46 := L3.dep_0051B46C(B.F18.F2D);
      end
      else if A.dep_0051F21C then
      begin
        L3.dep_0051B4DC(A.F20^);
        L46 := L3.dep_0051B46C(A.F18.F2D);
        if dep_00529718(B) > L46 then
          L46 := dep_00529718(B);
      end
      else if B.dep_0051F21C then
      begin
        L3.dep_0051B4DC(B.F20^);
        L46 := L3.dep_0051B46C(B.F18.F2D);
        if dep_00529718(A) > L46 then
          L46 := dep_00529718(A);
      end
      else if A.F18.V2 > B.F18.V2 then
        L46 := dep_00529718(A)
      else
        L46 := dep_00529718(B);
      if A.dep_0051F21C or (dep_00529718(A) <> L46) then
      begin
        if not dep_00529754(P2, A, @Instr, 0, L46) then Exit;
      end
      else if not dep_0052988C(P2, A, @Instr, 0, 0) then Exit;
      if B.dep_0051F21C then
      begin
        if not dep_00529294(B, Instr.F19, L46) then Exit;
      end
      else if (Instr.F0 <> 2) and (dep_00529718(B) = L46) then
      begin
        if not dep_0052988C(P2, B, @Instr.F19, 1, 0) then Exit;
      end
      else if not dep_00529754(P2, B, @Instr.F19, 1, L46) then Exit;
      Instr.F34 := dep_0052260C(dep_00522100(Instr.F19), 'cmp', Instr);
      if not dep_00529208(Instr) then Exit;
    end;
    Result := True;
  end;
end;
end.
