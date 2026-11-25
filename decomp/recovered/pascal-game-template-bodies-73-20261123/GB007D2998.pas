unit GB007D2998;
interface
type
TVec = record X, Y, Z: Single; end;
TP = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: Integer;
  Pad1: array[0..$B4-$B0-1] of Byte;
  FB4: Integer;
end;
TB = class(TObject)
  procedure dep_00890D28(var V: TVec);
end;
TA = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TB;
  Pad1: array[0..$AC-$48-1] of Byte;
  FAC: TP;
end;
TE = class(TObject)
  F4: TVec;
  F10: Integer;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TE;
end;
TV = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TA;
  FC: TL;
  F10: TVec;
  F1C: Boolean;
  F20: TVec;
  Pad1: array[0..$44-$2C-1] of Byte;
  F44: Integer;
  Pad2: array[0..$F4-$48-1] of Byte;
  FF4, FF8: Single;
  procedure sub_007D2998;
end;
function dep_005103E0(const A, B: TVec): Single;
implementation
procedure TB.dep_00890D28(var V: TVec); begin end;
function TL.dep_0089DF30(I: Integer): TE; begin Result := nil; end;
function dep_005103E0(const A, B: TVec): Single; begin Result := 0; end;
procedure TV.sub_007D2998;
var V: TVec; D: Single; Ok: Boolean; P: TP; J: Integer; E: TE;
begin
  Ok := True;
  FF4 := 0;
  FF8 := 0;
  P := F8.FAC;
  if (Cardinal(F44) >= FC.FC) or (FC.FC = 0) then begin
    if F1C then begin
      F8.F44.dep_00890D28(V);
      D := dep_005103E0(F10, V);
      FF4 := FF4 + D;
      if Ok then FF8 := FF8 + D;
    end;
  end else begin
    for J := F44 to FC.FC - 2 do begin
      E := FC.dep_0089DF30(J);
      if (E.F10 > 0) and (P <> nil) then begin
        if E.F10 >= P.FB4 then Ok := False;
        if E.F10 >= P.FAC then begin
          if E.F10 > P.FAC then FF4 := 0;
          Break;
        end;
      end;
      D := dep_005103E0(FC.dep_0089DF30(J + 1).F4, E.F4);
      FF4 := FF4 + D;
      if Ok then FF8 := FF8 + D;
    end;
    if F1C then begin
      F8.F44.dep_00890D28(V);
      D := dep_005103E0(F20, V) + dep_005103E0(F10, FC.dep_0089DF30(F44).F4);
      FF4 := FF4 + D;
      FF8 := FF8 + D;
    end else begin
      F8.F44.dep_00890D28(V);
      D := dep_005103E0(F20, V);
      FF4 := FF4 + D;
      FF8 := FF8 + D;
    end;
  end;
end;

end.
