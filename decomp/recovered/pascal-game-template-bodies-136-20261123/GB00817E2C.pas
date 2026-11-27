unit GB00817E2C;
interface
type
TWA = array[0..100000] of Word; PWA = ^TWA;
TWAA = array[0..100000] of PWA; PWAA = ^TWAA;
TBA = array[0..100000] of Byte; PBA = ^TBA;
TBAA = array[0..100000] of PBA; PBAA = ^TBAA;
TCell = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Boolean;
end;
TCA = array[0..100000] of TCell; PCA = ^TCA;
TCAA = array[0..100000] of PCA; PCAA = ^TCAA;
TDim = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TV00817E2C = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TDim;
  Pad1: array[0..139] of Byte;
  F130: PCAA;
  F134: Integer;
  F138: Integer;
  F13C: Integer;
  F140: PWAA;
  F144: PBAA;
  Pad2: array[0..32] of Byte;
  F169: Boolean;
  procedure sub_00817E2C(X, Y: Integer);
end;
implementation
procedure TV00817E2C.sub_00817E2C(X, Y: Integer);
var I, J, CX, CY: Integer;
begin
  I := I; I := I; I := I; I := I; I := I; I := I; I := I; 
  for I := X - 1 to X + 1 do
    begin J := J;  for J := Y - 1 to Y + 1 do begin
      CX := I div F13C;
      CY := J div F13C;
      if (CX >= 0) and (CY >= 0) and (CX < F134) and (CY < F138) then begin
        if (I >= 0) and (J >= 0) and (I < FA0.F4) and (J < FA0.F8) then begin
          if F140 <> nil then F140[I][J] := $FFFE;
          if F144 <> nil then begin
            F144[I * 2][J * 2] := $FF;
            F144[I * 2][J * 2 + 1] := $FF;
            F144[I * 2 + 1][J * 2] := $FF;
            F144[I * 2 + 1][J * 2 + 1] := $FF;
          end;
        end;
        F130[CX][CY].F24 := True;
        F169 := True;
      end;
    end;
    end;
end;
end.
