unit GB008C1BC0;
interface
type
TEv = procedure(Sender: TObject) of object;
TL = class(TObject)
  F4: Pointer;
end;
TDL = class(TL) constructor dep_0042861C(AOwner: TObject); end;
TDLC = class of TDL;
TQ = class(TObject)
  function dep_00899DBC(A, B, C, D: Integer): Integer;
  procedure dep_00899ADC(L: TL);
end;
TDQ = class(TQ) constructor dep_008986C0; end;
TDQC = class of TDQ;
TF = class(TObject)
  Pad0: array[0..$318-5] of Byte;
  F318: TEv;
  procedure dep_0089EDDC(P: Pointer);
  procedure dep_00479174;
end;
TW = class(TObject)
  procedure dep_0070A50C(N: Integer; const S: AnsiString);
end;
TV = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract; procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract; procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract; procedure v30; virtual; abstract; procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract; procedure v40; virtual; abstract; procedure v44; virtual; abstract; procedure v48; virtual; abstract; procedure v4C; virtual; abstract; procedure v50; virtual; abstract; procedure v54; virtual; abstract; procedure v58; virtual; abstract; procedure v5C; virtual; abstract; procedure v60; virtual; abstract; procedure v64; virtual; abstract; procedure v68; virtual; abstract; procedure v6C; virtual; abstract; procedure v70; virtual; abstract; procedure v74; virtual; abstract; procedure v78; virtual; abstract; procedure v7C; virtual; abstract; procedure v80; virtual; abstract; procedure v84; virtual; abstract; procedure v88; virtual; abstract; procedure v8C; virtual; abstract; procedure v90; virtual; abstract; procedure v94; virtual; abstract; procedure v98; virtual; abstract; procedure v9C; virtual; abstract; procedure vA0; virtual; abstract; procedure vA4; virtual; abstract; procedure vA8; virtual; abstract; procedure vAC; virtual; abstract; procedure vB0; virtual; abstract; procedure vB4; virtual; abstract; procedure vB8; virtual; abstract; procedure vBC; virtual; abstract; procedure vC0; virtual; abstract; procedure vC4; virtual; abstract; 
  function vC8: Pointer; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$314-5] of Byte;
  F314: TV;
  F318: TV;
  procedure dep_008C1A60(Sender: TObject);
  procedure ButtonWatchVarsClick(Sender: TObject);
end;
var
  dep_00422D78: TDLC;
  dep_00894E68: TDQC;
function dep_00440ED0(const Caption, Prompt: AnsiString; X: Integer; var Value: AnsiString): Boolean;
function dep_00705944(A: Integer; B, C: Pointer): TW; stdcall;
function dep_0089ED84: TF;
implementation
constructor TDL.dep_0042861C(AOwner: TObject); begin end;
function TQ.dep_00899DBC(A, B, C, D: Integer): Integer; begin Result := 0; end;
procedure TQ.dep_00899ADC(L: TL); begin end;
constructor TDQ.dep_008986C0; begin end;
procedure TF.dep_0089EDDC(P: Pointer); begin end;
procedure TF.dep_00479174; begin end;
procedure TW.dep_0070A50C(N: Integer; const S: AnsiString); begin end;
procedure TX.dep_008C1A60(Sender: TObject); begin end;
function dep_00440ED0(const Caption, Prompt: AnsiString; X: Integer; var Value: AnsiString): Boolean; begin Result := False; end;
function dep_00705944(A: Integer; B, C: Pointer): TW; stdcall; begin Result := nil; end;
function dep_0089ED84: TF; begin Result := nil; end;
procedure TX.ButtonWatchVarsClick(Sender: TObject);
var S: AnsiString; L: TL; Q: TQ; N: Integer;
begin
  dep_00440ED0('Watch variables', 'Enter name of variable', 0, S);
  L := dep_00422D78.dep_0042861C(nil);
  Q := dep_00894E68.dep_008986C0;
  N := Q.dep_00899DBC(0, 0, 0, 0);
  dep_00705944(1, F318.vC8, F314.vC8).dep_0070A50C(N, S);
  Q.dep_00899ADC(L);
  dep_0089ED84.dep_0089EDDC(L.F4);
  dep_0089ED84.F318 := dep_008C1A60;
  dep_0089ED84.dep_00479174;
  Q.Free;
  L.Free;
end;
end.
