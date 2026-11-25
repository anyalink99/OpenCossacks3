unit GB00522250;
interface
type
TBS = set of 0..7;
TWS = set of 0..15;
TTok = record
  F0, F1, F2, F3, F4: Byte;
  F5: TBS;
end;
PTok = ^TTok;
{$A1}
TRec = record
  Pad0: array[0..7] of Byte;
  F08: Byte;
  F09: TWS;
  F0B, F0C, F0D, F0E, F0F, F10, F11: Byte;
  F12: TBS;
  F13, F14, F15, F16, F17: Byte;
  F18: TBS;
end;
{$A8}
TItem = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
  function dep_00521F30: PTok;
  function dep_00521DC8: Byte;
end;
TD00517364 = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TItem;
  constructor dep_00517364;
  procedure dep_00517400(const S: AnsiString);
  procedure dep_00517C98;
  function dep_00517DB4(K: Byte): Boolean;
  function dep_00517DCC(const S: AnsiString): Boolean;
end;
TD00517364C = class of TD00517364;
var dep_00521470: TD00517364C;
function sub_00522250(var R: TRec; const S: AnsiString): Boolean;
implementation
function TItem.dep_00521F30: PTok; begin Result := nil; end;
function TItem.dep_00521DC8: Byte; begin Result := 0; end;
constructor TD00517364.dep_00517364; begin end;
procedure TD00517364.dep_00517400(const S: AnsiString); begin end;
procedure TD00517364.dep_00517C98; begin end;
function TD00517364.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
function TD00517364.dep_00517DCC(const S: AnsiString): Boolean; begin Result := False; end;
function sub_00522250(var R: TRec; const S: AnsiString): Boolean;
var P: TD00517364; V: Integer; Q: PByte; X: TItem;
begin
  Result := False;
  P := dep_00521470.dep_00517364;
  P.dep_00517400(S);
  P.dep_00517C98;
  while not P.dep_00517DB4(1) do begin
    if P.dep_00517DCC('args') then begin
      if not P.dep_00517DB4($12) then Break;
      if P.dep_00517DB4(6) then begin
        R.F0D := P.F24.dep_00521F30^.F0;
        R.F0F := P.F24.dep_00521F30^.F2;
        if R.F0D = 1 then begin
          R.F11 := P.F24.dep_00521F30^.F4;
          R.F12 := P.F24.dep_00521F30^.F5;
          if (R.F11 = 0) or (R.F12 = []) then Break;
        end;
        if P.dep_00517DB4($16) then begin
          if not P.dep_00517DB4(6) then Break;
          R.F13 := P.F24.dep_00521F30^.F0;
          R.F15 := P.F24.dep_00521F30^.F2;
          if R.F13 = 1 then begin
            R.F17 := P.F24.dep_00521F30^.F4;
            R.F18 := P.F24.dep_00521F30^.F5;
            if (R.F17 = 0) or (R.F18 = []) then Break;
          end;
        end;
      end;
    end;
    if not P.dep_00517DCC('code') then Break;
    if not P.dep_00517DB4($12) then Break;
    if not P.dep_00517DB4(3) then Break;
    V := P.F24.FC;
    if (V < 0) or (V > $FFFF) then Break;
    Q := @V;
    R.F0C := Q^;
    if V > $FF then begin
      Q := @V;
      Inc(Q);
      R.F0B := Q^;
    end;
    if P.dep_00517DCC('prefix') then begin
      if not P.dep_00517DB4($12) then Break;
      while True do
        if P.dep_00517DCC('prAddress') then Include(R.F09, 1)
        else if P.dep_00517DCC('prOperand') then Include(R.F09, 0)
        else Break;
    end;
    if P.dep_00517DCC('modrm') then begin
      if not P.dep_00517DB4($12) then Break;
      if P.dep_00517DB4(2) then begin
        X := P.F24;
        if X.F8 <> nil then begin
        R.F08 := X.dep_00521DC8;
        if R.F08 = 0 then Break;
        end;
      end;
    end;
    Result := True;
    Break;
  end;
  P.Free;
end;
end.
