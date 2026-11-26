unit GB006DD688;
//M sub_006DD688
//K TC004C66AC
//K TC006122E8
interface
type
TEvt = procedure(Sender: TObject) of object;
TOb = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26(P: TObject); virtual;
  procedure V27; virtual;
  procedure V28; virtual;
end;
TC004C66AC = class(TObject)
end;
TC006122E8 = class(TOb)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TEvt;
end;
TF = class(TObject)
  function dep_004C4BA0(C: TClass): TOb;
  function dep_004C4A80(C: TClass): TOb;
end;
TB = class(TObject)
  function dep_004CC3E4: TF;
end;
TH = class(TObject)
  procedure dep_007175F0(Sender: TObject);
end;
TG = class(TObject)
  Pad0: array[0..$4C-$4-1] of Byte;
  F4C: TH;
  Pad1: array[0..$74-$50-1] of Byte;
  F74: TObject;
  function dep_00706090(A: Integer): TB;
end;

function dep_004C4254(P: Integer): TClass;
function dep_00705944: TG;
function sub_006DD688(A, P: Integer; F1, F2: Boolean): TOb; stdcall;
implementation
procedure TOb.V0; begin end;
procedure TOb.V1; begin end;
procedure TOb.V2; begin end;
procedure TOb.V3; begin end;
procedure TOb.V4; begin end;
procedure TOb.V5; begin end;
procedure TOb.V6; begin end;
procedure TOb.V7; begin end;
procedure TOb.V8; begin end;
procedure TOb.V9; begin end;
procedure TOb.V10; begin end;
procedure TOb.V11; begin end;
procedure TOb.V12; begin end;
procedure TOb.V13; begin end;
procedure TOb.V14; begin end;
procedure TOb.V15; begin end;
procedure TOb.V16; begin end;
procedure TOb.V17; begin end;
procedure TOb.V18; begin end;
procedure TOb.V19; begin end;
procedure TOb.V20; begin end;
procedure TOb.V21; begin end;
procedure TOb.V22; begin end;
procedure TOb.V23; begin end;
procedure TOb.V24; begin end;
procedure TOb.V25; begin end;
procedure TOb.V26(P: TObject); begin end;
procedure TOb.V27; begin end;
procedure TOb.V28; begin end;
function TF.dep_004C4BA0(C: TClass): TOb; begin Result := nil; end;
function TF.dep_004C4A80(C: TClass): TOb; begin Result := nil; end;
function TB.dep_004CC3E4: TF; begin Result := nil; end;
procedure TH.dep_007175F0(Sender: TObject); begin end;
function TG.dep_00706090(A: Integer): TB; begin Result := nil; end;
function dep_004C4254(P: Integer): TClass; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006DD688(A, P: Integer; F1, F2: Boolean): TOb; stdcall;
var B: TB; C: TClass;
begin
  B := B; B := B; B := B; B := B; C := C; C := C; C := C;
  Result := nil;
  B := dep_00705944.dep_00706090(A);
  if B = nil then Exit;
  C := dep_004C4254(P);
  if C = nil then Exit;
  if not C.InheritsFrom(TC004C66AC) then Exit;
  Result := B.dep_004CC3E4.dep_004C4BA0(C);
  if (Result = nil) or not F1 then
    Result := B.dep_004CC3E4.dep_004C4A80(C);
  if Result is TC006122E8 then
    TC006122E8(Result).F18 := dep_00705944.F4C.dep_007175F0;
  if F2 then Result.V26(dep_00705944.F74);
  Result.V28;
end;
end.
