unit GB007CEB60;
{$G+}
interface
uses GC007CEB60;
type
TEv = procedure(Sender: TObject) of object;
TF = class(TObject)
  function dep_00546174(A: TObject; S: TObject; M1, M2: TEv; P: TObject): TObject;
end;
TH = class(TObject)
  Pad0: array[0..$1A8-5] of Byte;
  F1A8: TF;
  F1AC: TObject;
  F1B0: TF;
  procedure dep_0082618C(Sender: TObject);
  procedure dep_0082720C(Sender: TObject);
end;
TQ3 = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TObject;
end;
TQ2 = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: TQ3;
end;
TQ1 = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TQ2;
end;
TB = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Boolean;
end;
TR = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TObject;
end;
TV007CEB60 = class;
TP = class(TObject)
  Pad0: array[0..$184-5] of Byte;
  F184: TObject;
  Pad1: array[0..$1AC-$188-1] of Byte;
  F1AC: TB;
  procedure dep_00567298(O: TObject);
end;
TV007CEB60 = class(TObject)
  Pad0: array[0..$98-5] of Byte;
  F98: TR;
  Pad1: array[0..$A0-$9C-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..$184-$A1-1] of Byte;
  F184: TObject;
  function dep_007C76A8: TP;
  procedure dep_007CE7F4;
  function dep_007CCF9C: TObject;
  function sub_007CEB60: TObject;
end;
var dep_008FA5E4: TObject;
implementation
function TF.dep_00546174(A: TObject; S: TObject; M1, M2: TEv; P: TObject): TObject; begin Result := nil; end;
procedure TH.dep_0082618C(Sender: TObject); begin end;
procedure TH.dep_0082720C(Sender: TObject); begin end;
procedure TP.dep_00567298(O: TObject); begin end;
function TV007CEB60.dep_007C76A8: TP; begin Result := nil; end;
procedure TV007CEB60.dep_007CE7F4; begin end;
function TV007CEB60.dep_007CCF9C: TObject; begin Result := nil; end;
function TV007CEB60.sub_007CEB60: TObject;
var S: TObject;
begin
  if FA0 then
  begin
    if dep_007C76A8.F1AC.F28 then
    begin
      dep_007C76A8.dep_00567298(TQ1(dep_008FA508.dep_007101EC).F34.FC4.F190);
      dep_007CE7F4;
      S := dep_007CCF9C;
      if S = nil then
        S := dep_008FA5E4;
      F98.F5C := TH(dep_008FA508.dep_00710238).F1A8.dep_00546174(dep_007C76A8.F1AC, S,
        TH(dep_008FA508.dep_00710238).dep_0082618C, TH(dep_008FA508.dep_00710238).dep_0082618C, dep_007C76A8.F184);
    end
    else
      F98.F5C := nil;
    Result := F98.F5C;
  end
  else
  begin
    if dep_007C76A8.F1AC.F28 then
    begin
      dep_007C76A8.dep_00567298(TQ1(dep_008FA508.dep_007101EC).F34.FC4.F190);
      dep_007CE7F4;
      S := dep_007CCF9C;
      if S = nil then
        S := dep_008FA5E4;
      F184 := TH(dep_008FA508.dep_00710238).F1B0.dep_00546174(dep_007C76A8.F1AC, S,
        TH(dep_008FA508.dep_00710238).dep_0082720C, TH(dep_008FA508.dep_00710238).dep_0082720C, dep_007C76A8.F184);
    end
    else
      F184 := nil;
    Result := F184;
  end;
end;
end.
