unit GB0053EEDC;
interface
type
TRec = record F0, F4, F8, FC: Integer; F10: Single; F14: Integer; end;
TRecArr = array[0..0] of TRec;
PRecArr = ^TRecArr;
TFont = class(TObject)
  Pad: array[0..$24-5] of Byte;
  F24: PRecArr;
end;
TMgr = class(TObject)
  procedure dep_00540B9C(F: TFont; const S: WideString);
end;
TP = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: WideString;
  Pad1: array[0..$D4-$B4-1] of Byte;
  FD4: Single;
  Pad2: array[0..$EC-$D8-1] of Byte;
  FEC: TFont;
  FF0: Single;
  FF4: Single;
  procedure dep_005400D4(var A, B: Integer);
  procedure sub_0053EEDC(const P1: WideString; var W: Single; var H: Single);
end;
function dep_0053EC18: TMgr;
function dep_0043A23C(A, B: Single): Single;
implementation
procedure TMgr.dep_00540B9C(F: TFont; const S: WideString); begin end;
function dep_0053EC18: TMgr; begin Result := nil; end;
function dep_0043A23C(A, B: Single): Single; begin Result := A; end;
procedure TP.dep_005400D4(var A, B: Integer); begin end;
procedure TP.sub_0053EEDC(const P1: WideString; var W: Single; var H: Single);
var
  K, I, A, B: Integer;
  S: WideString;
  M: Single;
  R: TRec;
  C: WideChar;
  D: Pointer;
begin
  W := 0;
  H := FD4;
  if FEC <> nil then begin
    dep_005400D4(A, B);
    if P1 = '' then S := FB0 else S := P1;
    M := 0;
    C := #0;
    for I := 1 to Length(S) do begin
      if C = #13 then H := H + FD4 + FF4;
      D := @W;
      C := S[I];
      case C of
        #10: ;
        #13: begin M := dep_0043A23C(M, W); W := 0; end;
      else
        K := Ord(C) - A;
        if FEC.F24^[K].F10 = 0 then dep_0053EC18.dep_00540B9C(FEC, S);
        R := FEC.F24^[K];
        W := W + R.F10 + FF0;
      end;
    end;
    W := dep_0043A23C(M, W);
  end;
end;
end.
