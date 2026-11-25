unit GB005F4140;
interface
type
TV005F4140 = class;
TItem = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TV005F4140;
  Pad1: array[0..$1BC-$9C-1] of Byte;
  F1BC: Single;
end;
TL60 = class(TObject)
  function dep_0089DF30(I: Integer): Pointer;
  procedure dep_0089E030(I: Integer; P: Pointer);
end;
TV005F4140 = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TL60;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TItem;
  procedure sub_005F4140(L, R: Integer);
end;
function dep_004A6E54(V, AMin, AMax: Integer): Integer;
function dep_0043A0F4(S: Single): Boolean;
implementation
function TL60.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
procedure TL60.dep_0089E030(I: Integer; P: Pointer); begin end;
function TV005F4140.dep_004C9D90: Integer; begin Result := 0; end;
function TV005F4140.dep_004C9D70(I: Integer): TItem; begin Result := nil; end;
function dep_004A6E54(V, AMin, AMax: Integer): Integer; begin Result := 0; end;
function dep_0043A0F4(S: Single): Boolean; begin Result := False; end;
procedure TV005F4140.sub_005F4140(L, R: Integer);
var I, J: Integer; P: TItem; T: Pointer;
begin
  if R - L > 1 then
    repeat
      I := dep_004A6E54(L, 0, dep_004C9D90 - 1);
      J := dep_004A6E54(R, 0, dep_004C9D90 - 1);
      if dep_004C9D70(I).F98 <> Self then
        L := dep_004A6E54(I + 1, 0, dep_004C9D90 - 1)
      else begin
        P := dep_004C9D70((L + R) shr 1);
        if dep_0043A0F4(P.F1BC) then Exit;
        repeat
          while (I < dep_004C9D90 - 1) and ((dep_004C9D70(I).F98 <> Self) or dep_0043A0F4(dep_004C9D70(I).F1BC) or
            (dep_004C9D70(I).F1BC > P.F1BC)) do Inc(I);
          while (J > 0) and ((dep_004C9D70(J).F98 <> Self) or dep_0043A0F4(dep_004C9D70(J).F1BC) or
            (dep_004C9D70(J).F1BC < P.F1BC)) do Dec(J);
          if (I <= J) and (I >= 0) and (I < dep_004C9D90) and (J >= 0) and (J < dep_004C9D90) then begin
            T := F60.dep_0089DF30(I);
            F60.dep_0089E030(I, F60.dep_0089DF30(J));
            F60.dep_0089E030(J, T);
            I := dep_004A6E54(I + 1, 0, dep_004C9D90 - 1);
            J := dep_004A6E54(J - 1, 0, dep_004C9D90 - 1);
          end;
        until I > J;
        if L < J then sub_005F4140(L, J);
        L := I;
      end;
    until I >= R;
end;
end.
