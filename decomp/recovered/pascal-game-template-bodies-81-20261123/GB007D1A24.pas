unit GB007D1A24;
interface
type
TVec3 = record X, Y, Z: Single; end;
TI = class(TObject)
  F4: TVec3;
end;
TL = class(TObject)
  function dep_0089DF30(I: Integer): TI;
end;
TC = class(TObject)
  function dep_00890D28: TVec3;
end;
TQ = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TC;
end;
TX = class(TObject)
  F4: Integer;
  F8: TQ;
  FC: TL;
  Pad0: array[0..$3C-$10-1] of Byte;
  F3C: Single;
  F40: Integer;
  F44: Integer;
  function dep_007D1E28: Integer;
  function sub_007D1A24: Boolean;
end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3);
function dep_004A3910(const A, B: TVec3): Single;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function TC.dep_00890D28: TVec3; begin end;
function TX.dep_007D1E28: Integer; begin Result := 0; end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3); begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function TX.sub_007D1A24: Boolean;
var A, B, C: TVec3;
begin
  if dep_007D1E28 = F44 then begin
    C := F8.F44.dep_00890D28;
    dep_004A21B4(A, C);
    A.Y := 0;
    B := FC.dep_0089DF30(F44).F4;
    B.Y := 0;
    if dep_004A3910(B, A) < F3C then
      Result := True
    else
      Result := False;
  end else
    Result := False;
end;
end.
