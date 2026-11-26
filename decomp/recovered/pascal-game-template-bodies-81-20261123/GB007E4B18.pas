unit GB007E4B18;
interface
type
TD007E4634 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  constructor dep_007E4634;
end;
TD007E4634C = class of TD007E4634;
TX = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DD90(P: TObject): Integer;
  function sub_007E4B18: TD007E4634;
end;
var dep_007E4138: TD007E4634C;
function dep_0040C758(V: Integer): AnsiString;
implementation
constructor TD007E4634.dep_007E4634; begin end;
function TX.dep_0089DD90(P: TObject): Integer; begin Result := 0; end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function TX.sub_007E4B18: TD007E4634;
begin
  Result := dep_007E4138.dep_007E4634;
  dep_0089DD90(Result);
  Result.F8 := 'TrackNode' + dep_0040C758(FC - 1);
  Result.F4 := FC - 1;
end;
end.
