unit GB006B8CDC;
{$G+}
interface
uses GC006B8CDC;
function dep_0040C928(D: Int64): AnsiString;
function dep_004266CC(V: Integer): AnsiString;
procedure sub_006B8CDC(Id: Integer; var S1, S2, S3, S4, S5, S6, S7, S8, S9: AnsiString;
  var I1, I2: Integer; var B1, B2, B3, B4: Byte); stdcall;
implementation
function dep_0040C928(D: Int64): AnsiString; begin Result := ''; end;
function dep_004266CC(V: Integer): AnsiString; begin Result := ''; end;
procedure sub_006B8CDC(Id: Integer; var S1, S2, S3, S4, S5, S6, S7, S8, S9: AnsiString;
  var I1, I2: Integer; var B1, B2, B3, B4: Byte); stdcall;
var X: TX; Y: TY; D1, D2: Int64;
begin
  X := dep_008F4D44.F30.dep_008933A4(Id);
  if X <> nil then
  begin
    D1 := Int64(X.F8);
    S1 := dep_0040C928(D1 + 0);
    S2 := X.F4;
    S3 := X.dep_00892900;
    I1 := X.dep_00892978;
    B1 := X.F14;
    B4 := X.dep_00893154;
    Y := X.F10;
    if Y <> nil then
    begin
      S4 := Y.F38;
      D2 := Int64(Y.F20);
      S5 := dep_0040C928(D2 + 0);
      S6 := X.F10.F3C;
      S7 := dep_004266CC(X.F10.F44);
      S8 := X.F10.F54;
      S9 := X.F10.F4;
      I2 := X.F10.F30;
      B2 := X.F10.F5C;
      B3 := X.F10.F34;
    end;
  end;
end;
end.
