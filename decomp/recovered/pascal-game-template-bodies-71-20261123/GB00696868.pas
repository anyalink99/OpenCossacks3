unit GB00696868;
{$G+}
interface
uses GC00696868;
type
TWE = class(TObject)
  Pad0: array[0..$43] of Byte;
  F48: TQ3;
  procedure dep_007B3C28;
  function dep_007B40C4: TQ3;
end;
TWList = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TWE;
end;
TWO = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TWList;
end;
TWL = class(TObject)
  function dep_0078A03C(P: Integer): TWO;
end;
TWA = class(TObject)
  Pad0: array[0..$63] of Byte;
  F68: TWL;
  F6C: TWL;
end;
TWG = class(TObject)
  function dep_00706180(P: Integer): TWA;
  function dep_007060D8(P: Integer): TWE;
end;
function dep_00705944: TWG;
procedure dep_004A23F8(var V: TQ3; const T: TQ3);
procedure dep_004A35D4(var V: TQ3; S: Single);
function dep_004A2504(const A, B: TQ3): TQ3;
procedure dep_004A328C(var V: TQ3);
function dep_0050DBF0(A, B: Single): Single;
function dep_004A6520(S: Single): Single;
procedure sub_00696868(P1, P2, P3: Integer; B: Boolean; var X, Y, Z: Single); stdcall;
implementation
procedure TWE.dep_007B3C28; begin end;
function TWE.dep_007B40C4: TQ3; begin end;
function TWList.dep_0089DF30(I: Integer): TWE; begin Result := nil; end;
function TWL.dep_0078A03C(P: Integer): TWO; begin Result := nil; end;
function TWG.dep_00706180(P: Integer): TWA; begin Result := nil; end;
function TWG.dep_007060D8(P: Integer): TWE; begin Result := nil; end;
function dep_00705944: TWG; begin Result := nil; end;
procedure dep_004A23F8(var V: TQ3; const T: TQ3); begin end;
procedure dep_004A35D4(var V: TQ3; S: Single); begin end;
function dep_004A2504(const A, B: TQ3): TQ3; begin end;
procedure dep_004A328C(var V: TQ3); begin end;
function dep_0050DBF0(A, B: Single): Single; begin Result := 0; end;
function dep_004A6520(S: Single): Single; begin Result := 0; end;
procedure sub_00696868(P1, P2, P3: Integer; B: Boolean; var X, Y, Z: Single); stdcall;
var I: Integer; C: TWE; V, W, D: TQ3; A: TWA; O: TWO; E: TWE; K: Integer;
begin
  A := dep_00705944.dep_00706180(P1);
  K := P2;
  C := dep_00705944.dep_007060D8(P3);
  X := 0;
  Y := 0;
  Z := 0;
  if (A <> nil) and (C <> nil) then begin
    if not B then O := A.F68.dep_0078A03C(K)
    else O := A.F6C.dep_0078A03C(K);
    if O <> nil then begin
      C.dep_007B3C28;
      V := dep_008F4A98;
      for I := 0 to O.F8.FC - 1 do begin
        E := O.F8.dep_0089DF30(I);
        E.dep_007B3C28;
        dep_004A23F8(V, E.dep_007B40C4);
      end;
      if O.F8.FC > 0 then dep_004A35D4(V, 1 / O.F8.FC);
      W := C.F48;
      D := dep_004A2504(W, V);
      dep_004A328C(D);
      X := D[0];
      Y := D[2];
      Z := dep_004A6520(dep_0050DBF0(X, Y));
    end;
  end;
end;
end.
