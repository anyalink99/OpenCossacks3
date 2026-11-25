unit GB0056A168;
interface
type
TV = class;
TA = class;
TW = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10, F14: Integer;
  F18: TW;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0055157C(I: Integer): TW;
end;
TM = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: TW): TA;
end;
TZ = class(TObject)
  function dep_00567AB4: Boolean;
  procedure dep_00567A88(B: Boolean);
end;
TA = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TV;
  Pad1: array[0..$E4-$9C-1] of Byte;
  FE4, FE8: Integer;
  Pad2: array[0..$F0-$EC-1] of Byte;
  FF0: Integer;
  Pad3: array[0..$104-$F4-1] of Byte;
  F104: Byte;
  Pad4: array[0..$120-$105-1] of Byte;
  F120: TL;
  F124: Integer;
  Pad5: array[0..$1B8-$128-1] of Byte;
  F1B8: TW;
  F1BC: TM;
  F1C0: TA;
  function dep_0056554C: Integer;
  function dep_00567AB4: Boolean;
  procedure dep_00567A88(B: Boolean);
end;
TEv = procedure(Sender: TObject; Old: TA) of object;
TV = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA;
  FA4: Integer;
  Pad1: array[0..$AC-$A8-1] of Byte;
  FAC, FB0, FB4: Integer;
  Pad2: array[0..$BC-$B8-1] of Byte;
  FBC: Integer;
  Pad3: array[0..$D0-$C0-1] of Byte;
  FD0: Byte;
  Pad4: array[0..$F0-$D1-1] of Byte;
  FF0: Integer;
  Pad5: array[0..$120-$F4-1] of Byte;
  F120: TEv;
  F128: Boolean;
  Pad6: array[0..$12C-$129-1] of Byte;
  F12C, F130, F134: Integer;
  procedure dep_00569EB0;
  procedure dep_00569C98;
  procedure sub_0056A168(I: Integer; P: Boolean);
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_0055157C(I: Integer): TW; begin Result := nil; end;
function TM.dep_0089DF30(I: TW): TA; begin Result := nil; end;
function TZ.dep_00567AB4: Boolean; begin Result := False; end;
procedure TZ.dep_00567A88(B: Boolean); begin end;
function TA.dep_0056554C: Integer; begin Result := 0; end;
function TA.dep_00567AB4: Boolean; begin Result := False; end;
procedure TA.dep_00567A88(B: Boolean); begin end;
procedure TV.dep_00569EB0; begin end;
procedure TV.dep_00569C98; begin end;
procedure TV.sub_0056A168(I: Integer; P: Boolean);
var X: TW; Y, A: TA;
begin
  if (I >= 0) and (I < FA0.F120.dep_00425DDC) then begin
    if Integer(FA0.F1B8) >= 0 then begin
      X := FA0.F120.dep_0055157C(I).F18;
      A := FA0;
      if (X <> A.F1B8) and (Cardinal(X) < A.F1BC.FC) then begin
        Y := A.F1BC.dep_0089DF30(X);
        if Y <> nil then begin
          X := TW(FA0);
          FA0 := Y;
          FA0.F98 := TA(X).F98;
          P := False;
          FBC := -1;
          A := FA0.F1C0;
          if not A.dep_00567AB4 then A.dep_00567A88(True);
          if FA0.F98 = Self then begin
            FA0.F104 := FD0;
            FA0.F124 := FBC;
          end;
          if FA0.dep_0056554C - 1 < FA4 then FA4 := 0;
          if Assigned(F120) then F120(Self, TA(X));
        end;
      end;
    end;
    X := FA0.F120.dep_0055157C(I);
    if F128 and (FBC <> -1) then begin
      F130 := X.F10;
      F134 := X.F14;
      F12C := X.F10;
    end else begin
      if P then dep_00569EB0;
      FAC := X.F10;
      FB0 := X.F14;
      FB4 := X.F10;
      dep_00569C98;
    end;
    if FA0.F98 = Self then begin
      FA0.FF0 := FB4;
      FA0.FE4 := FAC;
      FA0.FE8 := FB0;
    end;
    FF0 := I;
  end;
end;

end.
