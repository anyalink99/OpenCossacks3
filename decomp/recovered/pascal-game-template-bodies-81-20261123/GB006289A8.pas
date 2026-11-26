unit GB006289A8;
interface
type
TR = record F0, F4: Integer; end;
TItem = record F0: Integer; F4: Integer; F8: TR; end;
PItem = ^TItem;
{$A1}
TC00613568 = class(TObject)
  Pad: array[0..$10-4-1] of Byte;
  F10: Byte;
  procedure dep_00629D24;
  function dep_00629F00: Integer;
  function dep_00629E8C(I: Integer): PItem;
  procedure dep_00629C6C(A: Integer; const R: TR);
  procedure dep_004C43E0(Source: TObject);
  procedure sub_006289A8(Source: TObject);
end;
{$A8}
implementation
procedure TC00613568.dep_00629D24; begin end;
function TC00613568.dep_00629F00: Integer; begin Result := 0; end;
function TC00613568.dep_00629E8C(I: Integer): PItem; begin Result := nil; end;
procedure TC00613568.dep_00629C6C(A: Integer; const R: TR); begin end;
procedure TC00613568.dep_004C43E0(Source: TObject); begin end;
procedure TC00613568.sub_006289A8(Source: TObject);
var I: Integer;
begin
  if Source is TC00613568 then
  begin
    dep_00629D24;
    with TC00613568(Source) do
    begin
      Self.F10 := F10;
      for I := 0 to dep_00629F00 - 1 do
        Self.dep_00629C6C(TC00613568(Source).dep_00629E8C(I).F4, TC00613568(Source).dep_00629E8C(I).F8);
    end;
  end;
  dep_004C43E0(Source);
end;
end.
