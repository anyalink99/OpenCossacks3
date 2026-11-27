unit GB006542CC;
interface
type
TF = class(TObject)
  function dep_007D1824: Byte;
  function dep_007D5D0C: Integer;
end;
TU = class(TObject)
  Pad: array[4..$A7] of Byte;
  FA8: Pointer;
  PadAC: array[$AC..$CB] of Byte;
  FCC: TF;
  function dep_007CE3C0: Integer;
  function dep_007CE3CC(I: Integer): TU;
  function dep_007C7EAC: Boolean;
  function dep_007CC808(E: TU; S: Single): Integer;
end;
procedure Outer(R1, R2, R3: Integer; S1C, S18: Integer; S14: Byte; S10, SC, S8: Integer);
function dep_0078EB78(A, B: Pointer): Boolean;
implementation
function TF.dep_007D1824: Byte; begin Result := 0; end;
function TF.dep_007D5D0C: Integer; begin Result := 0; end;
function TU.dep_007CE3C0: Integer; begin Result := 0; end;
function TU.dep_007CE3CC(I: Integer): TU; begin Result := nil; end;
function TU.dep_007C7EAC: Boolean; begin Result := False; end;
function TU.dep_007CC808(E: TU; S: Single): Integer; begin Result := 0; end;
function dep_0078EB78(A, B: Pointer): Boolean; begin Result := False; end;
procedure Outer(R1, R2, R3: Integer; S1C, S18: Integer; S14: Byte; S10, SC, S8: Integer);
  function sub_006542CC(O: TU; P2: Pointer; P3: TU): Boolean;
  var Mask: Integer; L14: Pointer; I: Integer; E: TU; J: Integer;
  begin
    Result := True;
    if O.FCC.dep_007D1824 <> S14 then Exit;
    if O.dep_007CE3C0 <= S18 then Exit;
    Mask := O.FCC.dep_007D5D0C and $7F;
    for I := O.dep_007CE3C0 - 1 downto 0 do begin
      E := O.dep_007CE3CC(I);
      J := I;
      L14 := E.FA8;
      if (E <> P3) and E.dep_007C7EAC and ((L14 = P2) or dep_0078EB78(P2, L14)) and
        (E.FCC.dep_007D1824 = S14) and ((O.dep_007CC808(E, SC) and $7F) = Mask) and
        ((E.dep_007CC808(O, SC) and $7F) <> S1C) then begin
        Result := False;
        Exit;
      end;
    end;
  end;
begin
  sub_006542CC(nil, nil, nil);
end;
end.
