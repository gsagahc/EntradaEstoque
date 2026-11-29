program EntradaEstoque;

uses
  Vcl.Forms,
  UEntredaEstoque in 'GUI\UEntredaEstoque.pas' {FormEntradas},
  UConnectDataBase in 'DBConnect\UConnectDataBase.pas',
  UTextFile in 'Utils\UTextFile.pas',
  uMensagens in 'GUI\uMensagens.pas' {frmMensagens},
  UBuscarPadrao in 'GUI\UBuscarPadrao.pas' {FrmBuscarPrd},
  UBuscarProdutos in 'GUI\UBuscarProdutos.pas' {FrmBuscarProdutos},
  UQuantidade in 'GUI\UQuantidade.pas' {FrmQuantidade},
  UImpressaoEntradas in 'GUI\UImpressaoEntradas.pas' {ImpressaoEntrada};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormEntradas, FormEntradas);
  Application.Run;
end.
