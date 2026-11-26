unit GB00844AEC;
interface
type
TR = class(TObject)
  function dep_00895DFC(var V: Boolean; const N: AnsiString): Boolean;
  procedure dep_00895F6C(var S: AnsiString; const N: AnsiString);
  procedure dep_008960F4(L: TObject; const N: AnsiString; X: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
  Pad1: array[0..2] of Byte;
  F10: AnsiString;
  F14: Boolean;
  Pad2: array[0..2] of Byte;
  F18: TObject;
  function dep_008394E8(P: TR): Boolean;
  function M1(P: TR): Boolean;
end;
implementation
function TR.dep_00895DFC(var V: Boolean; const N: AnsiString): Boolean; begin Result := False; end;
procedure TR.dep_00895F6C(var S: AnsiString; const N: AnsiString); begin end;
procedure TR.dep_008960F4(L: TObject; const N: AnsiString; X: Integer); begin end;
function TX.dep_008394E8(P: TR): Boolean; begin Result := False; end;
function TX.M1(P: TR): Boolean;
begin
  Result := False;
  if dep_008394E8(P) then begin
    P.dep_00895DFC(FC, 'RandomDecal');
    P.dep_00895F6C(F10, 'DefaultDecalName');
    P.dep_00895DFC(F14, 'AutoDestroyDecal');
    P.dep_008960F4(F18, 'DecalLibraryNames', 0);
    Result := True;
  end;
end;
end.
