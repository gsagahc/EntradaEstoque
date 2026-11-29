unit UFacadeEstoque;
interface
Uses DB, System.Classes, UControllerEstoque, UFacade;
type
  { Façade }
  TFacadeEstoque = class(TFacade)
  private
  public
  procedure atualizaEstoque(idProduto, Quantidade:Integer);
  function buscarEstoqueAtualProduto( idProduto: integer): Integer;
  procedure insereMovimentacaoEstoque(Tipo:String; IdProduto,
                                      Quantidade,SaldoAnteior,
                                      SaldoTotal:Integer;IdPedido:Integer=0;
                                      IdCliente:integer=0;Formato:String='');
 end;
implementation

{ TFacadeEstoque }

procedure TFacadeEstoque.atualizaEstoque(idProduto, Quantidade:Integer);
var Controller:TControllerEstoque;
begin
  Controller:=TControllerEstoque.Create;
  Controller.atualizaEstoque(idProduto,  Quantidade);
  Controller.Destroy;

end;

function TFacadeEstoque.buscarEstoqueAtualProduto(idProduto: integer): Integer;
var Controller:TControllerEstoque;
begin
  Controller:=TControllerEstoque.Create;
  Result:=Controller.buscarEstoqueAtualProduto(idProduto);
  Controller.Destroy;


end;

procedure TFacadeEstoque.insereMovimentacaoEstoque(Tipo:String; IdProduto,
                                      Quantidade,SaldoAnteior,
                                      SaldoTotal:Integer;IdPedido:Integer=0;
                                      IdCliente:integer=0;Formato:String='');
var Controller:TControllerEstoque;
begin
   Controller:=TControllerEstoque.Create;
   Controller.insereMovimentacaoEstoque(Tipo, IdProduto, Quantidade, SaldoAnteior,
                                        SaldoTotal, IdPedido, IdCliente,Formato);
   Controller.Destroy;

end;

end.
