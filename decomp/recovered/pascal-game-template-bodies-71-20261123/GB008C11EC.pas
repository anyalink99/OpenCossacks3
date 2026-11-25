unit GB008C11EC;
interface
type
TW1 = class(TObject)
  Pad0: array[0..551] of Byte;
  F22C: Integer;
end;
TW2 = class(TObject)
  function dep_00866CF0: Integer;
  function dep_00866E6C(I: Integer): TObject;
  function dep_00866B98(I: Integer): TObject;
end;
TD0042861C = class(TObject)
  F4: Integer;
  constructor dep_0042861C(AOwner: TObject);
end;
TD0042861CC = class of TD0042861C;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_00899DBC(A, B: Integer; C, D: TObject; E, F, G, H: Integer): Integer;
  procedure dep_00899ADC(Y: TD0042861C);
end;
TD008986C0C = class of TD008986C0;
TW5 = class(TObject)
  Pad0: array[0..787] of Byte;
  F318: Double;
  procedure dep_0089EDDC(I: Integer);
  procedure dep_00479174;
end;
TW6 = class(TObject)
  procedure dep_0070A2BC(A, B: Integer);
end;
TV008C11EC = class(TObject)
  Pad0: array[0..755] of Byte;
  F2F8: TW1;
  Pad1: array[0..11] of Byte;
  F308: TW2;
  procedure sub_008C11EC(Sender: TObject);
end;
var dep_00894E68: TD008986C0C; dep_00422D78: TD0042861CC;
function dep_00705944: TW6;
function dep_0089ED84: TW5;
procedure dep_00440B90(const S: AnsiString);
implementation
function TW2.dep_00866CF0: Integer; begin Result := 0; end;
function TW2.dep_00866E6C(I: Integer): TObject; begin Result := nil; end;
function TW2.dep_00866B98(I: Integer): TObject; begin Result := nil; end;
constructor TD0042861C.dep_0042861C(AOwner: TObject); begin end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_00899DBC(A, B: Integer; C, D: TObject; E, F, G, H: Integer): Integer; begin Result := 0; end;
procedure TD008986C0.dep_00899ADC(Y: TD0042861C); begin end;
procedure TW5.dep_0089EDDC(I: Integer); begin end;
procedure TW5.dep_00479174; begin end;
procedure TW6.dep_0070A2BC(A, B: Integer); begin end;
function dep_00705944: TW6; begin Result := nil; end;
function dep_0089ED84: TW5; begin Result := nil; end;
procedure dep_00440B90(const S: AnsiString); begin end;
procedure TV008C11EC.sub_008C11EC(Sender: TObject);
var Row: Integer; L: TW2; A, B: TObject; Frm: TD008986C0; Y: TD0042861C;
begin
  Row := F2F8.F22C - 1;
  L := F308;
  if (L <> nil) and (Row >= 0) and (Row < L.dep_00866CF0) then begin
    A := F308.dep_00866E6C(Row);
    B := F308.dep_00866B98(Row);
    if (A <> nil) and (B <> nil) then begin
      Frm := dep_00894E68.dep_008986C0;
      dep_00705944.dep_0070A2BC(Frm.dep_00899DBC(0, 0, A, B, 1, 0, 0, 0), 0);
      Y := dep_00422D78.dep_0042861C(nil);
      Frm.dep_00899ADC(Y);
      dep_0089ED84.dep_0089EDDC(Y.F4);
      dep_0089ED84.F318 := 0;
      dep_0089ED84.dep_00479174;
      Frm.Free;
      Y.Free;
    end else
      dep_00440B90('<undeclared>');
  end else
    dep_00440B90('<undeclared>');
end;
end.
