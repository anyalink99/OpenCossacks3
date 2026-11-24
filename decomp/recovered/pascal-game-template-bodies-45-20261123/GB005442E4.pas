unit GB005442E4;
interface
type TD0054333C = class(TObject) constructor dep_0054333C; end; TD0054333CC = class of TD0054333C;
type
TV005442E4 = class;
TW005442E4_1 = class;
TW005442E4_2 = class;
TW005442E4_3 = class;
TP005442E4 = class(TObject) constructor Create; end;
TV005442E4 = class(TP005442E4)
  Pad0: array[0..19] of Byte;
  F18: Byte;
  Pad1: array[0..6] of Byte;
  F20: TW005442E4_3;
  F24: AnsiString;
  procedure dep_00544430;
  constructor Create;
end;
TW005442E4_1 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW005442E4_2;
end;
TW005442E4_2 = class(TObject)
  function dep_004F0C24: Integer;
end;
TW005442E4_3 = class(TObject)
  F4: TW005442E4_1;
end;
var dep_00543264: TD0054333CC;
procedure dep_004F0798(P0: Integer; const P1: AnsiString);
implementation
constructor TD0054333C.dep_0054333C;
begin end;
procedure TV005442E4.dep_00544430;
begin end;
function TW005442E4_2.dep_004F0C24: Integer;
begin Result := 0; end;
procedure dep_004F0798(P0: Integer; const P1: AnsiString);
begin end;
constructor TP005442E4.Create;
begin end;
constructor TV005442E4.Create;
begin
  inherited Create;
  F20 := TW005442E4_3(dep_00543264.dep_0054333C);
  F24 := '';
  dep_004F0798(F20.F4.F34.dep_004F0C24, 'NULL');
  F18 := 0;
  dep_00544430;
end;
end.
