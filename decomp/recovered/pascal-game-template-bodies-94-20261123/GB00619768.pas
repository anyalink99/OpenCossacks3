unit GB00619768;
interface
type
TVec3 = record X, Y, Z: Single; end;
TG = class(TObject)
  procedure dep_00890D28(var V: TVec3);
  procedure dep_00890D00(const V: TVec3);
end;
TOw = class(TObject)
  Pad: array[0..$44-5] of Byte;
  F44: TG; F48: TG; F4C: TG;
end;
TC2 = class(TOw) Pad2: array[0..$10C-$50-1] of Byte; F10C: Boolean; end;
TC2C = class of TC2;
TN = class(TObject) Pad: array[0..$10-5] of Byte; V10: TVec3; end;
TQ = class(TObject)
  F4: Integer;
  V8: TVec3;
  F14: TN;
  F18: TN;
  procedure dep_00614578(P: TObject);
end;
TX = class(TObject)
  F4: Integer; F8: Integer;
  FC: TQ;
  F10: TQ;
  F14: Integer;
  F18: Word;
  F1A: Word;
  function dep_004CC5C8: TOw;
  procedure sub_00619768(P: TObject);
end;
var dep_007C3160: TC2C;
procedure dep_004A2A60(const A, B: TVec3; var R: TVec3);
procedure dep_004A328C(var R: TVec3);
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
implementation
procedure TG.dep_00890D28(var V: TVec3); begin end;
procedure TG.dep_00890D00(const V: TVec3); begin end;
procedure TQ.dep_00614578(P: TObject); begin end;
function TX.dep_004CC5C8: TOw; begin Result := nil; end;
procedure dep_004A2A60(const A, B: TVec3; var R: TVec3); begin end;
procedure dep_004A328C(var R: TVec3); begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
procedure TX.sub_00619768(P: TObject);
var A, B, C, D, E: TVec3;
begin
  if F1A <> 0 then begin
    FC.dep_00614578(P);
    F10.dep_00614578(P);
    dep_004CC5C8.F4C.dep_00890D28(A);
    dep_004CC5C8.F48.dep_00890D28(B);
    dep_004A2A60(B, A, C);
    dep_004A328C(C);
    dep_004A2A60(F10.V8, FC.V8, B);
    dep_004A2A60(C, B, A);
    D := dep_004A2338(FC.F14.V10, FC.F18.V10);
    E := dep_004A2338(F10.F14.V10, F10.F18.V10);
    D := dep_004A2338(D, E);
    dep_004CC5C8.F44.dep_00890D00(dep_004A368C(D, 0.25));
    dep_004CC5C8.F4C.dep_00890D00(A);
    dep_004CC5C8.F48.dep_00890D00(B);
    if dep_004CC5C8 is dep_007C3160 then
      TC2(dep_004CC5C8).F10C := True;
  end;
end;
end.
