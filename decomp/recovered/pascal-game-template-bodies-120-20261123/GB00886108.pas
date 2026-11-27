unit GB00886108;
interface
{$G+}
uses GC00886108;
type
TN = class(TObject)
  procedure dep_00896550(var V: TVec4; const N: AnsiString; C: Integer);
  procedure dep_0089667C(var V: TVec4; const N: AnsiString; C: Integer);
  procedure dep_00895E58(var I: Integer; const N: AnsiString);
  procedure dep_00895F10(var S: Single; const N: AnsiString);
  procedure dep_00895DFC(var B: Boolean; const N: AnsiString);
end;
TA = class(TObject)
  procedure dep_00890CD0(const V: TVec4);
end;
TB = class(TObject)
  procedure dep_004E9A90(const V: TVec4);
end;
TX = class(TObject)
  Pad0: array[4..$37] of Byte;
  F38, F3C: TA;
  Pad1: array[$40..$47] of Byte;
  F48: Integer;
  F4C, F50, F54, F58, F5C: Single;
  Pad2: array[$60..$67] of Byte;
  F68, F6C: TB;
  F70, F74: Single;
  F78, F79, F7A, F7B: Boolean;
  procedure dep_008858C0(I: Integer);
  function sub_00886108(Node: TN): Boolean;
end;
implementation
procedure TN.dep_00896550(var V: TVec4; const N: AnsiString; C: Integer); begin end;
procedure TN.dep_0089667C(var V: TVec4; const N: AnsiString; C: Integer); begin end;
procedure TN.dep_00895E58(var I: Integer; const N: AnsiString); begin end;
procedure TN.dep_00895F10(var S: Single; const N: AnsiString); begin end;
procedure TN.dep_00895DFC(var B: Boolean; const N: AnsiString); begin end;
procedure TA.dep_00890CD0(const V: TVec4); begin end;
procedure TB.dep_004E9A90(const V: TVec4); begin end;
procedure TX.dep_008858C0(I: Integer); begin end;
function TX.sub_00886108(Node: TN): Boolean;
var V: TVec4; S: Single; I: Integer; B: Boolean;
begin
  Result := False;
  if Node = nil then Exit;
  V := dep_008F4AB4;
  Node.dep_00896550(V, 'FireDir', 3);
  F38.dep_00890CD0(V);
  V := dep_008F4AB4;
  Node.dep_00896550(V, 'InitialDir', 3);
  F3C.dep_00890CD0(V);
  I := 256;
  Node.dep_00895E58(I, 'MaxParticles');
  dep_008858C0(I);
  S := 1;
  Node.dep_00895F10(S, 'ParticleSize');
  F4C := S;
  V := dep_008F4B04;
  Node.dep_0089667C(V, 'InnerColor', 4);
  F68.dep_004E9A90(V);
  V := dep_008F4B04;
  Node.dep_0089667C(V, 'OuterColor', 4);
  F6C.dep_004E9A90(V);
  S := 1;
  Node.dep_00895F10(S, 'FireDensity');
  F50 := S;
  S := 0.86;
  Node.dep_00895F10(S, 'FireEvaporation');
  F54 := S;
  S := 0;
  Node.dep_00895F10(S, 'FireCrown');
  F58 := S;
  I := 3;
  Node.dep_00895E58(I, 'ParticleLife');
  F48 := I;
  S := 0;
  Node.dep_00895F10(S, 'FireBurst');
  F70 := S;
  S := 0;
  Node.dep_00895F10(S, 'FireRadius');
  F74 := S;
  B := False;
  Node.dep_00895DFC(B, 'Disabled');
  F78 := B;
  B := False;
  Node.dep_00895DFC(B, 'Paused');
  F79 := B;
  S := 0.1;
  Node.dep_00895F10(S, 'ParticleInterval');
  F5C := S;
  B := False;
  Node.dep_00895DFC(B, 'UseInterval');
  F7A := B;
  B := False;
  Node.dep_00895DFC(B, 'NoZWrite');
  F7B := B;
  Result := True;
end;
end.
