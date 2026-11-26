unit GB0089E1D0;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: PChar;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  procedure dep_0089E0C8(A: Integer);
  procedure dep_0089E0F0(A: Integer);
  procedure dep_0089D79C(Source: TObject);
  procedure sub_0089E1D0(Source: TObject);
end;
var dep_0089D1DC: TClass;
implementation
procedure TX.dep_0089E0C8(A: Integer); begin end;
procedure TX.dep_0089E0F0(A: Integer); begin end;
procedure TX.dep_0089D79C(Source: TObject); begin end;
procedure TX.sub_0089E1D0(Source: TObject);
begin
  if Source.ClassType = dep_0089D1DC then
    with TX(Source) do begin
      Self.F18 := F18;
      Self.F14 := F14;
      Self.dep_0089E0C8(F10);
      Self.dep_0089E0F0(FC);
      Move(F8^, Self.F8^, Self.FC * 4);
    end
  else
    dep_0089D79C(Source);
end;
end.
