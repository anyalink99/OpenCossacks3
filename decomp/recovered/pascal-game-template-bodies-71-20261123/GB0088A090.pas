unit GB0088A090;
{$G+}
interface
uses GC0088A090;
type
TR = class(TObject)
  function dep_0042A020: Integer;
  function dep_0042AD70: AnsiString;
  function dep_00429E04: Single;
  function dep_00429E48: Single;
  function dep_0042955C: Boolean;
end;
TW1 = class(TObject)
  procedure dep_008909D0(R: TR);
end;
TV0088A090 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TObject;
  Pad1: array[0..3] of Byte;
  F18: TW1;
  F1C: TW1;
  F20: TW1;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Byte;
  F31: Byte;
  F32: Byte;
  F33: Boolean;
  F34: Boolean;
  Pad2: array[0..10] of Byte;
  F40: Single;
  F44: Single;
  F48: Byte;
  Pad3: array[0..2] of Byte;
  F4C: Single;
  F50: Single;
  F54: Integer;
  F58: Single;
  procedure dep_00889330(R: TR);
  function dep_004CC5C8: TObject;
  procedure dep_0088935C(O: TObject);
  procedure sub_0088A090(R: TR);
end;
implementation
function TR.dep_0042A020: Integer; begin Result := 0; end;
function TR.dep_0042AD70: AnsiString; begin Result := ''; end;
function TR.dep_00429E04: Single; begin Result := 0; end;
function TR.dep_00429E48: Single; begin Result := 0; end;
function TR.dep_0042955C: Boolean; begin Result := False; end;
procedure TW1.dep_008909D0(R: TR); begin end;
procedure TV0088A090.dep_00889330(R: TR); begin end;
function TV0088A090.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TV0088A090.dep_0088935C(O: TObject); begin end;
procedure TV0088A090.sub_0088A090(R: TR);
var S: AnsiString; P: TP88;
begin
  dep_00889330(R);
  R.dep_0042A020;
  S := R.dep_0042AD70;
  if (S <> '') and (dep_004CC5C8 <> nil) and (dep_008F4D4C <> nil) then begin
    P := dep_008F4D4C.dep_0076046C(S);
    if (P <> nil) and (P.F10 <> nil) and (P.F10 <> F10) and (P.dep_0075F3C0 = 1) then dep_0088935C(P.F10);
  end;
  F18.dep_008909D0(R);
  F1C.dep_008909D0(R);
  F20.dep_008909D0(R);
  F24 := R.dep_00429E04;
  F28 := R.dep_00429E04;
  F2C := R.dep_00429E04;
  F30 := R.dep_0042A020;
  F32 := R.dep_0042A020;
  F33 := R.dep_0042955C;
  F40 := R.dep_00429E04;
  F34 := R.dep_0042955C;
  F31 := R.dep_0042A020;
  F44 := R.dep_00429E48;
  F48 := R.dep_0042A020;
  F4C := R.dep_00429E48;
  F50 := R.dep_00429E48;
  F54 := R.dep_0042A020;
  F58 := R.dep_00429E48;
end;
end.
