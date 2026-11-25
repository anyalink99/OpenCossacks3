unit GB00562988;
{$G+}
interface
uses GC00562988;
type
TS = set of 0..7;
TW17C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TW4 = class(TObject)
  Pad0: array[0..$177] of Byte;
  F17C: TW17C;
end;
TWI = class(TObject)
  procedure dep_0055E5E0(S: Single);
  procedure dep_0055E5B4(N: Integer);
end;
TW78 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0055E6AC(I: Integer): TWI;
end;
TW30 = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TQ;
end;
TW34 = class(TObject)
  procedure dep_00890C7C(const V: TQ3);
end;
TD0055F1D4 = class(TObject)
  Pad0: array[0..$2B] of Byte;
  F30: TW30;
  F34: TW34;
  Pad1: array[0..7] of Byte;
  F40: TS;
  Pad2: array[0..2] of Byte;
  F44: Single;
  Pad3: array[0..$17] of Byte;
  F60: Integer;
  Pad4: Byte;
  F65: Boolean;
  F66: Boolean;
  F67: Boolean;
  Pad5: array[0..$F] of Byte;
  F78: TW78;
  constructor dep_0055F1D4(AOwner: TW4);
  procedure dep_0055DEC4;
  procedure dep_0055F2B0(N: Integer);
  procedure dep_0055F2E8(S: Single);
  procedure dep_0055E198(B: Byte);
  procedure dep_0055F35C(S: Single);
  procedure dep_0055E218(B: Boolean);
  procedure dep_0055E228(S: Single);
end;
TD0055F1D4C = class of TD0055F1D4;
TV00562988 = class(TObject)
  F4: TW4;
  Pad0: array[0..$13] of Byte;
  F1C: TD0055F1D4;
  F20: Boolean;
  Pad1: array[0..2] of Byte;
  F24: Integer;
  procedure sub_00562988(Value: Boolean);
end;
var dep_0055C330: TD0055F1D4C;
implementation
procedure TWI.dep_0055E5E0(S: Single); begin end;
procedure TWI.dep_0055E5B4(N: Integer); begin end;
function TW78.dep_00425DDC: Integer; begin Result := 0; end;
function TW78.dep_0055E6AC(I: Integer): TWI; begin Result := nil; end;
procedure TW34.dep_00890C7C(const V: TQ3); begin end;
constructor TD0055F1D4.dep_0055F1D4(AOwner: TW4); begin end;
procedure TD0055F1D4.dep_0055DEC4; begin end;
procedure TD0055F1D4.dep_0055F2B0(N: Integer); begin end;
procedure TD0055F1D4.dep_0055F2E8(S: Single); begin end;
procedure TD0055F1D4.dep_0055E198(B: Byte); begin end;
procedure TD0055F1D4.dep_0055F35C(S: Single); begin end;
procedure TD0055F1D4.dep_0055E218(B: Boolean); begin end;
procedure TD0055F1D4.dep_0055E228(S: Single); begin end;
procedure TV00562988.sub_00562988(Value: Boolean);
begin
  if Value <> F20 then
    if Value then begin
      F20 := True;
      F24 := 0;
      if F1C <> nil then begin
        F1C.dep_0055DEC4;
        F1C.Free;
        F1C := nil;
      end;
      F1C := dep_0055C330.dep_0055F1D4(F4);
      F1C.F60 := F4.F17C.F8;
      F1C.dep_0055F2B0($40);
      F1C.dep_0055F2E8(1.5);
      if F1C.F78.dep_00425DDC > 0 then begin
        F1C.F78.dep_0055E6AC(0).dep_0055E5E0(0);
        F1C.F78.dep_0055E6AC(0).dep_0055E5B4(8);
      end;
      F1C.dep_0055E198(2);
      F1C.dep_0055F35C(1);
      F1C.F30.F18 := dep_008F58BC;
      F1C.F34.dep_00890C7C(dep_008F4A98);
      F1C.F40 := [1, 3];
      F1C.dep_0055E218(False);
      F1C.F44 := 0.3;
      F1C.F67 := True;
      F1C.F65 := True;
      F1C.F66 := True;
      F1C.dep_0055E228(0);
    end else begin
      F20 := False;
      if F1C <> nil then begin
        F1C.dep_0055DEC4;
        F1C.Free;
        F1C := nil;
      end;
    end;
end;
end.
