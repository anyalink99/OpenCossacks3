unit GB0058FFD8;
interface
type
TR = class(TObject)
  procedure dep_00895F6C(var S: AnsiString; const Name: AnsiString);
  procedure dep_00895F10(var V: Single; const Name: AnsiString);
  procedure dep_00895EB4(var V: Word; const Name: AnsiString);
  procedure dep_00895FC8(var V: Byte; const Name: AnsiString);
end;
TV = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC, F10: AnsiString;
  F14, F18, F1C, F20: Single;
  F24, F26: Word;
  F28, F2C, F30: Single;
  F34: Byte;
  F38, F3C, F40: Single;
  function sub_0058FFD8(R: TR): Boolean;
end;
TSR = packed record S: Single; end;
implementation
procedure TR.dep_00895F6C(var S: AnsiString; const Name: AnsiString); begin end;
procedure TR.dep_00895F10(var V: Single; const Name: AnsiString); begin end;
procedure TR.dep_00895EB4(var V: Word; const Name: AnsiString); begin end;
procedure TR.dep_00895FC8(var V: Byte; const Name: AnsiString); begin end;
function TV.sub_0058FFD8(R: TR): Boolean;
var RA: Boolean absolute Result; W: Word; S: AnsiString; V: Single; B: Byte;
begin
  Result := False;
  if R <> nil then begin
    S := '';
    R.dep_00895F6C(S, 'name');
    FC := S;
    S := '';
    R.dep_00895F6C(S, 'libmaterialname');
    F10 := S;
    V := 32;
    R.dep_00895F10(V, 'minheight');
    F14 := V;
    V := 1024;
    R.dep_00895F10(V, 'maxheight');
    F18 := V;
    V := 32;
    R.dep_00895F10(V, 'minwidth');
    F1C := V;
    V := 1024;
    R.dep_00895F10(V, 'maxwidth');
    F20 := V;
    W := 0;
    R.dep_00895EB4(W, 'minweather');
    F24 := W;
    W := 99;
    R.dep_00895EB4(W, 'maxweather');
    F26 := W;
    V := 0;
    R.dep_00895F10(V, 'minupheight');
    F28 := V;
    V := 50;
    R.dep_00895F10(V, 'maxupheight');
    F2C := V;
    V := 50;
    R.dep_00895F10(V, 'maxupheight');
    F2C := V;
    B := 3;
    R.dep_00895FC8(B, 'season');
    F34 := B;
    V := 10;
    R.dep_00895F10(V, 'priority');
    F30 := V;
    V := 5000;
    R.dep_00895F10(V, 'billboardfactor');
    F38 := V;
    V := 100;
    R.dep_00895F10(V, 'alphalerpdistance');
    F3C := V;
    V := 1;
    R.dep_00895F10(V, 'speedfactor');
    F40 := V;
    Result := True;
  end;
end;

end.
