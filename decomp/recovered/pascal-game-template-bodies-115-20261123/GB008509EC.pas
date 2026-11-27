unit GB008509EC;
interface
type
TVector = record X, Y, Z, W: Single; end;
TAff = record X, Y, Z: Single; end;
TRec = string[12];
TNode = class(TObject)
  Pad: array[0..$14-5] of Byte;
  F14: AnsiString;
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_00896CD4(const Name: AnsiString; const Def: TVector; N: Integer): TVector;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TNode;
end;
TDoc = class(TObject)
  constructor dep_008986C0;
  function dep_0089917C(const S: AnsiString): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TNode;
end;
TDocC = class of TDoc;
TSub = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C: TVector;
  procedure dep_00890CD0(const V: TVector);
end;
TEl = class(TObject)
  Pad: array[0..$48-5] of Byte;
  F48, F4C: TSub;
  Pad2: array[0..$A8-$50-1] of Byte;
  FA8, FB8: TVector;
  Pad3: array[0..$F0-$C8-1] of Byte;
  FF0, FF4, FF8, FFC: AnsiString;
  F100: TAff;
  procedure dep_0084F690(const V: TVector);
  procedure dep_0084F6E8(const V: TVector);
  procedure dep_0084F710(const S: AnsiString);
  procedure dep_0084F628(const S: AnsiString);
end;
TElArr = array[0..1000] of TEl;
TSet = class(TObject)
  Pad: array[0..3] of Byte;
  F8: array[0..112] of ^TElArr;
  Pad2: array[0..$394-$1CC-1] of Byte;
  F394, F398, F39C, F3A0: AnsiString;
  F3A4: TObject;
  Pad3: array[0..$3B8-$3A8-1] of Byte;
  F3B8, F3BC: Single; FM: TAff;
  F3CC: array[0..112] of Byte;
  constructor dep_0084FC68(AOwner: TObject);
  procedure dep_00850060;
  procedure dep_0084FCE4;
  procedure dep_0085066C(const S: AnsiString);
  procedure dep_008502D4(V: Single);
  procedure dep_008502F8(V: Single);
  procedure dep_0085031C(V: Single);
  procedure dep_0085070C(P: TObject);
end;
TSetC = class of TSet;
TF1C = class(TObject)
  Pad: array[0..$38-5] of Byte;
  F38: TObject;
end;
TCl = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TObject;
  F1C: TF1C;
  procedure dep_008511E0;
  procedure dep_0085093C(S: TSet);
  procedure sub_008509EC(const FileName: AnsiString);
end;
var
  dep_00894E68: TDocC;
  dep_0084E590: TSetC;
  dep_008FA850: array[0..112] of Byte;
  dep_008FA8C4: array[0..112] of string[5];
const
  dep_0085106C: string[5] = 'Count';
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean;
function dep_0084F088(const S: AnsiString): ShortInt;
function dep_004A2224(X, Y, Z: Single): TVector;
procedure dep_004A229C(var D: TVector; const S: TVector);
procedure dep_0084F218(K: Byte; var S: TRec);
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer;
implementation

function TNode.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TNode.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TNode.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TNode.dep_00896CD4(const Name: AnsiString; const Def: TVector; N: Integer): TVector; begin end;
function TNode.dep_008959B0: Integer; begin Result := 0; end;
function TNode.dep_00895D5C(I: Integer): TNode; begin Result := nil; end;
constructor TDoc.dep_008986C0; begin end;
function TDoc.dep_0089917C(const S: AnsiString): Boolean; begin Result := False; end;
function TDoc.dep_0089909C: Integer; begin Result := 0; end;
function TDoc.dep_008990A4(I: Integer): TNode; begin Result := nil; end;
procedure TSub.dep_00890CD0(const V: TVector); begin end;
procedure TEl.dep_0084F690(const V: TVector); begin end;
procedure TEl.dep_0084F6E8(const V: TVector); begin end;
procedure TEl.dep_0084F710(const S: AnsiString); begin end;
procedure TEl.dep_0084F628(const S: AnsiString); begin end;
constructor TSet.dep_0084FC68(AOwner: TObject); begin end;
procedure TSet.dep_00850060; begin end;
procedure TSet.dep_0084FCE4; begin end;
procedure TSet.dep_0085066C(const S: AnsiString); begin end;
procedure TSet.dep_008502D4(V: Single); begin end;
procedure TSet.dep_008502F8(V: Single); begin end;
procedure TSet.dep_0085031C(V: Single); begin end;
procedure TSet.dep_0085070C(P: TObject); begin end;
procedure TCl.dep_008511E0; begin end;
procedure TCl.dep_0085093C(S: TSet); begin end;
function dep_0050FBA0(V, Lo, Hi: Integer): Boolean; begin Result := False; end;
function dep_0084F088(const S: AnsiString): ShortInt; begin Result := 0; end;
function dep_004A2224(X, Y, Z: Single): TVector; begin end;
procedure dep_004A229C(var D: TVector; const S: TVector); begin end;
procedure dep_0084F218(K: Byte; var S: TRec); begin end;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;

procedure TCl.sub_008509EC(const FileName: AnsiString);
var Doc: TDoc; Node, N2, N3: TNode; I, J2, V: Integer; Idx: record V: Integer; end; S1, S2: AnsiString; Last: Integer;
  Obj: TSet; J, M: Integer; Rec: TRec; V60, V70, V80, V90: TVector;
begin
  Doc := dep_00894E68.dep_008986C0;
  if Doc.dep_0089917C(FileName) then begin
    dep_008511E0;
    for I := 0 to Doc.dep_0089909C - 1 do begin
      Node := Doc.dep_008990A4(I);
      S2 := Node.dep_00896BAC('SetName', '');
      Obj := dep_0084E590.dep_0084FC68(F18);
      Obj.F3A4 := Self;
      Obj.dep_00850060;
      for J := 0 to 112 do
        if dep_008FA850[J] > 0 then begin
          V := Node.dep_00896A8C(dep_008FA8C4[J] + dep_0085106C, 0);
          if dep_0050FBA0(V, 1, 255) then Obj.F3CC[J] := V;
        end;
      Obj.dep_0084FCE4;
      Obj.dep_0085066C(S2);
      dep_0085093C(Obj);
      Obj.F3B8 := Node.dep_00896B1C('BScale', Obj.F3B8);
      Obj.F3BC := Node.dep_00896B1C('CScale', Obj.F3BC);
      Obj.dep_008502D4(Node.dep_00896B1C('MarginX', Obj.FM.X));
      Obj.dep_008502F8(Node.dep_00896B1C('MarginY', Obj.FM.Y));
      Obj.dep_0085031C(Node.dep_00896B1C('MarginZ', Obj.FM.Z));
      S1 := '';
      Obj.F394 := Node.dep_00896BAC('SummerLibMatName', Obj.F394);
      S1 := '';
      Obj.F398 := Node.dep_00896BAC('AutumnLibMatName', Obj.F398);
      S1 := '';
      Obj.F39C := Node.dep_00896BAC('WinterLibMatName', Obj.F39C);
      S1 := '';
      Obj.F3A0 := Node.dep_00896BAC('SpringLibMatName', Obj.F3A0);
      if Obj <> nil then begin
        Obj.dep_0085070C(F1C.F38);
        for J := 0 to 112 do
          for M := 0 to Obj.F3CC[J] - 1 do begin
            dep_0084F218(J, Rec);
            Rec[9] := Chr(M);
            Obj.F8[J]^[M].dep_0084F690(dep_004A2224(1, 1, 1));
            Obj.F8[J]^[M].dep_0084F6E8(dep_004A2224(0, 0, 0));
            Obj.F8[J]^[M].F100 := Obj.FM;
            Obj.dep_0085070C(F1C.F38);
          end;
        Last := -2;
        for J2 := 0 to Node.dep_008959B0 - 1 do begin
          N2 := Node.dep_00895D5C(J2);
          if N2.dep_008959B0 > 0 then begin
            M := dep_0084F088(N2.F14); J := J; J := J; J := J;
            if M > -1 then
              for J := 0 to N2.dep_008959B0 - 1 do begin
                N3 := N2.dep_00895D5C(J);
                Idx.V := dep_0040C9B4(N3.F14, -1);
                if dep_0050FBA0(Idx.V, 0, Obj.F3CC[M] - 1) then begin
                  if M <> Last then begin
                    Obj.F8[M]^[Idx.V].FF0 := N2.F14;
                    dep_004A229C(V60, Obj.F8[M]^[Idx.V].FA8);
                    dep_004A229C(V70, Obj.F8[M]^[Idx.V].FB8);
                    dep_004A229C(V80, Obj.F8[M]^[Idx.V].F48.F1C);
                    dep_004A229C(V90, Obj.F8[M]^[Idx.V].F4C.F1C);
                    Last := M;
                  end;
                  Obj.F8[M]^[Idx.V].dep_0084F710(S1);
                  Obj.F8[M]^[Idx.V].dep_0084F628(N3.dep_00896BAC('Path', Obj.F8[M]^[Idx.V].FF8));
                  Obj.F8[M]^[Idx.V].dep_0084F690(N3.dep_00896CD4('Scale', V60, 4));
                  Obj.F8[M]^[Idx.V].dep_0084F6E8(N3.dep_00896CD4('Offset', V70, 4));
                  Obj.F8[M]^[Idx.V].F48.dep_00890CD0(N3.dep_00896CD4('direction', V80, 4));
                  Obj.F8[M]^[Idx.V].F4C.dep_00890CD0(N3.dep_00896CD4('up', V90, 4));
                end;
              end;
          end;
        end;
      end;
    end;
  end;
  Doc.Free;
end;
end.
