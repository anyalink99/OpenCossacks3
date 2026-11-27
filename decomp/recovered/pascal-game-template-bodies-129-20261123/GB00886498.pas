unit GB00886498;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TW = class(TObject)
  procedure dep_00896550(const V: TVec4; const Name: AnsiString; N: Integer);
  procedure dep_0089667C(const V: TVec4; const Name: AnsiString; N: Integer);
  procedure dep_00895E58(var I: Integer; const Name: AnsiString);
  procedure dep_00895F10(var S: Single; const Name: AnsiString);
  procedure dep_00895DFC(var B: Boolean; const Name: AnsiString);
end;
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
end;
TC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TVec4;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TA;
  F3C: TA;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Single;
  F50: Single;
  F54: Single;
  F58: Single;
  F5C: Single;
  Pad1: array[0..$68-$60-1] of Byte;
  F68: TC;
  F6C: TC;
  F70: Single;
  F74: Single;
  F78: Boolean;
  F79: Boolean;
  F7A: Boolean;
  F7B: Boolean;
  function sub_00886498(W: TW): Boolean;
end;
implementation
procedure TW.dep_00896550(const V: TVec4; const Name: AnsiString; N: Integer); begin end;
procedure TW.dep_0089667C(const V: TVec4; const Name: AnsiString; N: Integer); begin end;
procedure TW.dep_00895E58(var I: Integer; const Name: AnsiString); begin end;
procedure TW.dep_00895F10(var S: Single; const Name: AnsiString); begin end;
procedure TW.dep_00895DFC(var B: Boolean; const Name: AnsiString); begin end;
function TX.sub_00886498(W: TW): Boolean;
var I: Integer; S: Single; B: Boolean; V: TVec4;
begin
  Result := False;
  if W = nil then Exit;
  V := F38.F1C;
  W.dep_00896550(V, 'FireDir', 3);
  V := F3C.F1C;
  W.dep_00896550(V, 'InitialDir', 3);
  I := F44;
  W.dep_00895E58(I, 'MaxParticles');
  S := F4C;
  W.dep_00895F10(S, 'ParticleSize');
  V := F68.F18;
  W.dep_0089667C(V, 'InnerColor', 4);
  V := F6C.F18;
  W.dep_0089667C(V, 'OuterColor', 4);
  S := F50;
  W.dep_00895F10(S, 'FireDensity');
  S := F54;
  W.dep_00895F10(S, 'FireEvaporation');
  S := F58;
  W.dep_00895F10(S, 'FireCrown');
  I := F48;
  W.dep_00895E58(I, 'ParticleLife');
  S := F70;
  W.dep_00895F10(S, 'FireBurst');
  S := F74;
  W.dep_00895F10(S, 'FireRadius');
  B := F78;
  W.dep_00895DFC(B, 'Disabled');
  B := F79;
  W.dep_00895DFC(B, 'Paused');
  S := F5C;
  W.dep_00895F10(S, 'ParticleInterval');
  B := F7A;
  W.dep_00895DFC(B, 'UseInterval');
  B := F7B;
  W.dep_00895DFC(B, 'NoZWrite');
  Result := True;
end;
end.
