unit GB005994E0;
interface
type
TL = class(TObject)
  function dep_00424D50(I: Integer): TObject;
  procedure dep_00424BF0(I: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  function dep_00597FBC: Integer;
  procedure sub_005994E0(I: Integer);
end;
implementation
function TL.dep_00424D50(I: Integer): TObject; begin Result := nil; end;
procedure TL.dep_00424BF0(I: Integer); begin end;
function TX.dep_00597FBC: Integer; begin Result := 0; end;
procedure TX.sub_005994E0(I: Integer);
begin
  if (I >= 0) and (I < dep_00597FBC) then begin
    FC.dep_00424D50(I).Free;
    FC.dep_00424BF0(I);
  end;
end;
end.
