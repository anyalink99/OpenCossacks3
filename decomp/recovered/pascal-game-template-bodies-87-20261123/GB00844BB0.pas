unit GB00844BB0;
interface
type
TV3 = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_00895DFC(var B: Byte; const S: AnsiString): Boolean;
  function dep_00895E58(var I: Integer; const S: AnsiString): Boolean;
  function dep_00895F10(var V: Single; const S: AnsiString): Boolean;
  function dep_00895F6C(var V: AnsiString; const S: AnsiString): Boolean;
  function dep_008977B8(var V: TV3; const S: AnsiString; N: Integer): Boolean;
  function dep_008960F4(O: TObject; const S: AnsiString; N: Integer): Boolean;
end;
TL = class(TObject)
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
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Byte;
  Pad1: array[0..$10-$D-1] of Byte;
  F10: AnsiString;
  F14: Byte;
  Pad2: array[0..$18-$15-1] of Byte;
  F18: TL;
  function dep_0083959C(A: TR): Boolean;
  function M(A: TR): Boolean;
end;
implementation
function TR.dep_00895DFC(var B: Byte; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895E58(var I: Integer; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895F10(var V: Single; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895F6C(var V: AnsiString; const S: AnsiString): Boolean; begin Result := False; end;
function TR.dep_008977B8(var V: TV3; const S: AnsiString; N: Integer): Boolean; begin Result := False; end;
function TR.dep_008960F4(O: TObject; const S: AnsiString; N: Integer): Boolean; begin Result := False; end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
procedure TL.V3; begin end;
procedure TL.V4; begin end;
procedure TL.V5; begin end;
procedure TL.V6; begin end;
procedure TL.V7; begin end;
procedure TL.V8; begin end;
procedure TL.V9; begin end;
procedure TL.V10; begin end;
procedure TL.V11; begin end;
procedure TL.V12; begin end;
procedure TL.V13; begin end;
procedure TL.V14; begin end;
procedure TL.V15; begin end;
procedure TL.V16; begin end;
procedure TL.V17; begin end;
function TX.dep_0083959C(A: TR): Boolean; begin Result := False; end;
function TX.M(A: TR): Boolean;
begin
  Result := False;
  if dep_0083959C(A) then begin
    F18.V17;
    A.dep_00895DFC(FC, 'RandomDecal');
    A.dep_00895F6C(F10, 'DefaultDecalName');
    A.dep_00895DFC(F14, 'AutoDestroyDecal');
    A.dep_008960F4(F18, 'DecalLibraryNames', 0);
    Result := True;
  end;
end;
end.
