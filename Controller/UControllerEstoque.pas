unit UControllerEstoque;

interface
Uses   DB, System.Classes;
Type
{ Controller }
TControllerEstoque = class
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
Uses URepositoryEstoque;

{ TControllerEstoque }

procedure TControllerEstoque.atualizaEstoque(idProduto, Quantidade:Integer);

var Repository:TRepositoryEstoque;
begin
   Repository:=TRepositoryEstoque.Create;
   Repository.atualizaEstoque(idProduto,  Quantidade);
   Repository.Destroy;
end;

function TControllerEstoque.buscarEstoqueAtualProduto(idProduto: integer): Integer;
var Repository:TRepositoryEstoque;
begin
   Repository:=TRepositoryEstoque.Create;
   Result:=Repository.buscarEstoqueAtualProduto(idProduto);
   Repository.Destroy;
end;

procedure TControllerEstoque.insereMovimentacaoEstoque(Tipo:String; IdProduto,
                                      Quantidade,SaldoAnteior,
                                      SaldoTotal:Integer;IdPedido:Integer=0;
                                      IdCliente:integer=0;Formato:String='');

var Repository:TRepositoryEstoque;
begin
   Repository:=TRepositoryEstoque.Create;
   Repository.insereMovimentacaoEstoque(Tipo, IdProduto, Quantidade, SaldoAnteior,
                                        SaldoTotal, IdPedido, IdCliente,Formato);
   Repository.Destroy;

end;

end.
