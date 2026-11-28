unit GB007C509C;
interface
type
TX = class(TObject)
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
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29(O: TObject); virtual;
  function M(C: TClass): TObject;
end;
TB = class(TObject)
  procedure W0; virtual;
  procedure W1; virtual;
  procedure W2; virtual;
  procedure W3; virtual;
  procedure W4; virtual;
  procedure W5; virtual;
  procedure W6; virtual;
  procedure W7; virtual;
  procedure W8; virtual;
  procedure W9; virtual;
  procedure W10; virtual;
  constructor Create(AOwner: TX); virtual;
end;
TBC = class of TB;
implementation
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end; procedure TX.V4; begin end; procedure TX.V5; begin end; procedure TX.V6; begin end; procedure TX.V7; begin end; procedure TX.V8; begin end; procedure TX.V9; begin end; procedure TX.V10; begin end; procedure TX.V11; begin end; procedure TX.V12; begin end; procedure TX.V13; begin end; procedure TX.V14; begin end; procedure TX.V15; begin end; procedure TX.V16; begin end; procedure TX.V17; begin end; procedure TX.V18; begin end; procedure TX.V19; begin end; procedure TX.V20; begin end; procedure TX.V21; begin end; procedure TX.V22; begin end; procedure TX.V23; begin end;
procedure TX.V24; begin end; procedure TX.V25; begin end; procedure TX.V26; begin end; procedure TX.V27; begin end; procedure TX.V28; begin end;
procedure TX.V29(O: TObject); begin end;
procedure TB.W0; begin end; procedure TB.W1; begin end; procedure TB.W2; begin end; procedure TB.W3; begin end;
procedure TB.W4; begin end; procedure TB.W5; begin end; procedure TB.W6; begin end; procedure TB.W7; begin end;
procedure TB.W8; begin end; procedure TB.W9; begin end; procedure TB.W10; begin end;
constructor TB.Create(AOwner: TX); begin end;
function TX.M(C: TClass): TObject;
begin
  Result := TBC(C).Create(Self);
  repeat V29(Result); until True;
end;
end.
