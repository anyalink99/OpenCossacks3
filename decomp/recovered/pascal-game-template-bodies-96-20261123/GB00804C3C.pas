unit GB00804C3C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TW = class(TObject)
  procedure dep_008971C4(const N, V: AnsiString);
  procedure dep_008970B0(const N: AnsiString; V: Integer);
  procedure dep_0089713C(const N: AnsiString; V: Single);
  procedure dep_00896E90(const N: AnsiString; V: Boolean);
  procedure dep_00897600(const N: AnsiString; const V: TVec3; C: Integer);
  procedure dep_008972DC(const N: AnsiString; const V: TVec4; C: Integer);
end;
TN = class(TObject)
  Pad0: array[0..$3C-$4-1] of Byte;
  F3C: AnsiString;
end;
TV = class(TObject)
  function dep_00890D28: TVec3;
end;
TB = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: TV;
  F48: TV;
  F4C: TV;
  Pad1: array[0..$A0-$50-1] of Byte;
  FA0: TN;
  Pad2: array[0..$C0-$A4-1] of Byte;
  FC0: Integer;
  FC4: Single;
  FC8: Single;
  FCC: Single;
  FD0: Boolean;
  Pad3: array[0..$D4-$D1-1] of Byte;
  FD4: Single;
  Pad4: array[0..$DBF4-$D8-1] of Byte;
  FDBF4: Byte;
  Pad5: array[0..$DBF8-$DBF5-1] of Byte;
  FDBF8: Single;
  FDBFC: Boolean;
  FDBFD: Boolean;
  FDBFE: Boolean;
  FDBFF: Boolean;
  FDC00: Boolean;
  FDC01: Boolean;
  Pad6: array[0..$DC04-$DC02-1] of Byte;
  FDC04: TVec4;
  FDC14: Boolean;
  FDC15: Boolean;
  FDC16: Boolean;
  Pad7: array[0..$DC18-$DC17-1] of Byte;
  FDC18: AnsiString;
  FDC1C: Integer;
  FDC20: Integer;
  FDC24: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: AnsiString;
  FC: Integer;
  F10: TN;
  F14: TB;
  function sub_00804C3C(P: TW): Boolean;
end;
var
  dep_008FA678: array[0..3] of AnsiString;
implementation
procedure TW.dep_008971C4(const N, V: AnsiString); begin end;
procedure TW.dep_008970B0(const N: AnsiString; V: Integer); begin end;
procedure TW.dep_0089713C(const N: AnsiString; V: Single); begin end;
procedure TW.dep_00896E90(const N: AnsiString; V: Boolean); begin end;
procedure TW.dep_00897600(const N: AnsiString; const V: TVec3; C: Integer); begin end;
procedure TW.dep_008972DC(const N: AnsiString; const V: TVec4; C: Integer); begin end;
function TV.dep_00890D28: TVec3; begin end;
function TX.sub_00804C3C(P: TW): Boolean;
begin
  if P <> nil then begin
    P.dep_008971C4('ClassName', ClassName);
    P.dep_008971C4('Name', F8);
    P.dep_008971C4('LibSourceName', F8);
    if F10 <> nil then
      P.dep_008971C4('LibManagerName', F10.F3C);
    P.dep_008970B0('VertLimit', F14.FC0);
    P.dep_0089713C('TimeLimit', F14.FC4);
    P.dep_0089713C('MinDistance', F14.FC8);
    P.dep_0089713C('Alpha', F14.FCC);
    P.dep_00896E90('AlphaFade', F14.FD0);
    P.dep_0089713C('UVScale', F14.FD4);
    P.dep_008971C4('MarkStyle', dep_008FA678[F14.FDBF4]);
    P.dep_0089713C('MarkWidth', F14.FDBF8);
    P.dep_00896E90('Enabled', F14.FDBFC);
    P.dep_00896E90('ZWrite', F14.FDBFD);
    P.dep_00896E90('ZTest', F14.FDBFE);
    P.dep_008971C4('LibMaterialName', F14.FA0.F3C);
    P.dep_00897600('Position', F14.F44.dep_00890D28, 3);
    P.dep_00897600('Direction', F14.F48.dep_00890D28, 3);
    P.dep_00897600('Up', F14.F4C.dep_00890D28, 3);
    P.dep_00896E90('UVRepeat', F14.FDBFF);
    P.dep_00896E90('Finish', F14.FDC00);
    P.dep_00896E90('UseDiff', F14.FDC01);
    P.dep_008972DC('Diffuse', F14.FDC04, 4);
    P.dep_00896E90('UseTLF', F14.FDC14);
    P.dep_00896E90('UseAnim', F14.FDC15);
    P.dep_00896E90('AnimIgnoreBlend', F14.FDC16);
    P.dep_008971C4('AnimNameOnly', F14.FDC18);
    P.dep_008970B0('AnimIndOnly', F14.FDC1C);
    P.dep_008970B0('AnimStartFrame', F14.FDC20);
    P.dep_008970B0('AnimEndFrame', F14.FDC24);
    Result := True;
  end else
    Result := False;
end;
end.
