unit C3OSWSerialization;
interface
uses C3TerrainOSWModels,SysUtils;
type TUTF8Trails=array[0..255]of Byte;TUTF8Offsets=array[0..5]of Cardinal;
var UTF8Trails:TUTF8Trails;UTF8Offsets:TUTF8Offsets;
 UTF8BMP,UTF8Maximum,UTF8Replacement,UTF8Shift,UTF8Base,UTF8Mask,UTF8High,UTF8Low:Cardinal;
function StripHex(Value:AnsiString):AnsiString;
function DecodeUTF8(const s:AnsiString):WideString;
procedure NativeSetWideLength(var Value:WideString;Length:Integer);
implementation
procedure NativeSetWideLength(var Value:WideString;Length:Integer);begin Touch;SetLength(Value,Length);end;
function StripHex(Value:AnsiString):AnsiString;
begin Result:=Trim(Value);if(Length(Result)>0)and((Result[1]='#')or(Result[1]='$'))then Result:=Copy(Result,2,Length(Result)-1);end;
// Adapted from the repository's GLScene PersistentClasses.pas UTF8ToWideString,
// based on Mike Lischke's Unicode.pas. Original source/notices are retained
// in recovered/pascal-glscene-data-01/common/PersistentClasses.pas.
function DecodeUTF8(const s:AnsiString):WideString;
var
   sLength, L, J, T : Cardinal;
   ch : Cardinal;
   extraBytesToWrite : Word;
begin
   sLength:=Length(s);
   if sLength=0 then begin
      Result:='';
      Exit;
   end;

   NativeSetWideLength(Result, sLength); // create enough room

   L:=1;
   T:=1;
   while L<=Cardinal(sLength) do begin
      ch := 0;
      extraBytesToWrite := UTF8Trails[Ord(S[L])];
      for J:=extraBytesToWrite downto 1 do begin
         ch:=ch+Ord(S[L]);
         Inc(L);
         ch:=ch shl 6;
      end;
      ch:=ch+Ord(S[L]);
      Inc(L);
      ch:=ch-UTF8Offsets[extraBytesToWrite];

      if ch<=UTF8BMP then begin
         Result[T]:=WideChar(ch);
         Inc(T);
      end else if ch>UTF8Maximum then begin
         Result[T]:=WideChar(UTF8Replacement);
         Inc(T);
      end else begin
         ch:=ch-UTF8Base;
         Result[T]:=WideChar((ch shr UTF8Shift)+UTF8High);
         Inc(T);
         Result[T]:=WideChar((ch and UTF8Mask)+UTF8Low);
         Inc(T);
      end;
   end;
   NativeSetWideLength(Result, T-1); // now fix up length
end;


end.
