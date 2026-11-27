unit GB008233F4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TBox = record Min: array[0..2] of Single; Max: array[0..2] of Single; end;
TRect4 = record X1, Y1, X2, Y2: Single; end;
TFC = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  function dep_004CA480: Pointer;
end;
TItem = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TFC;
  procedure dep_0081F930(var B: TBox);
end;
TList8 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  procedure dep_0089E0F0(I: Integer);
  function dep_0089DF30(I: Integer): TItem;
  function dep_0089DF38(O: TObject): Integer;
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  procedure dep_00820C10(L: TList8);
end;
TV008233F4 = class(TObject)
  Pad0: array[0..$14D-5] of Byte;
  F14D: Byte;
  F14E: Byte;
  Pad1: array[0..$1D8-$14F-1] of Byte;
  F1D8: TList8;
  function dep_0082229C(A, B: Single): TX;
  procedure sub_008233F4(P: TList8; A, B: Single);
end;
procedure dep_004A21A0(var V: TVec3; M: Pointer);
procedure dep_004C541C(var B: TBox; const V: TVec3);
function dep_004A6B7C(A, B: Single): Single;
function dep_004A6BEC(A, B: Single): Single;
function dep_0050FEF4(const R: TRect4; A, B: Single): Boolean;
implementation
function TFC.dep_004CA480: Pointer; begin Result := nil; end;
procedure TItem.dep_0081F930(var B: TBox); begin end;
procedure TList8.dep_0089E0F0(I: Integer); begin end;
function TList8.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
function TList8.dep_0089DF38(O: TObject): Integer; begin Result := 0; end;
procedure TList8.dep_0089DD90(O: TObject); begin end;
procedure TX.dep_00820C10(L: TList8); begin end;
function TV008233F4.dep_0082229C(A, B: Single): TX; begin Result := nil; end;
procedure dep_004A21A0(var V: TVec3; M: Pointer); begin end;
procedure dep_004C541C(var B: TBox; const V: TVec3); begin end;
function dep_004A6B7C(A, B: Single): Single; begin Result := 0; end;
function dep_004A6BEC(A, B: Single): Single; begin Result := 0; end;
function dep_0050FEF4(const R: TRect4; A, B: Single): Boolean; begin Result := False; end;
procedure TV008233F4.sub_008233F4(P: TList8; A, B: Single);
var I: Integer; T: Single; Box: TBox; R: TRect4; V: TVec3; X: TX; J: Integer;
begin
  if P <> nil then begin
    F1D8.dep_0089E0F0(0);
    X := dep_0082229C(A, B);
    if X <> nil then begin
      X.dep_00820C10(F1D8);
      I := I; I := I; I := I; 
      for I := F1D8.FC - 1 downto 0 do
        if F1D8.dep_0089DF30(I).FC.F64 then begin
          dep_004A21A0(V, F1D8.dep_0089DF30(I).FC.dep_004CA480);
          F1D8.dep_0089DF30(I).dep_0081F930(Box);
          T := Box.Min[1]; Box.Min[1] := Box.Min[2]; Box.Min[2] := T;
          T := Box.Max[1]; Box.Max[1] := Box.Max[2]; Box.Max[2] := T;
          dep_004C541C(Box, V);
          J := F14D;
          R.X1 := dep_004A6B7C(Box.Min[J], Box.Max[J]);
          J := F14E;
          R.Y1 := dep_004A6B7C(Box.Min[J], Box.Max[J]);
          J := F14D;
          R.X2 := dep_004A6BEC(Box.Max[J], Box.Min[J]);
          J := F14E;
          R.Y2 := dep_004A6BEC(Box.Max[J], Box.Min[J]);
          if dep_0050FEF4(R, A, B) then
            if P.dep_0089DF38(F1D8.dep_0089DF30(I).FC) = -1 then
              P.dep_0089DD90(F1D8.dep_0089DF30(I).FC);
        end;
    end;
  end;
end;
end.
