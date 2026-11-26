unit GB005F57B8;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14(B: Boolean); virtual;
  procedure V15(const S: AnsiString; B: Integer); virtual;
  procedure dep_0053E5C8(const A: WideString; B: Integer);
end;
TXGuiComboBox = class(TObject)
  Pad0: array[0..$270-5] of Byte;
  F270: TV;
  F274: Integer;
  Pad1: array[0..$2A8-$278-1] of Byte;
  F2A8: TV;
  Pad2: array[0..$2B4-$2AC-1] of Byte;
  F2B4: Boolean;
  function dep_005F5AE4: Integer;
  procedure sub_005F57B8(const A: WideString; B: Integer);
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14(B: Boolean); begin end;
procedure TV.V15(const S: AnsiString; B: Integer); begin end;
procedure TV.dep_0053E5C8(const A: WideString; B: Integer); begin end;
function TXGuiComboBox.dep_005F5AE4: Integer; begin Result := 0; end;
procedure TXGuiComboBox.sub_005F57B8(const A: WideString; B: Integer);
begin
  if F2B4 then
    F270.dep_0053E5C8(A, B)
  else
    F270.V15(A, B);
  F2A8.V14(dep_005F5AE4 > F274);
end;
end.
