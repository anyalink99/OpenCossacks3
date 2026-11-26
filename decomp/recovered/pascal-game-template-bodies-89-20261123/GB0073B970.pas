unit GB0073B970;
interface
type
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
  procedure dep_0089DE54(I: Integer);
end;
TX = class(TObject)
  F4: TL;
  procedure sub_0073B970(I: Integer);
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TX.sub_0073B970(I: Integer);
var O: TObject;
begin
  if (I >= 0) and (I < F4.FC) then begin
    O := F4.dep_0089DF30(I);
    F4.dep_0089DE54(I);
    O.Destroy;
  end;
end;
end.
