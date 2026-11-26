unit GB0088A260;
interface
type
TT = record
  D: Double;
  T: Double;
end;
TOb = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Pointer;
  Pad1: array[0..$2C-$14-1] of Byte;
  F2C: Single;
  Pad2: array[0..$33-$30-1] of Byte;
  F33: Boolean;
  F34: Boolean;
  Pad3: array[0..$38-$35-1] of Byte;
  F38: Double;
  Pad4: array[0..$44-$40-1] of Byte;
  F44: Single;
  F48: Byte;
  Pad5: array[0..$4C-$49-1] of Byte;
  F4C: Single;
  F50: Single;
  F54: Integer;
  F58: Single;
  function dep_004CC5C8: TOb;
  procedure dep_0088A3F4(N: Integer; T: Double);
  procedure dep_0088A694(N: Integer; T: Double; A, B: Single);
  procedure dep_0088A56C(N: Integer; T: Double; A, B: Single);
  procedure sub_0088A260(const P: TT);
end;
function dep_004A698C(S: Single): Integer;
implementation
function TX.dep_004CC5C8: TOb; begin Result := nil; end;
procedure TX.dep_0088A3F4(N: Integer; T: Double); begin end;
procedure TX.dep_0088A694(N: Integer; T: Double; A, B: Single); begin end;
procedure TX.dep_0088A56C(N: Integer; T: Double; A, B: Single); begin end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_0088A260(const P: TT);
var N: Integer;
begin
  if F33 and (F10 <> nil) and (F2C > 0) and (dep_004CC5C8.F64 or not F34) then begin
    F38 := F38 + P.D;
    if F58 > 0 then begin
      if not (F38 > F58) then Exit;
      F38 := 0;
      F58 := 0;
    end;
    if F38 > F2C then begin
      N := dep_004A698C((F38 - F2C) / F2C);
      case F48 of
        0: dep_0088A3F4(N, P.T);
        1: dep_0088A694(N * F54, P.T, F4C, F50);
        2: dep_0088A56C(N * F54, P.T, F4C, F50);
      end;
      F38 := F38 - N * F2C;
    end;
    if F44 > 0 then begin
      F44 := F44 - P.D;
      if not (F44 > 0) then Free;
    end;
  end;
end;
end.
