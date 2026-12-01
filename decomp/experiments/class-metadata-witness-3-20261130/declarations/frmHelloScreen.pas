unit frmHelloScreen;

{ Declarations of the native unit frmHelloScreen (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo); methods are outside this description. }

interface

uses ExtCtrls, Forms;

type
  TFormHelloScreen = class(TForm)
  published
    Image: TImage;
  end;

implementation

end.
