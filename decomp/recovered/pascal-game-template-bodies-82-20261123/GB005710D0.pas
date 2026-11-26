unit GB005710D0;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  function sub_005710D0: Integer;
end;
implementation
function TX.sub_005710D0: Integer;
begin
  Result := 0;
  if FC = 1 then begin
    case F10 of
      8: Result := $1100;
      16: Result := $1101;
    end;
  end else
    case F10 of
      8: Result := $1102;
      16: Result := $1103;
    end;
end;
end.
