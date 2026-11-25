unit GB00664D60;
interface
type
TVec = record X, Y, Z: Single; end;
PVec = ^TVec;
TE3 = class(TObject)
  function dep_00863E74(I: Integer): AnsiString;
  function dep_00863C3C(const S: AnsiString): Integer;
end;
TE2 = class(TObject) Pad0: array[0..11] of Byte; F10: TE3; end;
TE1 = class(TObject) Pad0: array[0..35] of Byte; F28: TE2; end;
TE = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: Pointer;
  Pad1: array[0..127] of Byte;
  FC8: TE1;
  procedure dep_007CA4F8(I: Integer);
end;
TOb = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TVec;
  Pad1: array[0..27] of Byte;
  F8C: Single;
  Pad2: array[0..19] of Byte;
  FA4: Boolean;
  function dep_007BED44: Single;
  function dep_007B1F4C: Integer;
  function dep_007B1D58(I: Integer): TE;
end;
TG = class(TObject)
  function dep_007060D8(A: Integer): TOb;
end;
function dep_00705944: TG;
function dep_00890D28(P: Pointer): TVec;
function dep_005103E0(const A, B: TVec): Single;
function dep_004A6A5C(X: Single): Integer;
function dep_0040BE30(const A, B: AnsiString): Boolean;
procedure sub_00664D60(A: Integer; const S: AnsiString); stdcall;
implementation
function TE3.dep_00863E74(I: Integer): AnsiString; begin Result := ''; end;
function TE3.dep_00863C3C(const S: AnsiString): Integer; begin Result := 0; end;
procedure TE.dep_007CA4F8(I: Integer); begin end;
function TOb.dep_007BED44: Single; begin Result := 0; end;
function TOb.dep_007B1F4C: Integer; begin Result := 0; end;
function TOb.dep_007B1D58(I: Integer): TE; begin Result := nil; end;
function TG.dep_007060D8(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_00890D28(P: Pointer): TVec; begin end;
function dep_005103E0(const A, B: TVec): Single; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure sub_00664D60(A: Integer; const S: AnsiString); stdcall;
var
  I1, Idx: Integer;
  R, D: Single;
  V: TVec;
  O: TOb;
  E: TE;
  I: Integer;
begin
  Idx := -1;
  O := dep_00705944.dep_007060D8(A);
  if (O <> nil) and O.FA4 then
  begin
    R := O.dep_007BED44;
    for I := O.dep_007B1F4C - 1 downto 0 do
    begin
      E := O.dep_007B1D58(I);
      D := dep_005103E0(dep_00890D28(E.F44), O.F64);
      D := D / O.F8C;
      I1 := dep_004A6A5C(D);
      if dep_004A6A5C(R / O.F8C) - 1 <= I1 then
      begin
        if dep_0040BE30(E.FC8.F28.F10.dep_00863E74(Idx), S) then
          E.dep_007CA4F8(Idx)
        else
        begin
          Idx := E.FC8.F28.F10.dep_00863C3C(S);
          E.dep_007CA4F8(Idx);
        end;
      end;
    end;
  end;
end;
end.
