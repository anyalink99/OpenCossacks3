unit GB0062A7FC;
interface
type
TW0062A7FC_0 = class;
TV0062A7FC = class;
TW0062A7FC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0062A7FC = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  procedure sub_0062A7FC(A: TW0062A7FC_0; B: Byte);
end;
implementation
function TW0062A7FC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0062A7FC.sub_0062A7FC(A: TW0062A7FC_0; B: Byte);
begin
  if not A.dep_0040BE30('CleanOnDestroy') then Exit;
  F10 := B;
end;
end.
