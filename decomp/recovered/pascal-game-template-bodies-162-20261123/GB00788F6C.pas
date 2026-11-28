unit GB00788F6C;
{$G+}
interface
uses GC00788F6C;
type
TQ = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
  function dep_004ED28C: Integer;
  function dep_004ED284: Boolean;
end;
TT = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  procedure dep_004C0710;
  procedure dep_004C18C0(C, I, W, H, F, Z: Integer);
end;
TA = class(TObject)
  function dep_004EF158: TObject;
end;
TB = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA;
end;
TV = class(TObject)
  Pad0: array[0..$D8-5] of Byte;
  FD8: TB;
  Pad1: array[0..$104-$DC-1] of Byte;
  F104: TT;
  procedure sub_00788F6C(P: TObject; C: Integer);
end;
procedure dep_004AFC34(A, B, C, D, E, F, G, H: Integer; P: Pointer); stdcall;
implementation
procedure TQ.V0; begin end; procedure TQ.V1; begin end; procedure TQ.V2; begin end; procedure TQ.V3; begin end;
procedure TQ.V4; begin end;
function TQ.V5: Integer; begin Result := 0; end;
function TQ.dep_004ED28C: Integer; begin Result := 0; end;
function TQ.dep_004ED284: Boolean; begin Result := False; end;
procedure TT.dep_004C0710; begin end;
procedure TT.dep_004C18C0(C, I, W, H, F, Z: Integer); begin end;
function TA.dep_004EF158: TObject; begin Result := nil; end;
procedure dep_004AFC34(A, B, C, D, E, F, G, H: Integer; P: Pointer); stdcall; begin end;
procedure TV.sub_00788F6C(P: TObject; C: Integer);
var
  T: TT;
  L: Integer;
  Q: TQ;
begin
  if P = FD8.FA0.dep_004EF158 then
  begin
    P := P;
    T := F104;
    T := T;
    with TQ(P) do
    begin
      L := dep_004ED28C;
      dep_004AFC34(C, 0, L, 512, 512, 0, $1907, $1401, nil);
      Q := TQ(P);
      if dep_00901B8D then
      begin
        if dep_004ED284 then dep_00902C00(C);
        T.dep_004C0710;
        T.dep_004C18C0(C, V5, 512, 512, T.F10, 0);
      end;
    end;
  end;
end;
end.
