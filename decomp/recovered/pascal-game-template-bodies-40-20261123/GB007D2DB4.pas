unit GB007D2DB4;
interface
type
TV007D2DB4 = class;
TW007D2DB4_1 = class;
TW007D2DB4_2 = class;
TW007D2DB4_3 = class;
TW007D2DB4_4 = class;
TW007D2DB4_5 = class;
TV007D2DB4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW007D2DB4_2;
  FC: TW007D2DB4_4;
  Pad1: array[0..55] of Byte;
  F48: Boolean;
  Pad2: array[0..230] of Byte;
  F130: TW007D2DB4_5;
  Pad3: array[0..39] of Byte;
  F15C: TW007D2DB4_1;
  procedure dep_007D5AC0;
  destructor Destroy; override;
end;
TW007D2DB4_1 = class(TObject)
  procedure dep_0074B78C(P0: Integer);
end;
TW007D2DB4_2 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: TW007D2DB4_3;
end;
TW007D2DB4_3 = class(TObject)
  procedure dep_007BFD38(P0: TObject; P1: Integer);
end;
TW007D2DB4_4 = class(TObject)

end;
TW007D2DB4_5 = class(TObject)

end;
implementation
procedure TV007D2DB4.dep_007D5AC0;
begin end;
procedure TW007D2DB4_1.dep_0074B78C(P0: Integer);
begin end;
procedure TW007D2DB4_3.dep_007BFD38(P0: TObject; P1: Integer);
begin end;
destructor TV007D2DB4.Destroy;
begin
  if F15C <> nil then begin
F15C.dep_0074B78C(0);
F15C := nil;
end;
  if (F48) and (F8.FAC <> nil) then begin
F8.FAC.dep_007BFD38(F8, 0);
F48 := False;
end;
  dep_007D5AC0;
  FC.Destroy;
  F130.Free;
  inherited Destroy;
end;
end.
