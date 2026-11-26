unit GB00868580;
interface
type
TQ = class(TObject)
  function dep_004D1860: Integer;
end;
TR = class(TObject)
  Pad: array[4..$4F] of Byte;
  F50: TQ;
end;
TH = class(TObject)
  Pad: array[4..$1B] of Byte;
  F1C: Single;
  F20: Single;
end;
TX = class(TObject)
  Pad: array[4..$43] of Byte;
  F44: TH;
  Pad2: array[$48..$5B] of Byte;
  F5C: TR;
  Pad3: array[$60..$A7] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad4: array[$B0..$F3] of Byte;
  FF4: Single;
  FF8: Single;
  function sub_00868580(A: Integer): Integer;
end;
function dep_004A6A5C(S: Single): Integer;
implementation
function TQ.dep_004D1860: Integer; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function TX.sub_00868580(A: Integer): Integer;
begin
  Result := 0;
  case A and $7F of
    0: Result := 0;
    2: Result := F5C.F50.dep_004D1860 div 2;
    1: Result := F5C.F50.dep_004D1860;
    3: Result := F5C.F50.dep_004D1860;
    4: Result := dep_004A6A5C(F44.F1C);
    6: Result := dep_004A6A5C((FA8 div 2) * FF4 + F44.F1C);
    5: Result := dep_004A6A5C(FA8 * FF4 + F44.F1C);
    7: Result := dep_004A6A5C(FA8 * FF4 + F44.F1C);
  end;
end;
end.
