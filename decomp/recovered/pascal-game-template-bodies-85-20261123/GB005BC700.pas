unit GB005BC700;
interface
type
TD004C05E0 = class(TObject)
  constructor dep_004C05E0(A: Boolean);
  function dep_004C0EB4: Boolean;
  function dep_004C0EE8: Boolean;
end;
TD004C05E0C = class of TD004C05E0;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TD004C05E0;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual; procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual; procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual; procedure V24; virtual; procedure V25; virtual; 
  function V68(A: Single): AnsiString; virtual;
  function V6C(A: Single): AnsiString; virtual;
  procedure sub_005BC700;
end;
var dep_004BF6B4: TD004C05E0C;
var dep_004BF5C8: TClass;
var dep_004BF63C: TClass;
procedure dep_004B03B8;
procedure dep_004C0C9C(O: TD004C05E0; P: TClass; const S: AnsiString);
implementation
constructor TD004C05E0.dep_004C05E0(A: Boolean); begin end;
procedure dep_004C0C9C(O: TD004C05E0; P: TClass; const S: AnsiString); begin end;
function TD004C05E0.dep_004C0EB4: Boolean; begin Result := False; end;
function TD004C05E0.dep_004C0EE8: Boolean; begin Result := False; end;
procedure dep_004B03B8; begin end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end; procedure TX.V4; begin end; procedure TX.V5; begin end; procedure TX.V6; begin end; procedure TX.V7; begin end; procedure TX.V8; begin end; procedure TX.V9; begin end; procedure TX.V10; begin end; procedure TX.V11; begin end; procedure TX.V12; begin end; procedure TX.V13; begin end; procedure TX.V14; begin end; procedure TX.V15; begin end; procedure TX.V16; begin end; procedure TX.V17; begin end; procedure TX.V18; begin end; procedure TX.V19; begin end; procedure TX.V20; begin end; procedure TX.V21; begin end; procedure TX.V22; begin end; procedure TX.V23; begin end; procedure TX.V24; begin end; procedure TX.V25; begin end; 
function TX.V68(A: Single): AnsiString; begin end;
function TX.V6C(A: Single): AnsiString; begin end;
procedure TX.sub_005BC700;
var SA: Pointer absolute Self;
  B: Boolean;
begin
  if F48 = nil then begin
    F48 := dep_004BF6B4.dep_004C05E0(True);
    B := False;
    try
      dep_004C0C9C(F48, dep_004BF5C8, V68(0));
    except
      B := True;
    end;
    try
      if not B then
        dep_004C0C9C(F48, dep_004BF63C, V6C(0));
    except
      B := True;
    end;
    if not F48.dep_004C0EB4 or not F48.dep_004C0EE8 or B then
      dep_004B03B8;
  end;
end;
end.
