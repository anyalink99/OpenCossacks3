unit GB007A8E94;
interface
type
TV007A8E94 = class;
TV007A8E94 = class(TObject) Pad0: array[0..471] of Byte; FI: Integer; Pad1: array[0..3] of Byte; FA: AnsiString; FB: AnsiString; procedure dep_007A8EDC(const B, A: AnsiString); function sub_007A8E94: Integer; end;
implementation
procedure TV007A8E94.dep_007A8EDC(const B, A: AnsiString);
begin end;
function TV007A8E94.sub_007A8E94: Integer;
begin if (FI = 0) and (Length(FB) > 0) and (Length(FA) > 0) then dep_007A8EDC(FB, FA); Result := FI; end;
end.
