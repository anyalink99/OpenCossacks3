unit GB006141A0;
interface
type
TC007C3160 = class(TObject) end;
TQ = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..31] of Byte;
  F30: Boolean;
  procedure dep_007B1D74(G: TObject);
end;
TL = class(TObject)
  function dep_007C0104(const S: AnsiString): TQ;
end;
TM = class(TObject)
  function dep_00572DF0(I: Integer): TObject;
end;
TP = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..31] of Byte;
  F30: TL;
  Pad2: array[0..15] of Byte;
  F44: Boolean;
  Pad3: array[0..54] of Byte;
  F7C: Boolean;
  procedure dep_0078E320(O: TObject);
  procedure dep_0078E444(B: Byte);
  function dep_0078EE04: TQ;
end;
TF = class(TObject)
  function dep_0078F90C(const S: AnsiString): TP;
  function dep_0078FE38: TP;
  function dep_0078F8BC: TM;
end;
TE = class(TObject)
  F4: TF;
end;
TG = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TE;
  function dep_007C7DB8: AnsiString;
end;
TV006141A0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Integer;
  F14: AnsiString;
  function dep_004CC5C8: TObject;
  procedure sub_006141A0(var DT: Double);
end;
implementation
procedure TQ.dep_007B1D74(G: TObject);
begin end;
function TL.dep_007C0104(const S: AnsiString): TQ;
begin Result := nil; end;
function TM.dep_00572DF0(I: Integer): TObject;
begin Result := nil; end;
procedure TP.dep_0078E320(O: TObject);
begin end;
procedure TP.dep_0078E444(B: Byte);
begin end;
function TP.dep_0078EE04: TQ;
begin Result := nil; end;
function TF.dep_0078F90C(const S: AnsiString): TP;
begin Result := nil; end;
function TF.dep_0078FE38: TP;
begin Result := nil; end;
function TF.dep_0078F8BC: TM;
begin Result := nil; end;
function TG.dep_007C7DB8: AnsiString;
begin Result := ''; end;
function TV006141A0.dep_004CC5C8: TObject;
begin Result := nil; end;
procedure TV006141A0.sub_006141A0(var DT: Double);
var Q: TQ; G: TG; P: TP;
begin
  FC := FC - DT;
  if FC < 0 then begin
    if dep_004CC5C8 is TC007C3160 then begin
      G := TG(dep_004CC5C8);
      P := G.FA8.F4.dep_0078F90C(F14);
      if P = nil then begin
        P := G.FA8.F4.dep_0078FE38;
        P.dep_0078E320(G.FA8.F4.dep_0078F8BC.dep_00572DF0(F10));
        P.FC := F14;
        P.dep_0078E444(2);
        P.F44 := True;
        P.F7C := True;
      end;
      Q := P.F30.dep_007C0104(G.dep_007C7DB8);
      if Q = nil then begin
        Q := P.dep_0078EE04;
        Q.FC := G.dep_007C7DB8;
        Q.F30 := False;
      end;
      Q.dep_007B1D74(G);
    end;
    Free;
  end;
end;
end.
