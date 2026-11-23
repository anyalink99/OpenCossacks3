unit GB00565E18;
interface
type
TV00565E18 = class;
TW00565E18 = class;
TV00565E18 = class(TObject)  procedure sub_00565E18(P: TW00565E18); end;
TW00565E18 = class(TObject) FR: Integer;  end;
implementation
procedure TV00565E18.sub_00565E18(P: TW00565E18);
begin Dec(P.FR); if P.FR <= 0 then P.Free; end;
end.
