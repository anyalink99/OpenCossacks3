unit GB007CEF24;
interface
type
TW007CEF24_0 = class;
TV007CEF24 = class;
TW007CEF24_0 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Boolean;
  Pad1: array[0..62] of Byte;
  F68: Double;
  procedure dep_0081FDCC(P0: Integer);
  procedure dep_0081FB94;
  procedure dep_0081FAA0(P0: Byte);
end;
TV007CEF24 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TW007CEF24_0;
  procedure dep_007CE44C(P0: Integer);
  procedure dep_007CED58;
  procedure sub_007CEF24(A: TW007CEF24_0);
end;
implementation
procedure TW007CEF24_0.dep_0081FDCC(P0: Integer);
begin end;
procedure TW007CEF24_0.dep_0081FB94;
begin end;
procedure TW007CEF24_0.dep_0081FAA0(P0: Byte);
begin end;
procedure TV007CEF24.dep_007CE44C(P0: Integer);
begin end;
procedure TV007CEF24.dep_007CED58;
begin end;
procedure TV007CEF24.sub_007CEF24(A: TW007CEF24_0);
begin
  if F98 <> A then Exit;
  F98.F68 := 0;
  dep_007CE44C(0);
  if F98.F28 then begin
F98.dep_0081FDCC(0);
end;
  F98.dep_0081FB94;
  dep_007CED58;
  F98.dep_0081FAA0(1);
  F98 := nil;
end;
end.
