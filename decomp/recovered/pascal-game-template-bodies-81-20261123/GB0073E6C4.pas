unit GB0073E6C4;
interface
type
TC00742B58 = class(TObject)
  Pad0: array[0..$130-5] of Byte;
  F130: Boolean;
  F131: Boolean;
  F132: Boolean;
  Pad1: array[0..$210-$133-1] of Byte;
  F210: Boolean;
  Pad2: array[0..2] of Byte;
  F214: Pointer;
  procedure W0; virtual; procedure W1; virtual; procedure W2; virtual; procedure W3; virtual;
  procedure W4; virtual; procedure W5; virtual;
  procedure W6(const S: AnsiString); virtual;
end;
TCC = class of TC00742B58;
T158 = class(TObject)
  procedure V00; virtual; procedure V01; virtual; procedure V02; virtual; procedure V03; virtual;
  procedure V04; virtual; procedure V05; virtual; procedure V06; virtual; procedure V07; virtual;
  procedure V08; virtual; procedure V09; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual;
  function V27(C: TCC): TC00742B58; virtual;
  function dep_004CBC90(const S: AnsiString; B: Boolean): TC00742B58;
end;
TR = class(TObject)
  Pad0: array[0..$158-5] of Byte;
  F158: T158;
end;
T4 = class(TObject)
  function dep_007101F0: TR;
end;
TX = class(TObject)
  F4: T4;
  function sub_0073E6C4: TC00742B58;
end;
implementation
procedure TC00742B58.W0; begin end; procedure TC00742B58.W1; begin end; procedure TC00742B58.W2; begin end;
procedure TC00742B58.W3; begin end; procedure TC00742B58.W4; begin end; procedure TC00742B58.W5; begin end;
procedure TC00742B58.W6(const S: AnsiString); begin end;
procedure T158.V00; begin end; procedure T158.V01; begin end; procedure T158.V02; begin end; procedure T158.V03; begin end;
procedure T158.V04; begin end; procedure T158.V05; begin end; procedure T158.V06; begin end; procedure T158.V07; begin end;
procedure T158.V08; begin end; procedure T158.V09; begin end; procedure T158.V10; begin end; procedure T158.V11; begin end;
procedure T158.V12; begin end; procedure T158.V13; begin end; procedure T158.V14; begin end; procedure T158.V15; begin end;
procedure T158.V16; begin end; procedure T158.V17; begin end; procedure T158.V18; begin end; procedure T158.V19; begin end;
procedure T158.V20; begin end; procedure T158.V21; begin end; procedure T158.V22; begin end; procedure T158.V23; begin end;
procedure T158.V24; begin end; procedure T158.V25; begin end; procedure T158.V26; begin end;
function T158.V27(C: TCC): TC00742B58; begin Result := nil; end;
function T158.dep_004CBC90(const S: AnsiString; B: Boolean): TC00742B58; begin Result := nil; end;
function T4.dep_007101F0: TR; begin Result := nil; end;
function TX.sub_0073E6C4: TC00742B58;
begin
  Result := F4.dep_007101F0.F158.dep_004CBC90('editorbrush', True);
  if Result = nil then begin
    Result := F4.dep_007101F0.F158.V27(TC00742B58);
    Result.W6('editorbrush');
    Result.F131 := True;
    Result.F132 := False;
    Result.F210 := True;
    Result.F130 := True;
    Result.F214 := F4;
  end;
end;
end.
