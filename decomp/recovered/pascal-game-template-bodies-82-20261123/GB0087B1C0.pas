unit GB0087B1C0;
interface
type
TEv = procedure(Sender: TObject; P: Integer; var V: Single) of object;
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Single;
  Pad1: array[0..$120-$40-1] of Byte;
  F120: TEv;
  function sub_0087B1C0(P: Integer): Single;
end;
implementation
function TX.sub_0087B1C0(P: Integer): Single;
var V: Single;
begin
  if Assigned(F120) then begin
    F120(Self, P, V);
    Result := V + F3C;
  end else
    Result := F3C;
end;
end.
