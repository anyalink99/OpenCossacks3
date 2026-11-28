unit GB007361B4;
interface
type
TR = class(TObject)
  procedure dep_0076D49C(A: TObject; P: Pointer);
end;
TO2 = class(TObject)
  Pad: array[0..$74-5] of Byte;
  F74: Byte;
  function dep_00710248: TR;
  procedure dep_0071749C;
end;
TX = class(TObject)
  Pad: array[0..$70-5] of Byte;
  F70: TO2;
  procedure dep_00736BB4(P: Pointer);
  procedure sub_007361B4(P: Pointer);
end;
procedure dep_008CECB0(const S: AnsiString; var R: AnsiString);
implementation
procedure TR.dep_0076D49C(A: TObject; P: Pointer); begin end;
function TO2.dep_00710248: TR; begin Result := nil; end;
procedure TO2.dep_0071749C; begin end;
procedure TX.dep_00736BB4(P: Pointer); begin end;
procedure dep_008CECB0(const S: AnsiString; var R: AnsiString); begin end;
procedure TX.sub_007361B4(P: Pointer);
var S: AnsiString; O: TO2;
begin
  P := P;
  try
    dep_00736BB4(P);
    O := F70;
    if O.F74 = 2 then O.dep_00710248.dep_0076D49C(Self, P);
  except
    dep_008CECB0('OnException: DoLanTerminated', S);
    F70.dep_0071749C;
  end;
end;
end.
