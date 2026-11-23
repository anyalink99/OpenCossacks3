unit GB008CEF20;
interface
type
TV008CEF20 = class;
TV008CEF20 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0048B57C: Integer;
  procedure dep_00475C28(P0: Integer);
  procedure sub_008CEF20;
end;
implementation
function TV008CEF20.dep_0048B57C: Integer;
begin Result := 0; end;
procedure TV008CEF20.dep_00475C28(P0: Integer);
begin end;
procedure TV008CEF20.sub_008CEF20;
begin
  if dep_0048B57C < 30 then begin
dep_00475C28(FC);
Exit;
end;
  FC := dep_0048B57C;
  dep_00475C28(20);
end;
end.
