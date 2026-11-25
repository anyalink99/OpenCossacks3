unit GB0081831C;
{$G+}
interface
uses GC0081831C;
type
TC4 = record R, G, B, A: Single; end;
TT2 = record U, V: Single; end;
TW1 = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0082F1C8(I, J: Integer): Integer;
end;
TV0081831C = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW1;
  Pad1: array[0..163] of Byte;
  F148: Byte;
  F149: Byte;
  Pad2: array[0..5] of Byte;
  F150: Boolean;
  procedure sub_0081831C(C: TC4; T: TT2; X, Y, Z: Single; N: TVec);
end;
function dep_004A698C(X: Single): Integer;
procedure dep_004AFD94(P: Pointer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFEA4(X, Y, Z, W: Single); stdcall;
implementation
function TW1.dep_0082F1C8(I, J: Integer): Integer;
begin Result := 0; end;
function dep_004A698C(X: Single): Integer;
begin Result := 0; end;
procedure dep_004AFD94(P: Pointer); stdcall;
begin end;
procedure dep_004AFCA4(P: Pointer); stdcall;
begin end;
procedure dep_004AFEA4(X, Y, Z, W: Single); stdcall;
begin end;
procedure TV0081831C.sub_0081831C(C: TC4; T: TT2; X, Y, Z: Single; N: TVec);
var I, J: Integer; L: TW1;
begin
  I := dep_004A698C(X) + FA0.F4 div 2;
  J := dep_004A698C(-Y) + FA0.F8 div 2;
  L := FA0;
  if (L.dep_0082F1C8(I, J) <> 0) or (L.dep_0082F1C8(I - 1, J) <> 0) or
     (L.dep_0082F1C8(I, J - 1) <> 0) or (L.dep_0082F1C8(I - 1, J - 1) <> 0) then
    dep_004AFD94(@dep_008F4A80)
  else
    dep_004AFD94(@N);
  if F150 then dep_004AFCA4(@C);
  if (F149 and 1) <> 0 then dep_00902E0C(@T);
  dep_004AFEA4(X, Y, Z, 1.0);
end;
end.
