unit GB00735F44;
//va=735F44
//size=166
//sym=TX.sub_00735F44
//keep=@TX.sub_00735F44
interface
type
TR = class(TObject)
  procedure dep_0076D418(S: TObject; P: Pointer);
end;
TOo = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Byte;
  function dep_00710248: TR;
  procedure dep_0071749C;
end;
TX = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TOo;
  procedure dep_00736B14(P: Pointer);
  procedure sub_00735F44(P: Pointer);
end;
function dep_008CECB0(const S: string): string;
implementation
procedure TR.dep_0076D418(S: TObject; P: Pointer); begin end;
function TOo.dep_00710248: TR; begin Result := nil; end;
procedure TOo.dep_0071749C; begin end;
procedure TX.dep_00736B14(P: Pointer); begin end;
function dep_008CECB0(const S: string): string; begin end;
procedure TX.sub_00735F44(P: Pointer);
var S: string; O: TOo;
begin
  P := P;
  try
    dep_00736B14(P);
    O := F70;
    if O.F74 = 2 then
      O.dep_00710248.dep_0076D418(Self, P);
  except
    S := dep_008CECB0('OnException: DoLanClientDisconnect');
    F70.dep_0071749C;
  end;
end;
end.
