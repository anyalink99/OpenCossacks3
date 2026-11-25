unit GB0080B878;
interface
{$G+}
uses GC0080B878;
type
TN = class(TObject)
  procedure dep_00895F6C(var S: AnsiString; const Name: AnsiString);
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  procedure dep_00895F10(var F: Single; const Name: AnsiString);
  procedure dep_00895DFC(var B: Boolean; const Name: AnsiString);
  procedure dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer);
  function dep_008974F4(const Name: AnsiString; const Def: TVec3; N: Integer): TVec3;
end;
T44 = class(TObject)
  procedure dep_00890CD0(const V: TVec4);
end;
TA0 = class(TObject)
  procedure dep_004EF2C0(const S: AnsiString);
end;
T10 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  Pad1: array[0..$A0-$48-1] of Byte;
  FA0: TA0;
  Pad2: array[0..3] of Byte;
  FA8: AnsiString;
  Pad3: array[0..$B8-$AC-1] of Byte;
  FB8: TVec3;
  Pad4: array[0..$D0-$C4-1] of Byte;
  FD0: TVec3;
  Pad5: array[0..$110-$DC-1] of Byte;
  F110: Boolean;
  F111: Boolean;
  F112: Boolean;
  F113: Boolean;
  F114: Boolean;
  Pad6: array[0..$11C-$115-1] of Byte;
  F11C: Boolean;
  Pad7: array[0..$13C-$11D-1] of Byte;
  F13C: AnsiString;
  F140: AnsiString;
  F144: AnsiString;
  F148: AnsiString;
  procedure dep_0080B234(S: Single);
  procedure dep_0080B24C(S: Single);
  procedure dep_0080B208(const V: TVec3);
  procedure dep_0080A294(S: Single);
  procedure dep_0080B264(S: Single);
end;
TS = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: T10;
  function sub_0080B878(Node: TN): Boolean;
end;
implementation
procedure TN.dep_00895F6C(var S: AnsiString; const Name: AnsiString); begin end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
procedure TN.dep_00895F10(var F: Single; const Name: AnsiString); begin end;
procedure TN.dep_00895DFC(var B: Boolean; const Name: AnsiString); begin end;
procedure TN.dep_00896550(var V: TVec4; const Name: AnsiString; N: Integer); begin end;
function TN.dep_008974F4(const Name: AnsiString; const Def: TVec3; N: Integer): TVec3; begin end;
procedure T44.dep_00890CD0(const V: TVec4); begin end;
procedure TA0.dep_004EF2C0(const S: AnsiString); begin end;
procedure T10.dep_0080B234(S: Single); begin end;
procedure T10.dep_0080B24C(S: Single); begin end;
procedure T10.dep_0080B208(const V: TVec3); begin end;
procedure T10.dep_0080A294(S: Single); begin end;
procedure T10.dep_0080B264(S: Single); begin end;
function TS.sub_0080B878(Node: TN): Boolean;
var S: AnsiString; F: Single; B: Boolean; V: TVec4; X: TN;
begin
  Result := False;
  if Node <> nil then begin
    S := '';
    Node.dep_00895F6C(S, 'name');
    FC := S;
    F10.FA8 := S;
    Node := Node.dep_008959F8('decal');
    if Node <> nil then begin
      S := '';
      X := Node.dep_008959F8('material');
      if X <> nil then X.dep_00895F6C(S, 'libmaterialname');
      F10.FA0.dep_004EF2C0(S);
      F10.F13C := Node.dep_00896BAC('SummerLibMaterialName', '');
      F10.F140 := Node.dep_00896BAC('AutumnLibMaterialName', '');
      F10.F144 := Node.dep_00896BAC('WinterLibMaterialName', '');
      F10.F148 := Node.dep_00896BAC('SpringLibMaterialName', '');
      F := 4.0;
      Node.dep_00895F10(F, 'width');
      F10.dep_0080B234(F);
      F := 4.0;
      Node.dep_00895F10(F, 'height');
      F10.dep_0080B24C(F);
      B := False;
      Node.dep_00895DFC(B, 'selected');
      F10.F11C := B;
      V := dep_008F4B04;
      Node.dep_00896550(V, 'position', 2);
      F10.F44.dep_00890CD0(V);
      F10.FB8 := Node.dep_008974F4('texoffset', dep_008F4A98, 2);
      F10.dep_0080B208(Node.dep_008974F4('scalefactor', dep_008F4A8C, 2));
      F10.FD0 := Node.dep_008974F4('texscale', dep_008F4A8C, 2);
      F := 0;
      Node.dep_00895F10(F, 'texrollangle');
      F10.dep_0080A294(F);
      F := 0.01;
      Node.dep_00895F10(F, 'epsilon');
      F10.dep_0080B264(F);
      B := True;
      Node.dep_00895DFC(B, 'texrotateenable');
      F10.F110 := B;
      B := True;
      Node.dep_00895DFC(B, 'texscaleenable');
      F10.F111 := B;
      B := True;
      Node.dep_00895DFC(B, 'texoffsetenable');
      F10.F112 := B;
      B := True;
      Node.dep_00895DFC(B, 'texoffsetbyrotate');
      F10.F113 := B;
      B := False;
      Node.dep_00895DFC(B, 'texflipvertical');
      F10.F114 := B;
    end;
    Result := True;
  end;
end;
end.
