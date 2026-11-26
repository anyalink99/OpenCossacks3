unit GB0067478C;
interface
type
TC00867434 = class(TObject)
  Pad0: array[0..$188-$4-1] of Byte;
  F188: Byte;
  F189: Byte;
  Pad1: array[0..$18C-$18A-1] of Byte;
  F18C: Integer;
  F190: Integer;
end;
TM = class(TObject)
  function dep_007061C8(A: Integer): TObject;
end;
var dep_008FC930: ^AnsiString;
procedure sub_0067478C(A: Integer; var S1, S2: AnsiString; var I1, I2: Integer); stdcall;
function dep_00705944: TM;
function dep_00846F04(B: Byte): AnsiString;
function dep_00846ECC(B: Byte): AnsiString;
implementation
function TM.dep_007061C8(A: Integer): TObject; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_00846F04(B: Byte): AnsiString; begin end;
function dep_00846ECC(B: Byte): AnsiString; begin end;
procedure sub_0067478C(A: Integer; var S1, S2: AnsiString; var I1, I2: Integer); stdcall;
var O: TObject;
begin
  O := dep_00705944.dep_007061C8(A);
  if (O <> nil) and (O is TC00867434) then
  begin
    S1 := dep_00846F04(TC00867434(O).F189);
    S2 := dep_00846ECC(TC00867434(O).F188);
    I1 := TC00867434(O).F18C;
    I2 := TC00867434(O).F190;
  end
  else
  begin
    S1 := dep_008FC930^;
    S2 := dep_008FC930^;
    I1 := 0;
    I2 := 0;
  end;
end;
end.
