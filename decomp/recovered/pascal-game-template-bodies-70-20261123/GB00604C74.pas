unit GB00604C74;
interface
type
TW00604C74_0 = class(TObject)
  procedure dep_0042C238(V: Integer);
  procedure dep_0042BA14(V: Boolean);
  procedure dep_0042DA78(const V: AnsiString);
  procedure dep_0042C0E4(V: Extended);
  procedure dep_0042B928(const Buf; Count: Integer);
end;
TW00604C74_2 = class(TObject)
  procedure dep_0060487C(W: TW00604C74_0);
end;
TW00604C74_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00604B34(I: Integer): TW00604C74_2;
end;
TV00604C74 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Boolean;
  F11: Byte;
  Pad1: array[0..1] of Byte;
  F14: TW00604C74_1;
  F18: Double;
  F20: Double;
  F28: Double;
  Pad2: array[0..3] of Byte;
  F34: Boolean;
  F35: Boolean;
  Pad3: array[0..1] of Byte;
  F38: AnsiString;
  Pad4: array[0..27] of Byte;
  F58: Integer;
  procedure sub_00604C74(W: TW00604C74_0);
end;
implementation
procedure TW00604C74_0.dep_0042C238(V: Integer);
begin end;
procedure TW00604C74_0.dep_0042BA14(V: Boolean);
begin end;
procedure TW00604C74_0.dep_0042DA78(const V: AnsiString);
begin end;
procedure TW00604C74_0.dep_0042C0E4(V: Extended);
begin end;
procedure TW00604C74_0.dep_0042B928(const Buf; Count: Integer);
begin end;
procedure TW00604C74_2.dep_0060487C(W: TW00604C74_0);
begin end;
function TW00604C74_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00604C74_1.dep_00604B34(I: Integer): TW00604C74_2;
begin Result := nil; end;
procedure TV00604C74.sub_00604C74(W: TW00604C74_0);
var B: Boolean; I: Integer;
begin
  W.dep_0042C238(0);
  B := (F14.dep_00425DDC > 0) or F35 or (F58 <> -1) or F10 or (F11 <> 1);
  W.dep_0042BA14(B);
  if B then begin
    W.dep_0042DA78(F38);
    W.dep_0042C0E4(F18);
    W.dep_0042C0E4(F20);
    W.dep_0042C0E4(F28);
    W.dep_0042BA14(F34);
    W.dep_0042BA14(F35);
    W.dep_0042C238(F58);
    W.dep_0042B928(F11, 1);
    W.dep_0042C238(F14.dep_00425DDC);
    for I := 0 to F14.dep_00425DDC - 1 do
      F14.dep_00604B34(I).dep_0060487C(W);
    W.dep_0042BA14(F10);
  end;
end;
end.
