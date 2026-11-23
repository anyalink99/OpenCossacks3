unit GB0057A080;
interface
type
TV0057A080 = class;
TW0057A080_1 = class;
TV0057A080 = class(TObject)
  Pad0: array[0..548] of Byte;
  F229: Boolean;
  procedure sub_0057A080(A: TW0057A080_1);
end;
TW0057A080_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
procedure dep_00490778;
implementation
procedure dep_00490778;
begin end;
procedure TV0057A080.sub_0057A080(A: TW0057A080_1);
begin
  if F229 then begin
A.FC := 1;
Exit;
end;
  dep_00490778;
end;
end.
