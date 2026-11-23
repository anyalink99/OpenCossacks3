unit GB0078EE04;
interface
type
TW0078EE04_0 = class;
TV0078EE04 = class;
TW0078EE04_2 = class;
TW0078EE04_0 = class(TObject)

end;
TV0078EE04 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
  Pad1: array[0..3] of Byte;
  F30: TW0078EE04_2;
  function sub_0078EE04: Integer;
end;
TW0078EE04_2 = class(TObject)
  function dep_007C0190: Integer;
end;
procedure dep_007B15D8(P0: TObject; P1: Integer);
implementation
function TW0078EE04_2.dep_007C0190: Integer;
begin Result := 0; end;
procedure dep_007B15D8(P0: TObject; P1: Integer);
begin end;
function TV0078EE04.sub_0078EE04: Integer;
var L0: TW0078EE04_0;
begin
  L0 := TW0078EE04_0(F30.dep_007C0190);
  dep_007B15D8(L0, F28);
  Result := Integer(L0);
end;
end.
