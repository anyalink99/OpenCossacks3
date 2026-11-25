unit GB005FAF68;
interface
type
TFS = set of (e0, e1, e2, e3, e4, e5, e6, e7);
TD005A = class(TObject)
  class function dep_005A261C(P: Integer; var Flags: TFS; var Ch: Char): Boolean;
  class function dep_005A2340(const S: AnsiString): Word;
end;
TD005AC = class of TD005A;
var dep_005A2184: TD005AC;
procedure dep_00408EF4(Vk, Scan: Byte; Flags, Extra: Cardinal); stdcall;
function dep_00408C4C(Code, MapType: Cardinal): Cardinal; stdcall;
procedure sub_005FAF68(P: Integer); stdcall;
implementation
class function TD005A.dep_005A261C(P: Integer; var Flags: TFS; var Ch: Char): Boolean; begin Result := False; end;
class function TD005A.dep_005A2340(const S: AnsiString): Word; begin Result := 0; end;
procedure dep_00408EF4(Vk, Scan: Byte; Flags, Extra: Cardinal); stdcall; begin end;
function dep_00408C4C(Code, MapType: Cardinal): Cardinal; stdcall; begin Result := 0; end;
procedure sub_005FAF68(P: Integer); stdcall;
var W: Integer; Ch: Char; Flags: TFS; S: AnsiString;
begin
  if dep_005A2184.dep_005A261C(P, Flags, Ch) then begin
    dep_00408EF4(1, dep_00408C4C(1, 0), 2, 0);
    dep_00408EF4(2, dep_00408C4C(2, 0), 2, 0);
    dep_00408EF4(4, dep_00408C4C(4, 0), 2, 0);
    dep_00408EF4($10, dep_00408C4C($10, 0), 2, 0);
    dep_00408EF4($11, dep_00408C4C($11, 0), 2, 0);
    dep_00408EF4($12, dep_00408C4C($12, 0), 2, 0);
    if e3 in Flags then dep_00408EF4(1, 0, 0, 0);
    if e4 in Flags then dep_00408EF4(2, 0, 0, 0);
    if e5 in Flags then dep_00408EF4(4, 0, 0, 0);
    if e0 in Flags then dep_00408EF4($10, 0, 0, 0);
    if e2 in Flags then dep_00408EF4($11, 0, 0, 0);
    if e1 in Flags then dep_00408EF4($12, 0, 0, 0);
    S := Ch;
    W := dep_005A2184.dep_005A2340(S);
    dep_00408EF4(W, $20, 0, 0);
    dep_00408EF4(W, $20, 2, 0);
    if e3 in Flags then dep_00408EF4(1, dep_00408C4C(1, 0), 2, 0);
    if e4 in Flags then dep_00408EF4(2, dep_00408C4C(2, 0), 2, 0);
    if e5 in Flags then dep_00408EF4(4, dep_00408C4C(4, 0), 2, 0);
    if e0 in Flags then dep_00408EF4($10, dep_00408C4C($10, 0), 2, 0);
    if e2 in Flags then dep_00408EF4($11, dep_00408C4C($11, 0), 2, 0);
    if e1 in Flags then dep_00408EF4($12, dep_00408C4C($12, 0), 2, 0);
  end;
end;
end.
