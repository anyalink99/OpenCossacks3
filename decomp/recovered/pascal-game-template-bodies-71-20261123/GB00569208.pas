unit GB00569208;
interface
type
TQ = array[0..3] of Single;
PQ = ^TQ;
TW = class(TObject)
  function dep_004CA4D8(const V: TQ): TQ;
  function dep_004CA518(const V: TQ): TQ;
  function dep_00565C90(P: TObject; const V1: TQ; const V2: TQ; P3, P4: PQ): Boolean;
end;
TV00569208 = class(TObject)
  Pad0: array[0..$53] of Byte;
  F58: TW;
  Pad1: array[0..$43] of Byte;
  FA0: TW;
  FA4: TObject;
  function sub_00569208(const A, B: TQ; P3, P4: PQ): Boolean;
end;
procedure dep_004A229C(var D: TQ; const S: TQ);
procedure dep_004A3418(var V: TQ);
implementation
function TW.dep_004CA4D8(const V: TQ): TQ; begin end;
function TW.dep_004CA518(const V: TQ): TQ; begin end;
function TW.dep_00565C90(P: TObject; const V1: TQ; const V2: TQ; P3, P4: PQ): Boolean; begin Result := False; end;
procedure dep_004A229C(var D: TQ; const S: TQ); begin end;
procedure dep_004A3418(var V: TQ); begin end;
function TV00569208.sub_00569208(const A, B: TQ; P3, P4: PQ): Boolean;
var V1, V2: TQ;
begin
  if FA0 <> nil then begin
    dep_004A229C(V1, F58.dep_004CA4D8(A));
    dep_004A229C(V1, FA0.dep_004CA518(V1));
    dep_004A229C(V2, F58.dep_004CA4D8(B));
    dep_004A229C(V2, FA0.dep_004CA518(V2));
    dep_004A3418(V2);
    Result := FA0.dep_00565C90(FA4, V1, V2, P3, P4);
    if Result then begin
      if P3 <> nil then begin
        dep_004A229C(P3^, FA0.dep_004CA4D8(P3^));
        dep_004A229C(P3^, F58.dep_004CA518(P3^));
      end;
      if P4 <> nil then begin
        dep_004A229C(P4^, FA0.dep_004CA4D8(P4^));
        dep_004A229C(P4^, F58.dep_004CA518(P4^));
      end;
    end;
  end else
    Result := False;
end;
end.
