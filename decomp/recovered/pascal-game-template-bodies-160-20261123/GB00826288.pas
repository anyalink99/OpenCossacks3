unit GB00826288;
interface
type
TL = class(TObject)
  procedure dep_0089E0F0(N: Integer);
end;
TEvObj = class;
TF64 = class;
TP1 = record
  Pad: array[0..$61-1] of Byte;
  F61: Boolean;
  Pad2: array[0..1] of Byte;
  F64: TF64;
end;
PP1 = ^TP1;
TEv = procedure(var A: TP1; B: TEvObj) of object;
TEvObj = class(TObject)
  F4: TL;
  Pad: array[0..$28-9] of Byte;
  F28: TEv;
end;
TP2 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TF190 = class(TObject)
  Pad: array[0..$81-5] of Byte;
  F81: Boolean;
  Pad2: array[0..1] of Byte;
  F84: Integer;
  function dep_0085ABF8: Pointer;
  function dep_0085AF74(A: Integer): Pointer;
  procedure dep_0085B184(A: Integer);
  procedure dep_0085AB7C(A: Boolean);
end;
TF58 = class(TObject)
  Pad: array[0..$190-5] of Byte;
  F190: TF190;
end;
TF64 = class(TObject)
  procedure dep_0088F244(A: TF190; var B: TP1);
  procedure dep_0088F1B8(A: TF190; var B: TP1; C: TObject);
end;
TX = class(TObject)
  Pad: array[0..$58-5] of Byte;
  F58: TF58;
  procedure sub_00826288(P1: PP1; P2: TP2; X: TEvObj; Flag: Boolean);
end;
implementation
procedure TL.dep_0089E0F0(N: Integer); begin end;
function TF190.dep_0085ABF8: Pointer; begin Result := nil; end;
function TF190.dep_0085AF74(A: Integer): Pointer; begin Result := nil; end;
procedure TF190.dep_0085B184(A: Integer); begin end;
procedure TF190.dep_0085AB7C(A: Boolean); begin end;
procedure TF64.dep_0088F244(A: TF190; var B: TP1); begin end;
procedure TF64.dep_0088F1B8(A: TF190; var B: TP1; C: TObject); begin end;
procedure TX.sub_00826288(P1: PP1; P2: TP2; X: TEvObj; Flag: Boolean);
var
  V4: Pointer;
  Old: Boolean;
  C: Pointer;
  SaveI: Integer;
  SaveB: Boolean;
begin
  Old := P1.F61;
  P1.F61 := True;
  C := F58.F190.dep_0085ABF8;
  SaveI := F58.F190.F84;
  SaveB := F58.F190.F81;
  if C <> nil then TF64(Integer(P1.F64) * 1).dep_0088F244(F58.F190, P1^);
  V4 := nil;
  if Flag = True then begin
    V4 := F58.F190.dep_0085AF74(P2.F8);
    if V4 <> nil then begin
      F58.F190.dep_0085B184(P2.F8);
      P1.F64.dep_0088F1B8(F58.F190, P1^, Self);
    end;
  end;
  X.F28(P1^, X);
  X.F4.dep_0089E0F0(0);
  if V4 <> nil then P1.F64.dep_0088F244(F58.F190, P1^);
  if C <> nil then begin
    F58.F190.F84 := SaveI;
    F58.F190.dep_0085AB7C(SaveB);
    P1.F64.dep_0088F1B8(F58.F190, P1^, Self);
  end;
  P1.F61 := Old;
end;
end.
