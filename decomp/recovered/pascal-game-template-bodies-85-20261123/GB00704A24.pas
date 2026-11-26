unit GB00704A24;
interface
type
TPV1 = function(V: Int64; A, B: Pointer): Integer; cdecl;
TPV2 = function: Integer; cdecl;
TPV3 = procedure(Buf: Pointer; N: Integer); cdecl;
TRC = record P: Pointer; end;
TU64 = 0..High(Int64);
TS = class(TObject)
  F4: Pointer;
  F8: TU64;
  function dep_00893154: Boolean;
end;
TG = class;
TM = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
  function dep_008935A8(V: Int64): TS;
  function dep_0089339C: Integer;
  function dep_008933A4(I: Integer): TS;
  procedure dep_008937E4(S: TS);
  procedure dep_00893DC4(A: Integer; G: Pointer);
end;
TG = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TM;
end;
TX = class(TObject)
  Pad0: array[0..$28C-5] of Byte;
  F28C: Integer;
  F290: TU64;
  Pad1: array[0..$2A8-$298-1] of Byte;
  F2A8: Integer;
  Pad2: array[0..$2B0-$2AC-1] of Byte;
  F2B0: Int64;
  F2B8: Int64;
  F2C0: Boolean;
  Pad3: array[0..2] of Byte;
  F2C4: Integer;
  F2C8: Integer;
  function dep_007047AC: Boolean;
  procedure dep_00704920(A: Byte; B: Integer);
  function dep_00704DB0(V: Int64): Boolean;
  procedure sub_00704A24;
end;
var dep_008FC160: ^TG;
  dep_008FC1FC: ^Integer;
  dep_008FCC38: ^Integer;
  dep_008FCCFC: ^Integer;
function dep_006F415C: Boolean;
function dep_004A6D10(A, B: Integer): Integer;
implementation
function TS.dep_00893154: Boolean; begin Result := False; end;
function TM.dep_008935A8(V: Int64): TS; begin Result := nil; end;
function TM.dep_0089339C: Integer; begin Result := 0; end;
function TM.dep_008933A4(I: Integer): TS; begin Result := nil; end;
procedure TM.dep_008937E4(S: TS); begin end;
procedure TM.dep_00893DC4(A: Integer; G: Pointer); begin end;
function TX.dep_007047AC: Boolean; begin Result := False; end;
procedure TX.dep_00704920(A: Byte; B: Integer); begin end;
function TX.dep_00704DB0(V: Int64): Boolean; begin Result := False; end;
function dep_006F415C: Boolean; begin Result := False; end;
function dep_004A6D10(A, B: Integer): Integer; begin Result := 0; end;
procedure TX.sub_00704A24;
var
  Found: Boolean;
  V: Int64;
  I: Integer;
  J: Integer;
  Cnt: Integer;
  Buf: array[0..1023] of Int64;
  S: TS;
begin
  try
    if dep_006F415C and dep_007047AC then begin
      if F290 > 0 then begin
        F2A8 := TPV1(dep_008FC1FC^ + 0)(F290, @F2B0, @F2B8);
        case Byte(F2A8) of
          0: begin
            F290 := 0;
            F28C := 0;
          end;
        end;
        dep_00704920(4, 0);
      end;
      if F2C0 then begin
        Cnt := dep_004A6D10(TPV2(dep_008FCC38^ + 0)(), $400);
        if (Cnt <> F2C8) or (Cnt <> F2C4) then begin
          F2C4 := 0;
          F2C8 := Cnt;
          if Cnt > 0 then begin
            TPV3(dep_008FCCFC^ + 0)(@Buf, Cnt);
            for J := 0 to Cnt - 1 do begin
              V := Buf[J];
              S := dep_008FC160^.F34.dep_008935A8(V);
              if ((S <> nil) and (S.F4 <> nil)) or dep_00704DB0(V) then
                Inc(F2C4);
            end;
          end;
          for I := dep_008FC160^.F34.dep_0089339C - 1 downto 0 do begin
            S := dep_008FC160^.F34.dep_008933A4(I);
            if (S.F8 > 0) and not S.dep_00893154 then begin
              Found := False;
              for J := 0 to Cnt - 1 do
                if Buf[J] = S.F8 then begin
                  Found := True;
                  Break;
                end;
              if not Found then
                dep_008FC160^.F34.dep_008937E4(S);
            end;
          end;
          if F2C4 = F2C8 then
            dep_008FC160^.F34.dep_00893DC4(dep_008FC160^.F34.F18, dep_008FC160);
          dep_00704920(5, 0);
        end;
      end;
    end;
  except
  end;
end;
end.
