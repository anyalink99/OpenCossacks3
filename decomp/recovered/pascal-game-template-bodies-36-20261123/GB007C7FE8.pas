unit GB007C7FE8;
interface
type
TV007C7FE8 = class;
TW007C7FE8_1 = class;
TV007C7FE8 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  Pad1: array[0..187] of Byte;
  F10C: Byte;
  Pad2: array[0..138] of Byte;
  F198: TW007C7FE8_1;
  F19C: Boolean;
  procedure dep_007C7F3C;
  procedure dep_004CB948(P0: Integer);
  procedure sub_007C7FE8(A: Integer);
end;
TW007C7FE8_1 = class(TObject)
  procedure dep_0082BBF0;
end;
implementation
procedure TV007C7FE8.dep_007C7F3C;
begin end;
procedure TV007C7FE8.dep_004CB948(P0: Integer);
begin end;
procedure TW007C7FE8_1.dep_0082BBF0;
begin end;
procedure TV007C7FE8.sub_007C7FE8(A: Integer);
begin
  if A = F44 then begin
if F19C then begin
F198.dep_0082BBF0;
end;
dep_007C7F3C;
end else begin
if (A = F48) or (A = F4C) then begin
F10C := 1;
end;
end;
  dep_004CB948(A);
end;
end.
