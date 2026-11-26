unit GB0057E75C;
//sym TX.sub_0057E75C
//size 110
//keep ["TC0057D4EC"]
interface
type
TC0057D4EC = class(TObject) end;
TO1 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual;
  function V27(C: TClass): TObject; virtual;
end;
TX = class(TObject)
  procedure dep_0057E844(B: TObject; const S: AnsiString);
  function sub_0057E75C(O: TO1; S: AnsiString): TObject;
end;
implementation
procedure TO1.V0; begin end; procedure TO1.V1; begin end; procedure TO1.V2; begin end; procedure TO1.V3; begin end; procedure TO1.V4; begin end; procedure TO1.V5; begin end; procedure TO1.V6; begin end; procedure TO1.V7; begin end; procedure TO1.V8; begin end; procedure TO1.V9; begin end; procedure TO1.V10; begin end; procedure TO1.V11; begin end; procedure TO1.V12; begin end; procedure TO1.V13; begin end; procedure TO1.V14; begin end; procedure TO1.V15; begin end; procedure TO1.V16; begin end; procedure TO1.V17; begin end; procedure TO1.V18; begin end; procedure TO1.V19; begin end; procedure TO1.V20; begin end; procedure TO1.V21; begin end; procedure TO1.V22; begin end; procedure TO1.V23; begin end; procedure TO1.V24; begin end; procedure TO1.V25; begin end; procedure TO1.V26; begin end; 
function TO1.V27(C: TClass): TObject; begin Result := nil; end;
procedure TX.dep_0057E844(B: TObject; const S: AnsiString); begin end;
function TX.sub_0057E75C(O: TO1; S: AnsiString): TObject;
begin
  Result := nil;
  if O <> nil then begin
    Result := O.V27(TC0057D4EC);
    if Result <> nil then dep_0057E844(Result, S);
  end;
end;
end.
