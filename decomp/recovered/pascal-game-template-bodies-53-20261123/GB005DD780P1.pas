unit GB005DD780P1;
interface
type TD008986C0 = class(TObject) constructor dep_008986C0; end; TD008986C0C = class of TD008986C0;
type
TW005DD780_0 = class;
TV005DD780 = class;
TW005DD780_3 = class;
TW005DD780_4 = class;
TW005DD780_0 = class(TObject)

end;
TV005DD780 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005DD52C(P0: Integer): TW005DD780_3;
  procedure sub_005DD780(A: Integer);
end;
TW005DD780_3 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
end;
TW005DD780_4 = class(TObject)

end;
var dep_00894E68: TD008986C0C;
function dep_00899DBC(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer): Integer;
procedure dep_00895F10(P0: TObject; var P1; const P2: AnsiString);
procedure dep_00895E58(P0: TObject; var P1; const P2: AnsiString);
procedure dep_00899ADC(P0: TObject; P1: Integer);
implementation
constructor TD008986C0.dep_008986C0;
begin end;
function TV005DD780.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005DD780.dep_005DD52C(P0: Integer): TW005DD780_3;
begin Result := nil; end;
function dep_00899DBC(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer): Integer;
begin Result := 0; end;
procedure dep_00895F10(P0: TObject; var P1; const P2: AnsiString);
begin end;
procedure dep_00895E58(P0: TObject; var P1; const P2: AnsiString);
begin end;
procedure dep_00899ADC(P0: TObject; P1: Integer);
begin end;
procedure TV005DD780.sub_005DD780(A: Integer);
var S8: TW005DD780_0; L0: Integer; I1: Integer; L3: TW005DD780_4; L2: TW005DD780_3;
begin
  S8 := TW005DD780_0(dep_00894E68.dep_008986C0);
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
L2 := dep_005DD52C(I1);
L3 := TW005DD780_4(dep_00899DBC(S8, 0, 0, 0, 0));
dep_00895F10(L3, L2.FC, 'StartAngle');
dep_00895F10(L3, L2.F10, 'EndAngle');
dep_00895E58(L3, L2.F14, 'Tag');
end;
  dep_00899ADC(S8, A);
  S8.Free;
end;
end.
