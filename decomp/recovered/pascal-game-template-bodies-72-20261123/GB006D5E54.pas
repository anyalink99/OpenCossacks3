//keep ["TC007C3160"]
unit GB006D5E54;
interface
type
TStr = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual;
  function IndexOf(const S: AnsiString): Integer; virtual;
end;
TLst = class(TObject)
  function dep_004AA714(O: TObject): Integer;
end;
TG = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  function dep_004CA7DC: Single;
  function dep_007C7E58: AnsiString;
  function dep_007C7DB8: AnsiString;
end;
TC007C3160 = class;
TOw = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC007C3160;
end;
TC007C3160 = class(TG)
  function dep_007C73FC: TOw;
end;
TV006D5E54 = class(TObject)
  Pad0: array[0..$41-5] of Byte;
  F41: Boolean;
  Pad1: array[0..$44-$42-1] of Byte;
  F44: TLst;
  F48: Byte;
  F4C: TStr;
  F50: Byte;
  F54: TStr;
  F58: Byte;
  Pad2: array[0..$60-$59-1] of Byte;
  F60: Single;
  F64: Single;
  function dep_004CC5C8: TG;
  function Accept(O: TG): Boolean;
end;
implementation
procedure TStr.V0; begin end; procedure TStr.V1; begin end; procedure TStr.V2; begin end; procedure TStr.V3; begin end;
procedure TStr.V4; begin end; procedure TStr.V5; begin end; procedure TStr.V6; begin end; procedure TStr.V7; begin end;
procedure TStr.V8; begin end; procedure TStr.V9; begin end; procedure TStr.V10; begin end; procedure TStr.V11; begin end;
procedure TStr.V12; begin end; procedure TStr.V13; begin end; procedure TStr.V14; begin end; procedure TStr.V15; begin end;
procedure TStr.V16; begin end; procedure TStr.V17; begin end; procedure TStr.V18; begin end; procedure TStr.V19; begin end;
procedure TStr.V20; begin end;
function TStr.IndexOf(const S: AnsiString): Integer; begin Result := 0; end;
function TLst.dep_004AA714(O: TObject): Integer; begin Result := 0; end;
function TG.dep_004CA7DC: Single; begin Result := 0; end;
function TG.dep_007C7E58: AnsiString; begin Result := ''; end;
function TG.dep_007C7DB8: AnsiString; begin Result := ''; end;
function TC007C3160.dep_007C73FC: TOw; begin Result := nil; end;
function TV006D5E54.dep_004CC5C8: TG; begin Result := nil; end;
function TV006D5E54.Accept(O: TG): Boolean;
var G: TC007C3160;
begin
  if (O = nil) or (O = dep_004CC5C8) then
    Result := False
  else if O is TC007C3160 then begin
    G := TC007C3160(O);
    if G.dep_007C73FC <> nil then G := G.dep_007C73FC.FC else G := nil;
    if (not F41 or O.F64) and ((F60 = 0) or (O.dep_004CA7DC > F60)) and
      ((F64 = 0) or (O.dep_004CA7DC < F64)) and
      (((F48 = 1) and (F44.dep_004AA714(G) = -1)) or ((F48 = 0) and (F44.dep_004AA714(G) <> -1))) and
      (((F50 = 1) and (F4C.IndexOf(O.dep_007C7E58) = -1)) or ((F50 = 0) and (F4C.IndexOf(O.dep_007C7E58) <> -1))) and
      (((F58 = 1) and (F54.IndexOf(O.dep_007C7DB8) = -1)) or ((F58 = 0) and (F54.IndexOf(O.dep_007C7DB8) <> -1))) then
      Result := True
    else
      Result := False;
  end else
    if (not F41 or O.F64) and ((F60 = 0) or (O.dep_004CA7DC > F60)) and
      ((F64 = 0) or (O.dep_004CA7DC < F64)) then
      Result := True
    else
      Result := False;
end;
end.
