unit GB007D4C44;
{$G+}
interface
uses GC007D4C44;
type
TW2 = class(TObject)
  F4: TVec3;
end;
TW1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TW2;
end;
TV007D4C44 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW1;
  function dep_007D1CF8: Byte;
  function dep_007D1E2C: Integer;
  function dep_007D1E28: Integer;
  function sub_007D4C44(I: Integer): TVec3;
end;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
implementation
function TW1.dep_0089DF30(I: Integer): TW2; begin Result := nil; end;
function TV007D4C44.dep_007D1CF8: Byte; begin Result := 0; end;
function TV007D4C44.dep_007D1E2C: Integer; begin Result := 0; end;
function TV007D4C44.dep_007D1E28: Integer; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function TV007D4C44.sub_007D4C44(I: Integer): TVec3;
var J: Integer;
begin
  Self := Self;
  if (I >= 0) and (I < FC.FC) then begin
    J := I;
    case dep_007D1CF8 of
      2, 3: begin
        Inc(I);
        if I > dep_007D1E2C then begin
          I := I - dep_007D1E2C - 1 + dep_007D1E28;
          if I > dep_007D1E2C then I := dep_007D1E2C;
        end;
      end;
      0, 1: begin
        Inc(I);
        if I > dep_007D1E2C then begin
          I := dep_007D1E2C;
          J := dep_007D1E2C - 1;
          if J < 0 then J := 0;
        end;
      end;
      4: begin
        Dec(I);
        if I < dep_007D1E28 then begin
          I := dep_007D1E2C - (dep_007D1E28 - I - 1);
          if I < dep_007D1E28 then I := dep_007D1E28;
        end;
      end;
    end;
    if I <> J then begin
      Result := dep_004A2504(FC.dep_0089DF30(I).F4, FC.dep_0089DF30(J).F4);
      Result.Y := 0;
      dep_004A328C(Result);
    end else
      Result := dep_008F4A68;
  end else
    Result := dep_008F4A68;
end;
end.
