unit GB0083E37C;
interface
type
TBooleanDynArray = array of Boolean;
TC008375F8 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Byte;
  Pad1: array[0..$14-$11-1] of Byte;
  F14: AnsiString;
  F18: TBooleanDynArray;
  procedure dep_00839454(Source: TObject);
  procedure Assign(Source: TObject);
end;
implementation
procedure TC008375F8.dep_00839454(Source: TObject); begin end;
procedure TC008375F8.Assign(Source: TObject);
begin
  dep_00839454(Source);
  if (Source <> nil) and (Source is TC008375F8) then
    with TC008375F8(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := nil;
      Self.F18 := Copy(F18, 0, Length(TC008375F8(Source).F18));
    end;
end;
end.
