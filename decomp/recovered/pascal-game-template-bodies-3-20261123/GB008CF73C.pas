unit GB008CF73C;
interface
type
TV008CF73C = class;
TW008CF73C = class;
TV008CF73C = class(TObject)  procedure dep_008CF494(P: Pointer); procedure sub_008CF73C(B: TW008CF73C); end;
TW008CF73C = class(TObject) Pad0: array[0..43] of Byte; FX: Pointer;  end;
implementation
procedure TV008CF73C.dep_008CF494(P: Pointer);
begin end;
procedure TV008CF73C.sub_008CF73C(B: TW008CF73C);
begin dep_008CF494(B.FX); end;
end.
