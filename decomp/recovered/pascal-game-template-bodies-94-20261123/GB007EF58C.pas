unit GB007EF58C;
interface
type
TS = class(TObject) end;
TDS = class(TS) constructor dep_004288F4(const FileName: AnsiString; Mode: Word); end;
TDSC = class of TDS;
TQ = class(TObject)
  procedure dep_004C4780(S: TS);
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TQ;
  procedure sub_007EF58C(const FileName: AnsiString);
end;
var dep_00423164: TDSC;
implementation
constructor TDS.dep_004288F4(const FileName: AnsiString; Mode: Word); begin end;
procedure TQ.dep_004C4780(S: TS); begin end;
procedure TX.sub_007EF58C(const FileName: AnsiString);
var S: TS;
begin
  S := dep_00423164.dep_004288F4(FileName, $4000);
  try
    FA0.dep_004C4780(S);
  finally
    S.Free;
  end;
end;
end.
