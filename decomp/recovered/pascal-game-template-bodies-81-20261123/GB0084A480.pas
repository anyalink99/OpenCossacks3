unit GB0084A480;
interface
type
TEv = procedure(Sender: TObject) of object;
TL = class(TObject)
  procedure dep_0084A20C(E: TEv);
end;
TS = class(TObject) public
  F4: Integer; F8: TL; FC, F10: Integer; F14, F18, F1C, F20: Integer; F24, F25, F26, F27, F28, F29: Byte;
  F2A, F2B: Byte; F2C: Integer; F30, F34: Integer;
  procedure dep_0084DBF4(A: Integer);
  procedure dep_0084DC04(A: TL);
  procedure dep_0084A5A0(Sender: TObject);
  procedure sub_0084A480(Src: TS);
end;
implementation
procedure TL.dep_0084A20C(E: TEv); begin end;
procedure TS.dep_0084DBF4(A: Integer); begin end;
procedure TS.dep_0084DC04(A: TL); begin end;
procedure TS.dep_0084A5A0(Sender: TObject); begin end;
procedure TS.sub_0084A480(Src: TS);
begin
  if Src = nil then Exit;
  dep_0084DBF4(Src.F4);
  dep_0084DC04(Src.F8);
  F8.dep_0084A20C(dep_0084A5A0);
  F1C := Src.F1C;
  F20 := Src.F20;
  F14 := Src.F14;
  F18 := Src.F18;
  F24 := Src.F24;
  F25 := Src.F25;
  F26 := Src.F26;
  F27 := Src.F27;
  F28 := Src.F28;
  F29 := Src.F29;
  F30 := Src.F30;
  F34 := Src.F34;
end;
end.
