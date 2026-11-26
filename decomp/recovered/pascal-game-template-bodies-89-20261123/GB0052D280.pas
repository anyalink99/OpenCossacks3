unit GB0052D280;
interface
type
TR = record Pad: array[0..$37] of Byte; F38: Byte; end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00529208(const R: TR): Boolean;
  function sub_0052D280: Boolean;
end;
procedure dep_005290BC(var R: TR);
implementation
procedure dep_005290BC(var R: TR); begin end;
function TX.dep_00529208(const R: TR): Boolean; begin Result := False; end;
function TX.sub_0052D280: Boolean;
var R: TR; RA: Pointer absolute R;
begin
  Result := False;
  dep_005290BC(R);
  R.F38 := 4;
  if dep_00529208(R) then begin
    Inc(FC);
    Result := True;
  end;
end;
end.
