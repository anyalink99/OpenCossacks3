unit GB008407AC;
interface
type
TR = class(TObject)
  procedure dep_00895F6C(var S: AnsiString; const N: AnsiString);
  procedure dep_00895F10(var V: Single; const N: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: Single;
  F18: Single;
  function dep_0083959C(P: TR): Boolean;
  function M0(P: TR): Boolean;
end;
implementation
procedure TR.dep_00895F6C(var S: AnsiString; const N: AnsiString); begin end;
procedure TR.dep_00895F10(var V: Single; const N: AnsiString); begin end;
function TX.dep_0083959C(P: TR): Boolean; begin Result := False; end;
function TX.M0(P: TR): Boolean;
begin
  Result := False;
  if dep_0083959C(P) then begin
    P.dep_00895F6C(FC, 'SoundLibraryName');
    P.dep_00895F6C(F10, 'SoundSourceName');
    P.dep_00895F10(F14, 'SoundRadius');
    P.dep_00895F10(F18, 'SoundVolume');
    Result := True;
  end;
end;
end.
