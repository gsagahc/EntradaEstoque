unit UQuantidade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, NumEdit;

type
  TFrmQuantidade = class(TForm)
    NumEdtQuant: TNumEdit;
    BitBtn1: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmQuantidade: TFrmQuantidade;

implementation

{$R *.dfm}

procedure TFrmQuantidade.BitBtn1Click(Sender: TObject);
begin
  Close;
end;

end.
