unit GB004CBF58c;
interface
type
TS8 = set of 0..7;
TA = class(TObject)
  Pad0: array[0..$104-5] of Byte;
  F104: Boolean;
end;
TB = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS8;
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  procedure V05; virtual;
  procedure V06; virtual;
  procedure V07; virtual;
  procedure V08; virtual;
  procedure V09; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  function V19(A: TA): Integer; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36(A: TA); virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39(A, B: Integer; C: TA); virtual;
end;
TX = class(TB)
  procedure V39(A, B: Integer; C: TA); override;
  function dep_004C9D90: Integer;
  procedure sub_004CBF58(A: TA; B: Boolean; C: Boolean);
end;
procedure dep_004AFC7C(I: Integer); stdcall;
implementation
procedure TB.V00; begin end; procedure TB.V01; begin end; procedure TB.V02; begin end; procedure TB.V03; begin end;
procedure TB.V04; begin end; procedure TB.V05; begin end; procedure TB.V06; begin end; procedure TB.V07; begin end;
procedure TB.V08; begin end; procedure TB.V09; begin end; procedure TB.V10; begin end; procedure TB.V11; begin end;
procedure TB.V12; begin end; procedure TB.V13; begin end; procedure TB.V14; begin end; procedure TB.V15; begin end;
procedure TB.V16; begin end; procedure TB.V17; begin end; procedure TB.V18; begin end;
function TB.V19(A: TA): Integer; begin Result := 0; end;
procedure TB.V20; begin end; procedure TB.V21; begin end; procedure TB.V22; begin end; procedure TB.V23; begin end;
procedure TB.V24; begin end; procedure TB.V25; begin end; procedure TB.V26; begin end; procedure TB.V27; begin end;
procedure TB.V28; begin end; procedure TB.V29; begin end; procedure TB.V30; begin end; procedure TB.V31; begin end;
procedure TB.V32; begin end; procedure TB.V33; begin end; procedure TB.V34; begin end; procedure TB.V35; begin end;
procedure TB.V36(A: TA); begin end;
procedure TB.V37; begin end; procedure TB.V38; begin end;
procedure TB.V39(A, B: Integer; C: TA); begin end;
procedure TX.V39(A, B: Integer; C: TA); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
procedure dep_004AFC7C(I: Integer); stdcall; begin end;
procedure TX.sub_004CBF58(A: TA; B: Boolean; C: Boolean);
begin
  if B then begin
    if (0 in F3C) or A.F104 then
      V36(A)
    else
      dep_004AFC7C(V19(A));
  end;
  if C then
    V39(0, dep_004C9D90 - 1, A);
end;
end.
