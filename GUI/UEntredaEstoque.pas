unit UEntredaEstoque;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, UTextFile, UConnectDataBase, Datasnap.DBClient,
  System.ImageList, Vcl.ImgList, Vcl.StdCtrls, PngImageList;

type
  TFormEntradas = class(TForm)
    PanelMain: TPanel;
    PanelControles: TPanel;
    DBGrid1: TDBGrid;
    ButtonAdicionar: TButton;
    ButtonSalvar: TButton;
    ButtonRemover: TButton;
    DSEntradas: TDataSource;
    CDSEntradas: TClientDataSet;
    CDSEntradasNOME: TStringField;
    CDSEntradasQUANTIDADE: TIntegerField;
    CDSEntradasESTOQUEANT: TIntegerField;
    CDSEntradasESTOQUEATUAL: TIntegerField;
    CDSEntradasDATA: TDateField;
    PngImageListBotoes: TPngImageList;
    Buttonfechar: TButton;
    CDSEntradasIDPRODUTO: TIntegerField;
    procedure FormCreate(Sender: TObject);
    procedure ButtonAdicionarClick(Sender: TObject);
    procedure ButtonfecharClick(Sender: TObject);
    procedure ButtonSalvarClick(Sender: TObject);
    procedure ButtonRemoverClick(Sender: TObject);
  private
    sCaminho:String;
    Conexao:TConnectDataBase;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormEntradas: TFormEntradas;

implementation
Uses UBuscarProdutos,
UFacadeProducts,
uQuantidade,
uFacadeEstoque,
UMensagens,
UImpressaoEntradas,
MidasLib;
{$R *.dfm}

procedure TFormEntradas.ButtonAdicionarClick(Sender: TObject);
var Facade:TFacadeProducts;
    FacadeEstoque:TFacadeEstoque;
    Quantidade:Integer;

begin
  Application.CreateForm(TFrmBuscarProdutos, FrmBuscarProdutos);
  FrmBuscarProdutos.Caption := 'Localizar produto';
  FrmBuscarProdutos.ShowModal;
  If FrmBuscarProdutos.IdItem <> 0  Then
  begin
    Application.CreateForm(TFrmQuantidade, FrmQuantidade);
    FrmQuantidade.ShowModal;
    Quantidade := StrToInt(FrmQuantidade.NumEdtQuant.Text);
    FreeAndNil(FrmQuantidade);
    if Quantidade> 0 then
    begin
      CDSEntradas.Append;
      CDSEntradasIDPRODUTO.AsInteger   := FrmBuscarProdutos.IdItem;
      CDSEntradasNOME.AsString         := FrmBuscarProdutos.NomeItem;
      CDSEntradasDATA.AsString         := FormatDateTime('DD/MM/YYYY', NOW());
      CDSEntradasQUANTIDADE.AsInteger  := Quantidade;
      CDSEntradasESTOQUEANT.AsInteger  := FacadeEstoque.buscarEstoqueAtualProduto(FrmBuscarProdutos.IdItem);
      CDSEntradasESTOQUEATUAL.AsInteger:= CDSEntradasESTOQUEANT.AsInteger+Quantidade;
      CDSEntradas.Post;
    end;
  End;
  FrmBuscarProdutos.Free;
end;

procedure TFormEntradas.ButtonfecharClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TFormEntradas.ButtonRemoverClick(Sender: TObject);
begin
  if Not CDSEntradas.IsEmpty then
  begin
    if (tFrmMensagens.Mensagem('Deseja remover o item: '+CDSEntradasNOME.AsString,'Q',[mbSim, mbNao])) then
    begin
      CDSEntradas.Delete;
    end;
  end;
end;

procedure TFormEntradas.ButtonSalvarClick(Sender: TObject);
var FacadeEstoque:TFacadeEstoque;
begin
  if not CDSEntradas.IsEmpty then
  begin
    try
      CDSEntradas.DisableControls;
      CDSEntradas.First;

      while not CDSEntradas.eof do
      begin
        FacadeEstoque.atualizaEstoque(CDSEntradasIDPRODUTO.AsInteger,
                                      CDSEntradasESTOQUEATUAL.AsInteger);
        FacadeEstoque.insereMovimentacaoEstoque('E',CDSEntradasIDPRODUTO.AsInteger,
                                                CDSEntradasQUANTIDADE.AsInteger ,
                                                CDSEntradasESTOQUEANT.AsInteger,
                                                CDSEntradasESTOQUEATUAL.AsInteger);
     
        CDSEntradas.next;
      end;
    finally
      CDSEntradas.EnableControls;
      if (tFrmMensagens.Mensagem('Deseja imprimir entrada','Q',[mbSim, mbNao])) then
      begin
        Application.CreateForm(TImpressaoEntrada,ImpressaoEntrada);
        ImpressaoEntrada.RLReport1.PreviewModal;
        ImpressaoEntrada.Free;
      end;

      CDSEntradas.Close;
      CDSEntradas. CreateDataSet;


      tFrmMensagens.Mensagem('Estoque inserido com sucesso!','I',[mbOK]);
    end;
  end;

end;

procedure TFormEntradas.FormCreate(Sender: TObject);

begin
  sCaminho:=Application.ExeName;
  sCaminho:=Copy(sCaminho,1, pos('EntradaEstoque.exe',sCaminho)-1);
  Conexao:=TConnectDataBase.Create;
  Conexao.ConnectDataBase(sCaminho);
  SendMessage(Handle, WM_SYSCOMMAND, SC_MAXIMIZE, 0);
  CDSEntradas.CreateDataSet;
end;

end.
