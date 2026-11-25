unit GB0056A364;
interface
type
TV0056A364 = class;
TQ = class(TObject)
  function dep_00567AB4: Boolean;
  procedure dep_00567A88(B: Boolean);
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
end;
TW = class(TObject)
  Pad0: array[0..147] of Byte;
  G98: TV0056A364;
  Pad1: array[0..71] of Byte;
  GE4: Integer;
  GE8: Integer;
  Pad2: array[0..3] of Byte;
  GF0: Integer;
  GF4: Integer;
  Pad3: array[0..11] of Byte;
  G104: Boolean;
  Pad4: array[0..30] of Byte;
  G124: Integer;
  Pad5: array[0..143] of Byte;
  G1B8: Integer;
  G1BC: TL;
  G1C0: TQ;
  function dep_0056554C: Integer;
end;
TEv = procedure(Sender: TObject; Old: TW) of object;
TV0056A364 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW;
  FA4: Integer;
  Pad1: array[0..3] of Byte;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  Pad2: array[0..15] of Byte;
  FD0: Boolean;
  Pad3: array[0..78] of Byte;
  F120: TEv;
  function sub_0056A364(I: Integer): Boolean;
end;
implementation
function TQ.dep_00567AB4: Boolean; begin Result := False; end;
procedure TQ.dep_00567A88(B: Boolean); begin end;
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
function TW.dep_0056554C: Integer; begin Result := 0; end;
function TV0056A364.sub_0056A364(I: Integer): Boolean;
var X, Old: TW; Q: TQ;
begin
  if (FA0.G1B8 >= 0) and (I <> FA0.G1B8) and (Cardinal(I) < FA0.G1BC.FC) then begin
    X := TW(FA0.G1BC.dep_0089DF30(I));
    if X <> nil then begin
      Result := True;
      Old := FA0;
      FA0 := X;
      FBC := -1;
      Q := FA0.G1C0;
      if not Q.dep_00567AB4 then Q.dep_00567A88(True);
      with FA0 do
        if G98 = Self then begin
          GE4 := FAC;
          GE8 := FB0;
          GF0 := FB4;
          G124 := FBC;
          GF4 := FB8;
          G104 := FD0;
        end;
      if FA0.dep_0056554C - 1 < FA4 then FA4 := 0;
      if Assigned(F120) then F120(Self, Old);
    end else
      Result := False;
  end else
    Result := False;
end;
end.
