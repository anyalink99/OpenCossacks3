unit GB0057E6A0;
interface
type
TI = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
end;
TV = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0057E678(I: Integer): TI;
  function sub_0057E6A0(S: AnsiString): Integer;
end;
function dep_0040BD3C(const S: AnsiString): AnsiString;
implementation
function TV.dep_00425DDC: Integer; begin Result := 0; end;
function TV.dep_0057E678(I: Integer): TI; begin Result := nil; end;
function dep_0040BD3C(const S: AnsiString): AnsiString; begin end;
function TV.sub_0057E6A0(S: AnsiString): Integer;
var I: Integer;
begin
  Result := 0;
  for I := 0 to dep_00425DDC - 1 do
    if dep_0040BD3C(dep_0057E678(I).F10) = dep_0040BD3C(S) then begin
      Result := dep_0057E678(I).FC;
      Exit;
    end;
end;
end.
