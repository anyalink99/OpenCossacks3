unit GB008894C4;
interface
type
  PItem = ^TItem;
  TItem = record
    F0: Integer;
    Key: Integer;
  end;
  TArr = array[0..0] of PItem;
  PArr = ^TArr;
  TL = class(TObject)
    F4: Integer;
    F8: Integer;
    FC: PArr;
    procedure Outer;
  end;
implementation
procedure TL.Outer;

  procedure sub_008894C4(L, R: Integer; List: TL);
  var
    I, J, D, K: Integer;
    A: PArr;
    T: PItem;
  begin
    D := R - L;
    if D > 1 then
    begin
      A := List.FC;
      repeat
        I := L;
        J := R;
        K := A^[(I + J) shr 1]^.Key;
        repeat
          while K > A^[I]^.Key do Inc(I);
          while K < A^[J]^.Key do Dec(J);
          if I <= J then
          begin
            T := A^[I];
            A^[I] := A^[J];
            A^[J] := T;
            Inc(I);
            Dec(J);
          end;
        until I > J;
        if L < J then sub_008894C4(L, J, List);
        L := I;
      until I >= R;
    end
    else if D > 0 then
    begin
      A := List.FC;
      K := A^[R]^.Key;
      if K < A^[L]^.Key then
      begin
        T := A^[L * 1];
        A^[L] := PItem(Integer(A^[R]) * 1);
        A^[R] := T;
      end;
    end;
  end;

begin
  sub_008894C4(0, F8 - 1, Self);
end;
end.
