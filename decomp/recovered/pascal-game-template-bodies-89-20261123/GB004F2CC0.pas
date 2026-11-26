unit GB004F2CC0;
{$G+}
interface
uses GC004F2CC0;
type
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Pointer;
  F1C: Integer;
  function dep_004F2C2C: Boolean;
  procedure sub_004F2CC0;
end;
procedure dep_004AFCCC(N: Integer); stdcall;
implementation
function TX.dep_004F2C2C: Boolean; begin Result := False; end;
procedure dep_004AFCCC(N: Integer); begin end;
procedure TX.sub_004F2CC0;
begin
  if dep_004F2C2C then begin
    dep_00902A14(F1C * 48, F18);
    dep_004AFCCC($851D);
  end;
end;
end.
