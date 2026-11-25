unit GB00591C3C;
interface
type
TR = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: AnsiString;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TR;
  function dep_008959F8(const Name: AnsiString): TR;
  function dep_00895F10(var F: Single; const Name: AnsiString): Boolean;
  function dep_00895EB4(var W: Word; const Name: AnsiString): Boolean;
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(A: TObject);
  function dep_008990A4(I: Integer): TR;
end;
TD008986C0C = class of TD008986C0;
TB4 = class(TObject)
  procedure dep_00870AF4;
  procedure dep_00870B7C(const S: AnsiString);
end;
TB8 = class(TObject)
  procedure dep_0059038C(const S: AnsiString);
end;
TV = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  FA4, FA8, FAC, FB0: Single;
  FB4: TB4;
  FB8: TB8;
  Pad1: array[0..$E8-$BC-1] of Byte;
  FE8: AnsiString;
  Pad2: array[0..$72C-$EC-1] of Byte;
  F72C: array[0..9] of Word;
  F740: array[0..9] of Single;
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
  procedure SetVisible(V: Boolean); virtual;
  procedure dep_00591904;
  procedure sub_00591C3C(A: TObject);
end;
var
  dep_00894E68: TD008986C0C;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer;
implementation
function TR.dep_008959B0: Integer; begin Result := 0; end;
function TR.dep_00895D5C(I: Integer): TR; begin Result := nil; end;
function TR.dep_008959F8(const Name: AnsiString): TR; begin Result := nil; end;
function TR.dep_00895F10(var F: Single; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895EB4(var W: Word; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TR.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(A: TObject); begin end;
function TD008986C0.dep_008990A4(I: Integer): TR; begin Result := nil; end;
procedure TB4.dep_00870AF4; begin end;
procedure TB4.dep_00870B7C(const S: AnsiString); begin end;
procedure TB8.dep_0059038C(const S: AnsiString); begin end;
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.SetVisible(V: Boolean); begin end;
procedure TV.dep_00591904; begin end;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
procedure TV.sub_00591C3C(A: TObject);
var X: TD008986C0; B: Boolean; F: Single; S: AnsiString; W: Word; I, K: Integer; N, Sub: TR;
begin
  X := dep_00894E68.dep_008986C0;
  X.dep_0089917C(A);
  N := X.dep_008990A4(0);
  if N <> nil then begin
    B := True;
    N.dep_00895DFC(B, 'visible');
    SetVisible(B);
    B := True;
    N.dep_00895DFC(B, 'active');
    FA0 := B;
    F := 400;
    N.dep_00895F10(F, 'horizont');
    FA4 := F;
    F := 100;
    N.dep_00895F10(F, 'height');
    FA8 := F;
    F := 0.01;
    N.dep_00895F10(F, 'fogdensity');
    FAC := F;
    F := 100;
    N.dep_00895F10(F, 'speedfactor');
    FB0 := F;
    Sub := N.dep_008959F8('materiallibraryinterface');
    if Sub <> nil then begin
      S := '';
      Sub.dep_00895F6C(S, 'loadfromfile');
      if S <> '' then begin
        FB4.dep_00870AF4;
        FB4.dep_00870B7C(S);
        FE8 := S;
      end;
    end;
    Sub := N.dep_008959F8('cloudscollection');
    if Sub <> nil then begin
      S := '';
      Sub.dep_00895F6C(S, 'loadfromfile');
      if S <> '' then begin
        FB8.dep_0059038C(S);
        dep_00591904;
      end;
    end;
    Sub := N.dep_008959F8('cloudscount');
    if Sub <> nil then
      for I := 0 to Sub.dep_008959B0 - 1 do begin
        K := dep_0040C9B4(Sub.dep_00895D5C(I).F14, 255);
        if K <= 9 then begin
          W := 20;
          Sub.dep_00895D5C(I).dep_00895EB4(W, #0);
          F72C[K] := W;
        end;
      end;
    Sub := N.dep_008959F8('deltacreatetime');
    if Sub <> nil then
      for I := 0 to Sub.dep_008959B0 - 1 do begin
        K := dep_0040C9B4(Sub.dep_00895D5C(I).F14, 255);
        if K <= 9 then begin
          F := 30;
          Sub.dep_00895D5C(I).dep_00895F10(F, #0);
          F740[K] := F;
        end;
      end;
  end;
  X.Free;
end;
end.
