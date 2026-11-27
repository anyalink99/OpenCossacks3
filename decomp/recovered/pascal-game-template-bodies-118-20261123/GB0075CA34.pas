unit GB0075CA34;
interface
type
TR16 = record A: array[0..3] of Integer; end;
TG = record Pad: array[0..7] of Byte; F8: TR16; end;
PG = ^TG;
TR5 = packed record A: Integer; B: Byte; end;
TE24 = record F0: Integer; F4: Byte; F8: TR16; end;
TE16 = record A: array[0..3] of Integer; end;
TE13 = packed record A: array[0..12] of Byte; end;
TSt = class(TObject)
  function GetSize: Int64; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buffer; Count: Longint): Longint; virtual;
  function dep_00427C64: Int64;
end;
TS = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: string;
  Pad1: array[0..3] of Byte;
  F1C, F20: Integer;
  F24: array of array of Boolean;
  F28: array of array of Single;
  F2C: array of array of TE24;
  F30: array of array of TE16;
  F34: array of array of TE13;
  F38: Boolean;
  Pad2: array[0..$89-$39-1] of Byte;
  F89: Boolean;
  function dep_0075C340: string;
  function dep_0075C358: string;
  procedure sub_0075CA34;
end;
var dep_008FC33C: PG;
function dep_004C3618(const S: string): Boolean;
function dep_004C32FC(const S: string; M: Word; R: Cardinal): TSt;
implementation
function TSt.GetSize: Int64; begin Result := 0; end;
procedure TSt.V1; begin end;
procedure TSt.V2; begin end;
function TSt.Read(var Buffer; Count: Longint): Longint; begin Result := 0; end;
function TSt.dep_00427C64: Int64; begin Result := 0; end;
function TS.dep_0075C340: string; begin end;
function TS.dep_0075C358: string; begin end;
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
function dep_004C32FC(const S: string; M: Word; R: Cardinal): TSt; begin Result := nil; end;
procedure TS.sub_0075CA34;
var St: TSt; S: string; I, Sz: Integer; R: TR5; J: Integer; B: Boolean;
  SA: Pointer absolute Self;
begin
  if not F89 then begin
    S := dep_0075C340 + F14 + dep_0075C358;
    if dep_004C3618(S) then begin
      St := dep_004C32FC(S, $20, 0);
      St.Read(F1C, 4);
      St.Read(F20, 4);
      Dec(F1C);
      Dec(F20);
      F24 := nil;
      F28 := nil;
      F2C := nil;
      F30 := nil;
      F34 := nil;
      SetLength(F24, F20, F1C);
      SetLength(F28, F20 + 1, F1C + 1);
      SetLength(F2C, F20, F1C);
      SetLength(F30, F20, F1C);
      SetLength(F34, F20, F1C);
      for I := 0 to F20 - 1 do
        for J := 0 to F1C - 1 do
          St.Read(F24[I][J], 1);
      for I := 0 to F20 do
        for J := 0 to F1C do
          St.Read(F28[I][J], 4);
      Sz := St.GetSize;
      B := St.dep_00427C64 + F1C * 24 * F20 + F1C * 16 * F20 + F1C * 13 * F20 > St.GetSize;
      if B then begin
        for I := 0 to F20 - 1 do
          for J := 0 to F1C - 1 do begin
            St.Read(R, 5);
            Move(R, F2C[I][J], 4);
            F2C[I][J].F4 := R.B;
            F2C[I][J].F8 := dep_008FC33C^.F8;
          end;
      end else
        for I := 0 to F20 - 1 do
          for J := 0 to F1C - 1 do
            St.Read(F2C[I][J], 24);
      for I := 0 to F20 - 1 do
        for J := 0 to F1C - 1 do
          St.Read(F30[I][J], 16);
      if Sz > St.dep_00427C64 then begin
        for I := 0 to F20 - 1 do
          for J := 0 to F1C - 1 do
            St.Read(F34[I][J], 13);
        F38 := True;
      end;
      Inc(F1C);
      Inc(F20);
      St.Free;
    end;
    F89 := True;
  end;
end;
end.
