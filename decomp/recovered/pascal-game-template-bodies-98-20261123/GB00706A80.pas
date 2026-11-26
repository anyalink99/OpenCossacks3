unit GB00706A80;
interface
type TX = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: AnsiString;
  procedure dep_00709710(B: Boolean);
  procedure dep_00707FD4;
  procedure dep_0070AEA0;
  procedure dep_0051AA28;
  procedure dep_005203E8;
  procedure dep_005203F4;
  procedure dep_00520400;
  procedure dep_0052040C;
  procedure dep_00706880;
  procedure dep_00707DDC(const S: AnsiString; B: Boolean);
  procedure sub_00706A80(S: AnsiString);
end;

implementation
procedure TX.dep_00709710(B: Boolean); begin end;
procedure TX.dep_00707FD4; begin end;
procedure TX.dep_0070AEA0; begin end;
procedure TX.dep_0051AA28; begin end;
procedure TX.dep_005203E8; begin end;
procedure TX.dep_005203F4; begin end;
procedure TX.dep_00520400; begin end;
procedure TX.dep_0052040C; begin end;
procedure TX.dep_00706880; begin end;
procedure TX.dep_00707DDC(const S: AnsiString; B: Boolean); begin end;
procedure TX.sub_00706A80(S: AnsiString);
var L: AnsiString;
begin
  try
    dep_00709710(True);
    dep_00707FD4;
    dep_0070AEA0;
    dep_0051AA28;
    dep_005203E8;
    dep_005203F4;
    dep_00520400;
    dep_0052040C;
    dep_00706880;
    if S = '' then L := FB0 else L := S;
    dep_00707DDC(L, True);
  except
  end;
end;
end.
