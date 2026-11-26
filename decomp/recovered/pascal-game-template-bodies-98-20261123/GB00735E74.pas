unit GB00735E74;
interface
type TX = class;
TP = class(TObject)
  procedure dep_0076D394(X: TX; A: Integer);
end;
TO2 = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Byte;
  function dep_00710248: TP;
  procedure dep_0071749C;
end;
TX = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TO2;
  procedure dep_00736B0C(A: Integer);
  procedure sub_00735E74(A: Integer);
end;
function dep_008CECB0(const S: AnsiString): AnsiString;

implementation
procedure TP.dep_0076D394(X: TX; A: Integer); begin end;
function TO2.dep_00710248: TP; begin Result := nil; end;
procedure TO2.dep_0071749C; begin end;
procedure TX.dep_00736B0C(A: Integer); begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TX.sub_00735E74(A: Integer);
var SA: Pointer absolute Self; O: TO2;
begin
  A := A;
  try
    dep_00736B0C(A);
    O := F70;
    if O.F74 = 2 then O.dep_00710248.dep_0076D394(Self, A);
  except
    dep_008CECB0('OnException: DoLanClientConnect');
    F70.dep_0071749C;
  end;
end;
end.
