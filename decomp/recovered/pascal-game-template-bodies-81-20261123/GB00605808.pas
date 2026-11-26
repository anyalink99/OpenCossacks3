unit GB00605808;
interface
type
TItem = class(TObject)
  procedure V0; virtual; procedure V1; virtual;
  procedure V2(Source: TItem); virtual;
end;
TL = class(TObject)
  function dep_00604B34(I: Integer): TItem;
end;
TC00604390 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TL;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  Pad1: array[0..$35-$28-1] of Byte;
  F35: Byte;
  procedure dep_00604FD4;
  function dep_006057E8: Integer;
  function dep_0060588C: TItem;
  procedure Assign(Source: TObject);
end;
implementation
procedure TItem.V0; begin end; procedure TItem.V1; begin end;
procedure TItem.V2(Source: TItem); begin end;
function TL.dep_00604B34(I: Integer): TItem; begin Result := nil; end;
procedure TC00604390.dep_00604FD4; begin end;
function TC00604390.dep_006057E8: Integer; begin Result := 0; end;
function TC00604390.dep_0060588C: TItem; begin Result := nil; end;
procedure TC00604390.Assign(Source: TObject);
var I: Integer;
begin
  if Source is TC00604390 then begin
    dep_00604FD4;
    for I := 0 to TC00604390(Source).dep_006057E8 - 1 do begin
      dep_0060588C;
      with TC00604390(Source) do begin
        Self.F14.dep_00604B34(I).V2(F14.dep_00604B34(I));
        Self.F18 := F18;
        Self.F1C := F1C;
        Self.F20 := F20;
        Self.F24 := F24;
        Self.F35 := F35;
      end;
    end;
  end;
end;
end.
