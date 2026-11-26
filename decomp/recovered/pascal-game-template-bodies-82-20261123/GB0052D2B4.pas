unit GB0052D2B4;
interface
type
TR = packed record Data: array[0..55] of Byte; K: Byte; end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00529208(const R: TR): Boolean;
  function sub_0052D2B4: Boolean;
end;
procedure dep_005290BC(var R: TR);
implementation
function TX.dep_00529208(const R: TR): Boolean; begin Result := False; end;
procedure dep_005290BC(var R: TR); begin end;
{$W+}
function TX.sub_0052D2B4: Boolean;
var R: TR;
begin
  Result := False;
  if FC > 0 then begin
    dep_005290BC(R);
    R.K := 5;
    if dep_00529208(R) then begin
      Dec(FC);
      Result := True;
    end;
  end;
end;
end.
