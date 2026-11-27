unit GB008EC080;
{$G+}
interface
uses GC008EC080;
type
TR = class
  function dep_00896BAC(const N, Def: AnsiString): AnsiString;
  function dep_00896B1C(const N: AnsiString; Def: Single): Single;
  function dep_008959F8(const N: AnsiString): TR;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TR;
  procedure dep_008971C4(const N, V: AnsiString);
end;
TSL = class
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  function V6(I: Integer): Integer; virtual;
end;
TCB = class
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46; virtual;
  procedure V47; virtual;
  procedure V48; virtual;
  procedure V49; virtual;
  procedure V50; virtual;
  function GetIdx: Integer; virtual;
end;
TCx = class(TCB)
  Pad4: Integer; Pad8: Integer;
  FC: TObject;
  Pad10: array[0..$80-$10-1] of Byte;
  F80: AnsiString;
  Pad84: array[0..$21C-$84-1] of Byte;
  F21C: Integer;
  F220: Integer;
  Pad224: Integer;
  F228: Integer;
  function dep_008DE714: TSL;
  function dep_008DE72C: WideString;
  function dep_008DCEE8: WideString;
end;
TC00487898 = class(TObject) end;
TC00894DBC = class(TObject) end;
TC008DA7E8 = class(TCx) end;
TC0044D7B4 = class(TCx) end;
TC008D99C8 = class(TCx) end;
TOw = class
  function dep_0042E9E4: Integer;
  function dep_0042E9B8(I: Integer): TObject;
end;
TSet = class
  procedure dep_008E89E4(const A, B, C: AnsiString);
  procedure dep_008E89B4(const A, B: AnsiString);
  function dep_008E906C: TR;
  function dep_008E90B4: TR;
  function dep_008E913C: TR;
end;
TX008EC080 = class
  Pad: array[0..$368-5] of Byte;
  F368: TSet;
  procedure sub_008EC080(Owner: TOw);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089A60C(V: Extended): AnsiString;
function dep_0040C758(I: Integer): AnsiString;
implementation
function TR.dep_00896BAC(const N, Def: AnsiString): AnsiString; begin end;
function TR.dep_00896B1C(const N: AnsiString; Def: Single): Single; begin Result := 0; end;
function TR.dep_008959F8(const N: AnsiString): TR; begin Result := nil; end;
function TR.dep_008959B0: Integer; begin Result := 0; end;
function TR.dep_00895D5C(I: Integer): TR; begin Result := nil; end;
procedure TR.dep_008971C4(const N, V: AnsiString); begin end;
procedure TSL.V0; begin end; procedure TSL.V1; begin end; procedure TSL.V2; begin end;
procedure TSL.V3; begin end; procedure TSL.V4; begin end; procedure TSL.V5; begin end;
function TSL.V6(I: Integer): Integer; begin Result := 0; end;
procedure TCB.V0; begin end;
procedure TCB.V1; begin end;
procedure TCB.V2; begin end;
procedure TCB.V3; begin end;
procedure TCB.V4; begin end;
procedure TCB.V5; begin end;
procedure TCB.V6; begin end;
procedure TCB.V7; begin end;
procedure TCB.V8; begin end;
procedure TCB.V9; begin end;
procedure TCB.V10; begin end;
procedure TCB.V11; begin end;
procedure TCB.V12; begin end;
procedure TCB.V13; begin end;
procedure TCB.V14; begin end;
procedure TCB.V15; begin end;
procedure TCB.V16; begin end;
procedure TCB.V17; begin end;
procedure TCB.V18; begin end;
procedure TCB.V19; begin end;
procedure TCB.V20; begin end;
procedure TCB.V21; begin end;
procedure TCB.V22; begin end;
procedure TCB.V23; begin end;
procedure TCB.V24; begin end;
procedure TCB.V25; begin end;
procedure TCB.V26; begin end;
procedure TCB.V27; begin end;
procedure TCB.V28; begin end;
procedure TCB.V29; begin end;
procedure TCB.V30; begin end;
procedure TCB.V31; begin end;
procedure TCB.V32; begin end;
procedure TCB.V33; begin end;
procedure TCB.V34; begin end;
procedure TCB.V35; begin end;
procedure TCB.V36; begin end;
procedure TCB.V37; begin end;
procedure TCB.V38; begin end;
procedure TCB.V39; begin end;
procedure TCB.V40; begin end;
procedure TCB.V41; begin end;
procedure TCB.V42; begin end;
procedure TCB.V43; begin end;
procedure TCB.V44; begin end;
procedure TCB.V45; begin end;
procedure TCB.V46; begin end;
procedure TCB.V47; begin end;
procedure TCB.V48; begin end;
procedure TCB.V49; begin end;
procedure TCB.V50; begin end;
function TCB.GetIdx: Integer; begin Result := 0; end;
function TCx.dep_008DE714: TSL; begin Result := nil; end;
function TCx.dep_008DE72C: WideString; begin end;
function TCx.dep_008DCEE8: WideString; begin end;
function TOw.dep_0042E9E4: Integer; begin Result := 0; end;
function TOw.dep_0042E9B8(I: Integer): TObject; begin Result := nil; end;
procedure TSet.dep_008E89E4(const A, B, C: AnsiString); begin end;
procedure TSet.dep_008E89B4(const A, B: AnsiString); begin end;
function TSet.dep_008E906C: TR; begin Result := nil; end;
function TSet.dep_008E90B4: TR; begin Result := nil; end;
function TSet.dep_008E913C: TR; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_0089A60C(V: Extended): AnsiString; begin end;
function dep_0040C758(I: Integer): AnsiString; begin end;

procedure TX008EC080.sub_008EC080(Owner: TOw);
var J: Integer; Key, Val, Typ, S: AnsiString; Node, Lst, Item: TR; I: Integer; C: TCx;
begin
  for I := 0 to Owner.dep_0042E9E4 - 1 do
    if Owner.dep_0042E9B8(I) is TC00487898 then begin
      C := TCx(Owner.dep_0042E9B8(I));
      if (C.FC <> nil) and (C.FC is TC00894DBC) then begin
        if dep_0040BE30(C.F80, 'screenres') then begin
          if C.GetIdx >= 0 then begin
            F368.dep_008E89E4(TR(C.FC).dep_00896BAC('Name', ''), dep_0040C758(dep_00903874[C.dep_008DE714.V6(C.GetIdx)].W), '.Width');
            F368.dep_008E89E4(TR(C.FC).dep_00896BAC('Name', ''), dep_0040C758(dep_00903874[C.dep_008DE714.V6(C.GetIdx)].H), '.Height');
            F368.dep_008E89E4(TR(C.FC).dep_00896BAC('Name', ''), dep_0040C758(dep_00903874[C.dep_008DE714.V6(C.GetIdx)].F), '.Frequency');
          end;
        end else begin
          S := '';
          if C is TC008DA7E8 then begin
            Node := TR(C.FC).dep_008959F8('Values');
            if Node <> nil then Node := Node.dep_00895D5C(C.GetIdx);
            if Node = nil then S := C.dep_008DE72C
            else begin
              S := Node.dep_00896BAC('key', '');
              Lst := Node.dep_008959F8('Setting');
              if Lst <> nil then
                for J := 0 to Lst.dep_008959B0 - 1 do begin
                  Item := Lst.dep_00895D5C(J);
                  Key := Item.dep_00896BAC('Name', '');
                  Val := Item.dep_00896BAC('Value', '');
                  Typ := Item.dep_00896BAC('Type', '');
                  if Key <> '' then
                    if dep_0040BE30(Typ, 'engine') then F368.dep_008E906C.dep_008971C4(Key, Val)
                    else if dep_0040BE30(Typ, 'game') then F368.dep_008E90B4.dep_008971C4(Key, Val)
                    else if dep_0040BE30(Typ, 'resource') then F368.dep_008E913C.dep_008971C4(Key, Val);
                end;
            end;
          end
          else if C is TC0044D7B4 then
            S := dep_0089A60C((TR(C.FC).dep_00896B1C('values.max', 100) - TR(C.FC).dep_00896B1C('values.min', 0)) * (C.F228 / (C.F220 - C.F21C)))
          else if C is TC008D99C8 then
            S := C.dep_008DCEE8;
          F368.dep_008E89B4(TR(C.FC).dep_00896BAC('Name', ''), S);
        end;
      end;
    end;
end;
end.
