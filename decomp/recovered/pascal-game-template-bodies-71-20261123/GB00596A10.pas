//sym TV00596A10.sub_00596A10
unit GB00596A10;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TR = class(TObject)
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  function dep_00895F10(var F: Single; const Name: AnsiString): Boolean;
  function dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer): Boolean;
end;
TW1 = class(TObject)
  procedure dep_00890CD0(const V: TVec4);
end;
TW2 = class(TObject)
  procedure dep_005956C4(const S: AnsiString);
end;
TV00596A10 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW1;
  Pad1: array[0..87] of Byte;
  FA0: AnsiString;
  FA4: Boolean;
  FA8, FAC, FB0: Single;
  FB4: Boolean;
  FB8: TW2;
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
  procedure V14(B: Boolean); virtual;
  function sub_00596A10(R: TR): Boolean;
end;
function dep_004A225C(A, B, C, D: Single): TVec4;
implementation
function TR.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895F10(var F: Single; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer): Boolean; begin Result := False; end;
procedure TW1.dep_00890CD0(const V: TVec4); begin end;
procedure TW2.dep_005956C4(const S: AnsiString); begin end;
procedure TV00596A10.V0; begin end;
procedure TV00596A10.V1; begin end;
procedure TV00596A10.V2; begin end;
procedure TV00596A10.V3; begin end;
procedure TV00596A10.V4; begin end;
procedure TV00596A10.V5; begin end;
procedure TV00596A10.V6; begin end;
procedure TV00596A10.V7; begin end;
procedure TV00596A10.V8; begin end;
procedure TV00596A10.V9; begin end;
procedure TV00596A10.V10; begin end;
procedure TV00596A10.V11; begin end;
procedure TV00596A10.V12; begin end;
procedure TV00596A10.V13; begin end;
procedure TV00596A10.V14(B: Boolean); begin end;
function dep_004A225C(A, B, C, D: Single): TVec4; begin Result.X := 0; end;
function TV00596A10.sub_00596A10(R: TR): Boolean;
var S: AnsiString; F: Single; B: Boolean; V: TVec4;
begin
  Result := False;
  if R <> nil then begin
    S := '';
    R.dep_00895F6C(S, 'name');
    FA0 := S;
    B := True;
    R.dep_00895DFC(B, 'visible');
    V14(B);
    B := True;
    R.dep_00895DFC(B, 'active');
    FA4 := B;
    F := 50;
    R.dep_00895F10(F, 'width');
    FA8 := F;
    F := 50;
    R.dep_00895F10(F, 'height');
    FAC := F;
    F := 50;
    R.dep_00895F10(F, 'depth');
    FB0 := F;
    V := dep_004A225C(0, 0, 0, 0);
    R.dep_00896550(V, 'position', 3);
    F44.dep_00890CD0(V);
    B := True;
    R.dep_00895DFC(B, 'autooffsetfromcamera');
    FB4 := B;
    S := '';
    R.dep_00895F6C(S, 'particlecollectionfilename');
    FB8.dep_005956C4(S);
    Result := True;
  end;
end;
end.
