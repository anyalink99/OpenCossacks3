unit GB00805244;
interface
type
TA = class(TObject)
  procedure dep_00803150(B: Boolean);
end;
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): TA;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TL;
  procedure sub_00805244;
end;
implementation
procedure TA.dep_00803150(B: Boolean); begin end;
function TL.dep_0089DF30(I: Integer): TA; begin Result := nil; end;
procedure TX.sub_00805244;
begin
  while FA0.FC > 0 do FA0.dep_0089DF30(FA0.FC - 1).dep_00803150(False);
end;
end.
