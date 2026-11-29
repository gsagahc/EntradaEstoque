unit UFacadeEstoque;
interface
Uses DB, System.Classes, UControllerEstoque, UFacade;
type
  { Façade }
  TFacadeEstoque = class(TFacade)
  private
  public
  procedure atualizaEstoque(idProduto, IdEstoque: integer; Quantidade:Real);
  function buscarEstoqueAtualProduto( idProduto: integer): Integer;
 end;
implementation

{ TFacadeEstoque }

procedure TFacadeEstoque.atualizaEstoque(idProduto, IdEstoque: integer; Quantidade:Real);
var Controller:TControllerEstoque;
begin
  Controller:=TControllerEstoque.Create;
  Controller.atualizaEstoque(idProduto, IdEstoque,  Quantidade);
  Controller.Destroy;

end;

function TFacadeEstoque.buscarEstoqueAtualProduto(idProduto: integer): Integer;
var Controller:TControllerEstoque;
begin
  Controller:=TControllerEstoque.Create;
  Result:=Controller.buscarEstoqueAtualProduto(idProduto);
  Controller.Destroy;


end;

end.
