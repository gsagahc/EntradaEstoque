unit UControllerEstoque;

interface
Uses   DB, System.Classes;
Type
{ Controller }
TControllerEstoque = class
  private
  public
  procedure atualizaEstoque(idProduto,IdEstoque:integer; Quantidade:Real);
  function buscarEstoqueAtualProduto( idProduto: integer): Integer;
end;
implementation
Uses URepositoryEstoque;

{ TControllerEstoque }

procedure TControllerEstoque.atualizaEstoque(idProduto,IdEstoque:integer; Quantidade:Real);

var Repository:TRepositoryEstoque;
begin
   Repository:=TRepositoryEstoque.Create;
   Repository.atualizaEstoque(idProduto, IdEstoque, Quantidade);
   Repository.Destroy;
end;

function TControllerEstoque.buscarEstoqueAtualProduto(idProduto: integer): Integer;
var Repository:TRepositoryEstoque;
begin
   Repository:=TRepositoryEstoque.Create;
   Result:=Repository.buscarEstoqueAtualProduto(idProduto);
   Repository.Destroy;
end;

end.
