unit GB0085A808I0;
interface
type
TW0085A808_0 = class;
TV0085A808 = class;
TW0085A808_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): Integer;
end;
TV0085A808 = class(TObject)
  F4: TW0085A808_0;
  procedure sub_0085A808;
end;
procedure dep_0085A144(P0: Integer);
implementation
function TW0085A808_0.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_0085A144(P0: Integer);
begin end;
procedure TV0085A808.sub_0085A808;
var I1: Integer;
begin
  for I1 := 0 to ((F4.FC) - 1) do begin
dep_0085A144(F4.dep_0089DF30(I1));
end;
end;
end.
