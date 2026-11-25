unit GB008C2068;
interface
type
TWb = class(TObject)
  function dep_0048BB34: AnsiString;
end;
TC00462A8C = class(TObject) end;
TC00465994 = class(TObject) end;
TC004650D4 = class(TObject) end;
TC00446A70 = class(TObject) end;
TC004621F0 = class(TObject) end;
TC00467068 = class(TObject) end;
TWc = class(TWb)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual; procedure V27; virtual;
  procedure V28; virtual; procedure V29; virtual; procedure V30; virtual; procedure V31; virtual;
  procedure V32; virtual; procedure V33; virtual; procedure V34; virtual; procedure V35; virtual;
  procedure V36; virtual; procedure V37; virtual; procedure V38; virtual; procedure V39; virtual;
  procedure V40; virtual; procedure V41; virtual; procedure V42; virtual; procedure V43; virtual;
  procedure V44; virtual; procedure V45; virtual; procedure V46; virtual; procedure V47; virtual;
  procedure V48; virtual; procedure V49; virtual;
  function GetChecked: Boolean; virtual;
end;
TV008C2068 = class(TObject)
  function sub_008C2068(Obj: TObject; const V: AnsiString): AnsiString;
end;
function dep_0040CBFC(B: Boolean; UseBoolStrs: Boolean): AnsiString;
var dep_008F20B8: TClass;
implementation
function dep_0040CBFC(B: Boolean; UseBoolStrs: Boolean): AnsiString;
begin Result := ''; end;
function TWb.dep_0048BB34: AnsiString;
begin Result := ''; end;
procedure TWc.V0; begin end; procedure TWc.V1; begin end; procedure TWc.V2; begin end; procedure TWc.V3; begin end;
procedure TWc.V4; begin end; procedure TWc.V5; begin end; procedure TWc.V6; begin end; procedure TWc.V7; begin end;
procedure TWc.V8; begin end; procedure TWc.V9; begin end; procedure TWc.V10; begin end; procedure TWc.V11; begin end;
procedure TWc.V12; begin end; procedure TWc.V13; begin end; procedure TWc.V14; begin end; procedure TWc.V15; begin end;
procedure TWc.V16; begin end; procedure TWc.V17; begin end; procedure TWc.V18; begin end; procedure TWc.V19; begin end;
procedure TWc.V20; begin end; procedure TWc.V21; begin end; procedure TWc.V22; begin end; procedure TWc.V23; begin end;
procedure TWc.V24; begin end; procedure TWc.V25; begin end; procedure TWc.V26; begin end; procedure TWc.V27; begin end;
procedure TWc.V28; begin end; procedure TWc.V29; begin end; procedure TWc.V30; begin end; procedure TWc.V31; begin end;
procedure TWc.V32; begin end; procedure TWc.V33; begin end; procedure TWc.V34; begin end; procedure TWc.V35; begin end;
procedure TWc.V36; begin end; procedure TWc.V37; begin end; procedure TWc.V38; begin end; procedure TWc.V39; begin end;
procedure TWc.V40; begin end; procedure TWc.V41; begin end; procedure TWc.V42; begin end; procedure TWc.V43; begin end;
procedure TWc.V44; begin end; procedure TWc.V45; begin end; procedure TWc.V46; begin end; procedure TWc.V47; begin end;
procedure TWc.V48; begin end; procedure TWc.V49; begin end;
function TWc.GetChecked: Boolean;
begin Result := False; end;
function TV008C2068.sub_008C2068(Obj: TObject; const V: AnsiString): AnsiString;
begin
  Result := V;
  if Obj is TC00462A8C then Result := TWb(Obj).dep_0048BB34
  else if Obj is TC00465994 then Result := dep_0040CBFC(TWc(Obj).GetChecked, True)
  else if Obj is dep_008F20B8 then Result := TWb(Obj).dep_0048BB34
  else if Obj is TC004650D4 then Result := TWb(Obj).dep_0048BB34
  else if Obj is dep_008F20B8 then Result := TWb(Obj).dep_0048BB34
  else if Obj is TC00446A70 then Result := TWb(Obj).dep_0048BB34
  else if Obj is TC004621F0 then Result := TWb(Obj).dep_0048BB34
  else if Obj is TC00467068 then Result := TWb(Obj).dep_0048BB34;
end;
end.
