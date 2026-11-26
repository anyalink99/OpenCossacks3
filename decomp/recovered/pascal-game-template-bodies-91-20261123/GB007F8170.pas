unit GB007F8170;
//SYM TX.sub_007F8170
//KEEP ["TC007C3160"]
interface
type
TMat = array[0..15] of Single;
PMat = ^TMat;
TG = class(TObject)
  function dep_004CA08C(A, B, C: Byte): TMat;
  function dep_004CA1E0: TMat;
  function dep_004CA154: PMat;
end;
TC007C3160 = class(TG)
  function dep_007D00F0(var M: TMat): Boolean;
end;
TF = class(TObject)
  Pad: array[4..$177] of Byte; F178: Boolean; Pad2: array[0..1] of Byte; F17B: Boolean; F17C: TMat;
  function dep_004CC288: PMat;
end;
TP = class(TObject) Pad: array[4..$37] of Byte; F38: Pointer; end;
TX = class(TObject)
  Pad: array[4..$13] of Byte; F14: TF; Pad2: array[$18..$2F] of Byte; F30, F31, F32, F33: Byte;
  function dep_004CC5C8: TG;
  procedure sub_007F8170(P: TP);
end;
procedure dep_004AFD54(P: Pointer); stdcall;
procedure dep_004AFD7C(P: Pointer); stdcall;
procedure dep_004A4438(const A, B: TMat; var C: TMat);
implementation
function TG.dep_004CA08C(A, B, C: Byte): TMat; begin end;
function TG.dep_004CA1E0: TMat; begin end;
function TG.dep_004CA154: PMat; begin Result := nil; end;
function TC007C3160.dep_007D00F0(var M: TMat): Boolean; begin Result := False; end;
function TF.dep_004CC288: PMat; begin Result := nil; end;
function TX.dep_004CC5C8: TG; begin Result := nil; end;
procedure dep_004AFD54(P: Pointer); stdcall; begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
procedure dep_004A4438(const A, B: TMat; var C: TMat); begin end;
procedure TX.sub_007F8170(P: TP);
var M, N: TMat;
begin
  dep_004AFD54(P.F38);
  if (F31 <> 0) or (F32 <> 0) then
    M := dep_004CC5C8.dep_004CA08C(F30, F31, F32)
  else if F30 <> 0 then
    M := dep_004CC5C8.dep_004CA1E0
  else
    M := dep_004CC5C8.dep_004CA154^;
  if F33 <> 0 then
    if dep_004CC5C8 is TC007C3160 then
      if TC007C3160(dep_004CC5C8).dep_007D00F0(N) then
        dep_004A4438(N, M, M);
  dep_004A4438(F14.dep_004CC288^, M, M);
  dep_004AFD7C(@M);
  if F14.F178 and F14.F17B then F14.F17C := M;
end;
end.
