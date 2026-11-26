//@TS.sub_00850984
unit GB00850984;
interface
type
TD0084FC68 = class(TObject)
  Pad: array[0..$3A4-5] of Byte;
  F3A4: TObject;
  constructor dep_0084FC68(A: Integer);
  procedure dep_0085066C(const S: AnsiString);
end;
TD0084FC68C = class of TD0084FC68;
TS = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: TD0084FC68;
  procedure sub_00850984;
end;
var dep_0084E590: TD0084FC68C;
implementation
constructor TD0084FC68.dep_0084FC68(A: Integer); begin end;
procedure TD0084FC68.dep_0085066C(const S: AnsiString); begin end;
procedure TS.sub_00850984;
begin
  F24 := dep_0084E590.dep_0084FC68(F18);
  F24.F3A4 := Self;
  F24.dep_0085066C('NULL');
end;
end.
