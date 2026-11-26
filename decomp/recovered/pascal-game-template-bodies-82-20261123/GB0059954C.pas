unit GB0059954C;
interface
type
TD00597A3C = class(TObject)
  constructor dep_00597A3C(AOwner: TObject);
end;
TD00597A3CC = class of TD00597A3C;
TL = class(TObject)
  procedure dep_00424DCC(I: Integer; P: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  function dep_00597FBC: Integer;
  function sub_0059954C(I: Integer): TD00597A3C;
end;
var
  dep_00597700: TD00597A3CC;
implementation
constructor TD00597A3C.dep_00597A3C(AOwner: TObject); begin end;
procedure TL.dep_00424DCC(I: Integer; P: TObject); begin end;
function TX.dep_00597FBC: Integer; begin Result := 0; end;
function TX.sub_0059954C(I: Integer): TD00597A3C;
var T: TD00597A3C;
begin
  Self := Self; Self := Self;
  I := I;
  if (I >= 0) and (I < dep_00597FBC) then begin
    T := dep_00597700.dep_00597A3C(Self);
    FC.dep_00424DCC(I, T);
  end else
    T := nil;
  Result := T;
end;
end.
