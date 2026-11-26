unit GB005F40E4;
interface
type
TI = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TObject;
  Pad1: array[0..$190-$9C-1] of Byte;
  F190: Boolean;
  procedure dep_005F32D8(P: TObject);
end;
TX = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TI;
  procedure dep_005F3D70(T: TI);
  procedure sub_005F40E4(P: TObject);
end;
implementation
procedure TI.dep_005F32D8(P: TObject); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TI; begin Result := nil; end;
procedure TX.dep_005F3D70(T: TI); begin end;
procedure TX.sub_005F40E4(P: TObject);
var I: Integer; T: TI;
begin
  Self := Self; Self := Self; Self := Self;
  for I := dep_004C9D90 - 1 downto 0 do
    if dep_004C9D70(I).F98 = Self then begin
      T := dep_004C9D70(I);
      T.dep_005F32D8(P);
      if T.F190 then dep_005F3D70(T);
    end;
end;
end.
