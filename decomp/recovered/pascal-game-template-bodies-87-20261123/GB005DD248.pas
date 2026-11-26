unit GB005DD248;
//keep ["TC005DCE18"]
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  procedure sub_005DD248(Source: TObject);
end;
TC005DCE18 = class(TX)
end;
implementation
procedure TX.sub_005DD248(Source: TObject);
begin
  if Source is TC005DCE18 then
    with TC005DCE18(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
    end;
end;
end.
