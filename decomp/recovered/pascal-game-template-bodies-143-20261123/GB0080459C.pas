unit GB0080459C;
interface
uses GC0080459C;
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TNode = class
  function dep_00896BAC(const S, D: string): string;
  function dep_00896A8C(const S: string; D: Integer): Integer;
  function dep_00896B1C(const S: string; D: Single): Single;
  function dep_008967B4(const S: string; D: Boolean): Boolean;
  function dep_008974F4(const S: string; const D: TVec3; N: Integer): TVec3;
  function dep_00896CD4(const S: string; const D: TVec4; N: Integer): TVec4;
end;
TMat = class Pad0: array[0..55] of Byte; F3C: string;
  procedure dep_004EF2C0(const S: string); end;
TVO = class function dep_00890D28: TVec3;
  procedure dep_00890D00(const V: TVec3); end;
TP = class
Pad0: array[0..63] of Byte; F44: TVO; F48: TVO; F4C: TVO; Pad1: array[0..79] of Byte; FA0: TMat; Pad2: array[0..27] of Byte; FC0: Integer; FC4: Single; FC8: Single; FCC: Single; FD0: Boolean; 
Pad3: array[0..2] of Byte; FD4: Single; Pad4: array[0..56091] of Byte; FDBF4: Byte; Pad5: array[0..2] of Byte; FDBF8: Single; FDBFC: Boolean; FDBFD: Boolean; FDBFE: Boolean; FDBFF: Boolean; 
FDC00: Boolean; FDC01: Boolean; Pad6: array[0..1] of Byte; FDC04: TVec4; FDC14: Boolean; FDC15: Boolean; FDC16: Boolean; Pad7: array[0..0] of Byte; FDC18: string; FDC1C: Integer; FDC20: Integer; 
FDC24: Integer; 
  procedure dep_0080311C(V: Integer);
  procedure dep_008030FC(V: Single);
  procedure dep_008030EC(V: Single);
  procedure dep_008030D4(V: Single);
  procedure dep_008030E4(V: Boolean);
  procedure dep_0080310C(V: Single);
  procedure dep_0080309C(V: Byte);
  procedure dep_00803138(V: Single);
  procedure dep_00803148(V: Boolean);
end;
TL = class Pad0: array[0..$8-5] of Byte; F8: string; Pad1: array[0..3] of Byte; F10: TObject; F14: TP;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3(const S: string); virtual; abstract;
  function dep_004CC5C8: Pointer;
  procedure dep_008038A8(O: TObject);
  function sub_0080459C(P1: TNode): Boolean;
end;
function dep_00895358(const A: array of string; const S: string; D: Integer): Byte;
var dep_008FA678: array[0..2] of string;
implementation
function TNode.dep_00896BAC(const S, D: string): string; begin end;
function TNode.dep_00896A8C(const S: string; D: Integer): Integer; begin Result := 0; end;
function TNode.dep_00896B1C(const S: string; D: Single): Single; begin Result := 0; end;
function TNode.dep_008967B4(const S: string; D: Boolean): Boolean; begin Result := False; end;
function TNode.dep_008974F4(const S: string; const D: TVec3; N: Integer): TVec3; begin end;
function TNode.dep_00896CD4(const S: string; const D: TVec4; N: Integer): TVec4; begin end;
procedure TMat.dep_004EF2C0(const S: string); begin end;
function TVO.dep_00890D28: TVec3; begin end;
procedure TVO.dep_00890D00(const V: TVec3); begin end;
procedure TP.dep_0080311C(V: Integer); begin end;
procedure TP.dep_008030FC(V: Single); begin end;
procedure TP.dep_008030EC(V: Single); begin end;
procedure TP.dep_008030D4(V: Single); begin end;
procedure TP.dep_008030E4(V: Boolean); begin end;
procedure TP.dep_0080310C(V: Single); begin end;
procedure TP.dep_0080309C(V: Byte); begin end;
procedure TP.dep_00803138(V: Single); begin end;
procedure TP.dep_00803148(V: Boolean); begin end;
function TL.dep_004CC5C8: Pointer; begin Result := nil; end;
procedure TL.dep_008038A8(O: TObject); begin end;
function dep_00895358(const A: array of string; const S: string; D: Integer): Byte; begin Result := 0; end;
function TL.sub_0080459C(P1: TNode): Boolean;
var S: string; M: TMI;
begin
  if P1 <> nil then begin
    V3(P1.dep_00896BAC('LibSourceName', F8));
    S := P1.dep_00896BAC('LibManagerName', '');
    if (S <> '') and (dep_004CC5C8 <> nil) and (dep_008F4D4C <> nil) then begin
      M := dep_008F4D4C.dep_0076046C(S);
      if (M <> nil) and (M.F10 <> nil) and (M.F10 <> F10) and (M.dep_0075F3C0 = 6) then dep_008038A8(M.F10);
    end;
    F14.dep_0080311C(P1.dep_00896A8C('VertLimit', F14.FC0));
    F14.dep_008030FC(P1.dep_00896B1C('TimeLimit', F14.FC4));
    F14.dep_008030EC(P1.dep_00896B1C('MinDistance', F14.FC8));
    F14.dep_008030D4(P1.dep_00896B1C('Alpha', F14.FCC));
    F14.dep_008030E4(P1.dep_008967B4('AlphaFade', F14.FD0));
    F14.dep_0080310C(P1.dep_00896B1C('UVScale', F14.FD4));
    F14.dep_0080309C(dep_00895358(dep_008FA678, P1.dep_00896BAC('MarkStyle', dep_008FA678[F14.FDBF4]), F14.FDBF4));
    F14.dep_00803138(P1.dep_00896B1C('MarkWidth', F14.FDBF8));
    F14.dep_00803148(P1.dep_008967B4('Enabled', F14.FDBFC));
    F14.FDBFD := P1.dep_008967B4('ZWrite', F14.FDBFD);
    F14.FDBFE := P1.dep_008967B4('ZTest', F14.FDBFE);
    F14.FA0.dep_004EF2C0(P1.dep_00896BAC('LibMaterialName', F14.FA0.F3C));
    F14.F44.dep_00890D00(P1.dep_008974F4('Position', F14.F44.dep_00890D28, 3));
    F14.F48.dep_00890D00(P1.dep_008974F4('Direction', F14.F48.dep_00890D28, 3));
    F14.F4C.dep_00890D00(P1.dep_008974F4('Up', F14.F4C.dep_00890D28, 3));
    F14.FDBFF := P1.dep_008967B4('UVRepeat', F14.FDBFF);
    F14.FDC00 := P1.dep_008967B4('Finish', F14.FDC00);
    F14.FDC01 := P1.dep_008967B4('UseDiff', F14.FDC01);
    F14.FDC04 := P1.dep_00896CD4('Diffuse', F14.FDC04, 4);
    F14.FDC14 := P1.dep_008967B4('UseTLF', F14.FDC14);
    F14.FDC15 := P1.dep_008967B4('UseAnim', F14.FDC15);
    F14.FDC16 := P1.dep_008967B4('AnimIgnoreBlend', F14.FDC16);
    F14.FDC18 := P1.dep_00896BAC('AnimNameOnly', F14.FDC18);
    F14.FDC1C := P1.dep_00896A8C('AnimIndOnly', F14.FDC1C);
    F14.FDC20 := P1.dep_00896A8C('AnimStartFrame', F14.FDC20);
    F14.FDC24 := P1.dep_00896A8C('AnimEndFrame', F14.FDC24);
    Result := True;
  end else Result := False;
end;

end.
