unit GB0062529C;
//va=6223E4
//size=336
//sym=TX.sub_0062529C
//keep=@TX.sub_0062529C
interface
type
TMatrix = array[0..3, 0..3] of Single;
TPtrArr = array[0..0] of Pointer;
TM = class(TObject)
  function dep_005530DC(I: Integer): TMatrix;
end;
TD = class(TObject)
  Pad: array[0..$A0-5] of Byte;
  FA0: TM;
  Pad2: array[0..$B4-$A4-1] of Byte;
  FB4: Integer;
  FB8: Single;
  FBC: Integer;
  FC0, FC4: Integer;
  FC8: Integer;
  FCC: Integer;
end;
TQ = class(TObject)
  Pad: array[0..$A4-5] of Byte;
  FA4: TD;
end;
TL = class(TObject)
  F4: Integer;
  F8: ^TPtrArr;
  FC: Integer;
end;
TN = class(TObject)
  procedure dep_004CC298(const M: TMatrix);
end;
TB = class(TObject)
  function dep_004AA3C8(I: Integer): TMatrix;
end;
TX = class(TObject)
  F4, F8: Integer;
  FC: TL;
  F10: TB;
  F14: TQ;
  F18: Integer;
  procedure sub_0062529C;
end;
function dep_004A6E64(V, A, B: Single): Single;
function dep_004A2C34(const A, B: TMatrix; T: Single): TMatrix;
function dep_004A405C(const A, B: TMatrix): TMatrix;
implementation
function TM.dep_005530DC(I: Integer): TMatrix; begin end;
procedure TN.dep_004CC298(const M: TMatrix); begin end;
function TB.dep_004AA3C8(I: Integer): TMatrix; begin end;
function dep_004A6E64(V, A, B: Single): Single; begin Result := 0; end;
function dep_004A2C34(const A, B: TMatrix; T: Single): TMatrix; begin end;
function dep_004A405C(const A, B: TMatrix): TMatrix; begin end;
procedure TX.sub_0062529C;
var T: Single; A, B, C: TMatrix; D: TD; I: Integer;
begin
  if (F14 <> nil) and (F14.FA4.FB4 <> F18) then begin
    D := F14.FA4;
    F18 := D.FB4;
    if D.FBC > -1 then begin
      T := dep_004A6E64((D.FCC - (D.FBC + D.FB8)) / (D.FCC - D.FC8), 0, 1);
      A := D.FA0.dep_005530DC(F18);
      B := D.FA0.dep_005530DC(D.FBC);
      C := dep_004A2C34(A, B, T);
    end else
      C := D.FA0.dep_005530DC(F18);
    for I := FC.FC - 1 downto 0 do
      TN(FC.F8^[I]).dep_004CC298(dep_004A405C(F10.dep_004AA3C8(I), C));
  end;
end;
end.
