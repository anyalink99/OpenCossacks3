unit GB0073667C;
//va=73667C
//size=166
//sym=TX.sub_0073667C
//keep=@TX.sub_0073667C
interface
type
TR = class(TObject)
  procedure dep_0076D56C(S: TObject; P: Pointer);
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
  procedure dep_005BA714(P: Pointer);
  procedure sub_0073667C(P: Pointer);
end;
function dep_008CECB0(const S: string): string;
implementation
procedure TR.dep_0076D56C(S: TObject; P: Pointer); begin end;
function TOo.dep_00710248: TR; begin Result := nil; end;
procedure TOo.dep_0071749C; begin end;
procedure TX.dep_005BA714(P: Pointer); begin end;
function dep_008CECB0(const S: string): string; begin end;
procedure TX.sub_0073667C(P: Pointer);
var S: string; O: TOo;
begin
  P := P;
  try
    dep_005BA714(P);
    O := F70;
    if O.F74 = 2 then
      O.dep_00710248.dep_0076D56C(Self, P);
  except
    S := dep_008CECB0('OnException: DoLanOnCommand');
    F70.dep_0071749C;
  end;
end;
end.
