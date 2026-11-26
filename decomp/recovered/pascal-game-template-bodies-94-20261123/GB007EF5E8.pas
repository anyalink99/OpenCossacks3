unit GB007EF5E8;
interface
type
TD = class(TObject)
  constructor dep_004288F4(const N: AnsiString; M: Integer);
end;
TDC = class of TD;
TA = class(TObject) procedure dep_004C48A4(S: TD); end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA;
  procedure sub_007EF5E8(const N: AnsiString);
end;
var dep_004230D4: TDC;
implementation
constructor TD.dep_004288F4(const N: AnsiString; M: Integer); begin end;
procedure TA.dep_004C48A4(S: TD); begin end;
procedure TX.sub_007EF5E8(const N: AnsiString);
var S: TD;
begin
  S := dep_004230D4.dep_004288F4(N, $4000);
  try
    FA0.dep_004C48A4(S);
  finally
    S.Free;
  end;
end;
end.
