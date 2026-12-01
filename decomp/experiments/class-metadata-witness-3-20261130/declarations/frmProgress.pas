unit frmProgress;

{ Declarations of the native unit frmProgress (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo); methods are outside this description. }

interface

uses ComCtrls, Forms;

type
  TProgressForm = class(TForm)
  published
    ProgressBarMain: TProgressBar;
  end;

implementation

end.
