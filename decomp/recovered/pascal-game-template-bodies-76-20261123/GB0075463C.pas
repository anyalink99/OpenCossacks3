unit GB0075463C;
{$G+}
interface
uses GC0075463C;
type
TW0075463C_0 = class(TObject)
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
  function dep_00896CD4(const Name: AnsiString; const Def: TR0075463C; N: Integer): TR0075463C;
end;
TV0075463C = class(TObject)
  F4: AnsiString;
  F8: AnsiString;
  FC: TR0075463C;
  F1C: TR0075463C;
  F2C: TR0075463C;
  F3C: TR0075463C;
  function sub_0075463C(A: TW0075463C_0): Boolean;
end;
implementation
function TW0075463C_0.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
begin Result := ''; end;
function TW0075463C_0.dep_00896CD4(const Name: AnsiString; const Def: TR0075463C; N: Integer): TR0075463C;
begin end;
function TV0075463C.sub_0075463C(A: TW0075463C_0): Boolean;
begin
  if A <> nil then begin
    F4 := A.dep_00896BAC('RaceName', '');
    F8 := A.dep_00896BAC('BaseName', '');
    FC := A.dep_00896CD4('Position', dep_008F4B04, 4);
    F1C := A.dep_00896CD4('Direction', dep_008F4AA4, 4);
    F2C := A.dep_00896CD4('Up', dep_008F4AB4, 4);
    F3C := A.dep_00896CD4('Scaling', dep_008F4AF4, 4);
    Result := True;
  end else
    Result := False;
end;
end.
