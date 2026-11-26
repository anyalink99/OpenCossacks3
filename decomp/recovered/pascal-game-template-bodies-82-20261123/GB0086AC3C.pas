unit GB0086AC3C;
//SYM TX.sub_0086AC3C
interface
type
PInt = ^Integer;
TA = class(TObject) procedure dep_0053F068(P: Integer; var X, Y: Single); end;
TB = class(TObject) procedure dep_0053C558(P: Integer; var A: Integer; var B: Integer; C: Byte); end;
TX = class(TObject)
  Pad0: array[0..$194-5] of Byte;
  F194: TB;
  F198: TA;
  Pad1: array[0..$1C9-$19C-1] of Byte;
  F1C9: Byte;
  procedure sub_0086AC3C(P: Integer; A: PInt; B: PInt);
end;
function dep_004A6A5C(S: Single): Integer;
implementation
procedure TA.dep_0053F068(P: Integer; var X, Y: Single); begin end;
procedure TB.dep_0053C558(P: Integer; var A: Integer; var B: Integer; C: Byte); begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_0086AC3C(P: Integer; A: PInt; B: PInt);
var
  L8: Single;
  LC: Single;
begin A := A; A := A; A := A; A := A;
  B := B; B := B; B := B;
  if F198 <> nil then begin
    F198.dep_0053F068(P, L8, LC);
    A^ := dep_004A6A5C(L8);
    B^ := dep_004A6A5C(LC);
  end else if F194 <> nil then
    F194.dep_0053C558(P, A^, B^, F1C9)
  else begin
    A^ := 0;
    B^ := 0;
  end;
end;
end.
