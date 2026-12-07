unit ValueViews;
{ Revision copy (LIT15, ScriptGUIMouse): the three partial field views of the accepted pascal-script-values
  ValueViews that the two GUI mouse routines read, unchanged. Partial views confer no native layout or lifetime. }
{$C-}{$R-}{$Q-}{$B-}
interface
type
 PField4C_Pointer=^TField4C_Pointer;TField4C_Pointer=packed record Reserved:array[0..75]of Byte;Value:Pointer;end;
 PField36C_Pointer=^TField36C_Pointer;TField36C_Pointer=packed record Reserved:array[0..875]of Byte;Value:Pointer;end;
 PField368_Pointer=^TField368_Pointer;TField368_Pointer=packed record Reserved:array[0..871]of Byte;Value:Pointer;end;
implementation
end.
