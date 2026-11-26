unit GB007D1968;
interface
type
TVec3 = record X, Y, Z: Single; end;
TE = class(TObject)
  F4: TVec3;
  F10: Integer;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TE;
end;
TN = class(TObject)
  function dep_00890D28: TVec3;
end;
TF8 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TN;
end;
TX = class(TObject)
  F4: Integer;
  F8: TF8;
  FC: TL;
  Pad10: array[0..$1C-$10-1] of Byte;
  F1C: Boolean;
  Pad1D: array[0..$3C-$1D-1] of Byte;
  F3C: Single;
  F40: Integer;
  F44: Integer;
  Pad48: array[0..$12C-$48-1] of Byte;
  F12C: Integer;
  function sub_007D1968: Boolean;
end;
procedure dep_004A21B4(var A: TVec3; const C: TVec3);
function dep_004A3910(const A, B: TVec3): Single;
implementation
function TL.dep_0089DF30(I: Integer): TE; begin Result := nil; end;
function TN.dep_00890D28: TVec3; begin end;
procedure dep_004A21B4(var A: TVec3; const C: TVec3); begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function TX.sub_007D1968: Boolean;
var A, B: TVec3;
begin
  if (F12C >= 0) or F1C then
    Result := False
  else begin


    if (Cardinal(F44 - 1) < FC.FC) and (FC.dep_0089DF30(F44 - 1).F10 > 0) then begin
      dep_004A21B4(A, F8.F44.dep_00890D28);
      A.Y := 0;
      B := FC.dep_0089DF30(F44 - 1).F4;
      B.Y := 0;
      if dep_004A3910(B, A) < F3C then
        Result := True
      else
        Result := False;
    end else
      Result := False;
  end;
end;
end.
