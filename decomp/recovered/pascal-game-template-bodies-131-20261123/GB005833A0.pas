unit GB005833A0;
interface
type
TObj = class(TObject)
  procedure dep_004EC794(P: Pointer);
  procedure dep_004ECB24(P: Pointer);
end;
TX = class(TObject)
  procedure Outer;
end;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFCD4; stdcall;
procedure dep_004AFC6C(M: Integer); stdcall;
procedure dep_004AFE74(X, Y, Z: Single); stdcall;
procedure dep_004AFDFC(S, T: Single); stdcall;
procedure dep_004AFE94(X, Y, Z: Single); stdcall;
implementation
procedure TObj.dep_004EC794(P: Pointer); begin end;
procedure TObj.dep_004ECB24(P: Pointer); begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFC6C(M: Integer); stdcall; begin end;
procedure dep_004AFE74(X, Y, Z: Single); stdcall; begin end;
procedure dep_004AFDFC(S, T: Single); stdcall; begin end;
procedure dep_004AFE94(X, Y, Z: Single); stdcall; begin end;
procedure TX.Outer;
var L18, L14, L10: Single; LC, L8: Integer; L4: Pointer;
  procedure Touch; begin L4 := nil; L8 := LC; L18 := L10 + L14; end;
  procedure sub_005833A0(O: TObj; A, B, C, D, E: Single);
  begin
    dep_004AFDCC;
    dep_004AFE74(L18 * D, L14 * E, L10);
    O.dep_004EC794(L4);
    dep_004AFC6C(7);
    dep_004AFDFC(0, 0);
    dep_004AFE94(-A * B, -A * C, 0);
    dep_004AFDFC(1, 0);
    dep_004AFE94(A * B, -A * C, 0);
    dep_004AFDFC(1, 1);
    dep_004AFE94(A * B, A * C, 0);
    dep_004AFDFC(0, 1);
    dep_004AFE94(-A * B, A * C, 0);
    dep_004AFCD4;
    O.dep_004ECB24(L4);
    dep_004AFDBC;
  end;
begin
  L4 := nil; L8 := 0; LC := 0; L10 := 0; L14 := 0; L18 := 0;
  sub_005833A0(nil, L10, L14, L18, L10, L14);
  if L8 = LC then ;
end;
end.
