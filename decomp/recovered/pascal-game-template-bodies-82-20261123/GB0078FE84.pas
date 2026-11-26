unit GB0078FE84;
interface
type
TX = class;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  procedure dep_0089DF80(I: Integer; P: TObject);
end;
TT = class(TObject) end;
TD0078E4C0 = class(TT) constructor dep_0078E4C0(O: TX); end;
TD0078E4C0C = class of TD0078E4C0;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TL;
  function sub_0078FE84(I: Integer): TT;
end;
var dep_00789980: TD0078E4C0C;
implementation
procedure TL.dep_0089DF80(I: Integer; P: TObject); begin end;
constructor TD0078E4C0.dep_0078E4C0(O: TX); begin end;
function TX.sub_0078FE84(I: Integer): TT;
begin
  if (I >= 0) and (I <= F30.FC) then begin
    Result := dep_00789980.dep_0078E4C0(Self);
    F30.dep_0089DF80(I, Result);
  end else
    Result := nil;
end;
end.
