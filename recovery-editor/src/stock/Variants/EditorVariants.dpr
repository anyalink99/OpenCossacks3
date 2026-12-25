library EditorVariants;

{ References the copy routines of the Variants source; that source is compiled under another unit name because
  the compiler refuses to compile a unit called Variants that uses Variant values. }

uses
  StockVariants in 'StockVariants.pas';

function Keep(Index: Integer): Pointer; stdcall;
begin
  case Index of
    0: Result := @StockVariants._VarCopyNoInd;
    1: Result := @StockVariants._VarCopy;
    2: Result := @StockVariants._VarCast;
  else
    Result := nil;
  end;
end;

exports
  Keep;

begin
end.
