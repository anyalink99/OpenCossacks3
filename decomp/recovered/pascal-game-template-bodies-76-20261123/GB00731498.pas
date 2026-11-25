unit GB00731498;
interface
type
TL = class(TObject)
  function dep_00425DDC: Integer;
end;
TP = record F0, F4: Integer; end;
TE1 = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  Arr: array[0..3] of TP;
end;
TL3 = class(TL)
  function dep_0072FBD8(I: Integer): TE1;
end;
TE0 = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TL3;
end;
TL1 = class(TL)
  function dep_0072FE5C(I: Integer): TE0;
end;
TE2 = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  Arr: array[0..3] of TP;
end;
TL2 = class(TL)
  function dep_00730090(I: Integer): TE2;
end;
TI = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TL1;
  F14: TL2;
end;
TM = class(TObject)
  function dep_00576DFC(B: Byte): Pointer;
end;
T5C = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TM;
end;
T18 = class(TObject)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: T5C;
end;
TX = class(TL)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18;
  function dep_00731360(I: Integer): TI;
  procedure sub_00731498;
end;
function dep_0082E438(P: Pointer; V: Integer): Integer;
implementation
function TL.dep_00425DDC: Integer; begin end;
function TL3.dep_0072FBD8(I: Integer): TE1; begin end;
function TL1.dep_0072FE5C(I: Integer): TE0; begin end;
function TL2.dep_00730090(I: Integer): TE2; begin end;
function TM.dep_00576DFC(B: Byte): Pointer; begin end;
function TX.dep_00731360(I: Integer): TI; begin end;
function dep_0082E438(P: Pointer; V: Integer): Integer; begin end;
procedure TX.sub_00731498;
var I, J, K: Integer; B: Byte;
begin
  for I := 0 to dep_00425DDC - 1 do
  begin
    for J := 0 to dep_00731360(I).F10.dep_00425DDC - 1 do
      for K := 0 to dep_00731360(I).F10.dep_0072FE5C(J).F18.dep_00425DDC - 1 do
        for B := 0 to 3 do
          dep_00731360(I).F10.dep_0072FE5C(J).F18.dep_0072FBD8(K).Arr[B].F0 :=
            dep_0082E438(F18.F5C.F18.dep_00576DFC(B), dep_00731360(I).F10.dep_0072FE5C(J).F18.dep_0072FBD8(K).Arr[B].F4);
    for J := 0 to dep_00731360(I).F14.dep_00425DDC - 1 do
      for B := 0 to 3 do
        dep_00731360(I).F14.dep_00730090(J).Arr[B].F0 :=
          dep_0082E438(F18.F5C.F18.dep_00576DFC(B), dep_00731360(I).F14.dep_00730090(J).Arr[B].F4);
  end;
end;
end.
