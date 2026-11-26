unit GB005A6F58;
//va=5A6F58
//size=717
//sym=TX.KeyDown
//keep=@TX.KeyDown
interface
type
TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TCB = class(TObject)
  function dep_004462E8: string;
end;
TX = class(TObject)
  Pad: array[0..$1C0-5] of Byte;
  F1C0: string;
  Pad2: array[0..$278-$1C4-1] of Byte;
  F278: Integer;
  Pad3: array[0..$288-$27C-1] of Byte;
  F288: Integer;
  procedure dep_00869EC8(var Key: Word; Shift: TShiftState);
  procedure KeyDown(var Key: Word; Shift: TShiftState);
end;
var
  dep_00903F94: Single;
  dep_00903F98: Boolean;
function dep_004467D4: TCB;
implementation
function TCB.dep_004462E8: string; begin end;
function dep_004467D4: TCB; begin Result := nil; end;
procedure TX.dep_00869EC8(var Key: Word; Shift: TShiftState); begin end;
procedure TX.KeyDown(var Key: Word; Shift: TShiftState);
var I: Integer; Found: Boolean;
begin
  dep_00869EC8(Key, Shift);
  dep_00903F98 := True;
  dep_00903F94 := 0.25;
  case Key of
    46: if F278 <= Length(F1C0) then Delete(F1C0, F278, 1);
    37: if F278 > 1 then Dec(F278);
    39: if Length(F1C0) + 1 > F278 then Inc(F278);
    36: if F278 > 1 then F278 := 1;
    35: if Length(F1C0) + 1 > F278 then F278 := Length(F1C0) + 1;
    8: if F278 > 1 then begin
         Delete(F1C0, F278 - 1, 1);
         Dec(F278);
       end;
    38: begin
          Found := False;
          if Length(F1C0) > 0 then
            for I := F278 downto 0 do
              if F1C0[I] = #13 then begin
                Found := True;
                F278 := I - 1;
                if F278 < 0 then F278 := 0;
                Break;
              end;
          if not Found then F278 := 1;
        end;
    40: begin
          Found := False;
          if Length(F1C0) > 0 then
            for I := F278 to Length(F1C0) do
              if F1C0[I] = #13 then begin
                Found := True;
                F278 := I + 1;
                if Length(F1C0) < F278 then F278 := Length(F1C0);
                Break;
              end;
          if not Found then F278 := Length(F1C0) + 1;
        end;
    86: if ssCtrl in Shift then begin
          Insert(dep_004467D4.dep_004462E8, F1C0, F278);
          Inc(F278, Length(dep_004467D4.dep_004462E8));
        end;
  end;
  if F278 <= 1 then F288 := 0;
end;
end.
