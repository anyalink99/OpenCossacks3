unit GB005F6D60;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  Pad0: array[0..$268-5] of Byte;
  F268: AnsiString;
end;
TX = class(TObject)
  Pad0: array[0..$174-5] of Byte;
  F174: AnsiString;
  function dep_005F6D94: TR;
  procedure dep_0057E11C(const P: TVec3; B: Boolean; C: Boolean);
  procedure sub_005F6D60(const P: TVec3; Q: Integer; Z: Integer);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.dep_005F6D94: TR; begin Result := nil; end;
procedure TX.dep_0057E11C(const P: TVec3; B: Boolean; C: Boolean); begin end;
procedure TX.sub_005F6D60(const P: TVec3; Q: Integer; Z: Integer);
begin
  dep_0057E11C(P, True, dep_0040BE30(F174, dep_005F6D94.F268));
end;
end.
