unit GB00519F94;
interface
uses Variants;
type
TK = (k0, k1, k2, k3, k4, k5, k6, k7, k8, k9, k10, k11, k12, k13, k14, k15, k16, k17, k18, k19, k20, k21, k22, k23, k24, k25, k26, k27);
TNode = class(TObject) end;
TTok = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  Text: AnsiString;
  Value: Integer;
  FValue: Single;
  Pad1: array[0..$20-$14-1] of Byte;
  Kind: Byte;
end;
TA = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  FToken: TTok;
  function dep_00517DF0: TK;
  function dep_00517DB4(K: Byte): Boolean;
end;
TItem = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TNode;
  Pad1: array[0..$30-$1C-1] of Byte;
  F30: Variant;
end;
TCtx = class(TObject)
  function dep_0051FC74(const S: AnsiString): TItem;
end;
TX = class(TObject)
  function dep_00519BAC(A: TA; B: TCtx; var N: TNode; var V: Variant): Boolean;
  function sub_00519F94(A: TA; B: TCtx; var N: TNode; var V: Variant): Boolean;
end;
function dep_0051F2E8(N: TNode): Boolean;
function dep_0051F2C8(N: TNode): Boolean;
function dep_0051F30C(N: TNode): Boolean;
function dep_0051F560: TNode;
function dep_0051F580: TNode;
function dep_0051F570: TNode;
function dep_0051F578: TNode;
implementation
function TA.dep_00517DF0: TK; begin Result := k0; end;
function TA.dep_00517DB4(K: Byte): Boolean; begin Result := False; end;
function TCtx.dep_0051FC74(const S: AnsiString): TItem; begin Result := nil; end;
function TX.dep_00519BAC(A: TA; B: TCtx; var N: TNode; var V: Variant): Boolean; begin Result := False; end;
function dep_0051F2E8(N: TNode): Boolean; begin Result := False; end;
function dep_0051F2C8(N: TNode): Boolean; begin Result := False; end;
function dep_0051F30C(N: TNode): Boolean; begin Result := False; end;
function dep_0051F560: TNode; begin Result := nil; end;
function dep_0051F580: TNode; begin Result := nil; end;
function dep_0051F570: TNode; begin Result := nil; end;
function dep_0051F578: TNode; begin Result := nil; end;
function TX.sub_00519F94(A: TA; B: TCtx; var N: TNode; var V: Variant): Boolean;
var O: TObject; K: TK;
begin
  Result := False;
  K := A.dep_00517DF0;
  case K of
    k25:
      if not sub_00519F94(A, B, N, V) then Exit;
    k26:
      begin
        if not sub_00519F94(A, B, N, V) then Exit;
        if not dep_0051F2E8(N) then Exit;
        V := -V;
      end;
    k14:
      begin
        if not dep_00519BAC(A, B, N, V) then Exit;
        if not A.dep_00517DB4(15) then Exit;
      end;
    k5:
      begin
        O := B.dep_0051FC74(A.FToken.Text);
        if O = nil then Exit;
        with TItem(O) do
        begin
          V := F30;
          N := F18;
        end;
      end;
    k3:
      begin
        V := A.FToken.Value;
        N := dep_0051F560;
      end;
    k4:
      begin
        V := A.FToken.FValue;
        N := dep_0051F580;
      end;
    k2:
      begin
        V := A.FToken.Text;
        N := dep_0051F570;
      end;
    k6:
      case A.FToken.Kind of
        32:
          begin
            if not sub_00519F94(A, B, N, V) then Exit;
            if dep_0051F2C8(N) then
              V := not Integer(V)
            else if not dep_0051F30C(N) then
              V := not Boolean(V)
            else
              Exit;
          end;
        24..25:
          begin
            V := A.FToken.Kind = 24;
            N := dep_0051F578;
          end;
      else
        Exit;
      end;
  else
    Exit;
  end;
  Result := True;
end;
end.
