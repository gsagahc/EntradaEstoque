unit URepositoryEstoque;

Interface
 Uses
   URepository, IBX.IBQuery,DB, System.Classes,System.SysUtils ;
Type
{ Repository }
  TRepositoryEstoque = class(TRepository)
 procedure atualizaEstoque(idProduto, IdEstoque:Integer;  Quantidade: Real);
 function buscarEstoqueAtualProduto(idProduto:integer):Integer;
  end;

implementation
Uses uMensagens;
{ TRepositoryEstoque }

procedure TRepositoryEstoque.atualizaEstoque(idProduto, IdEstoque:Integer;  Quantidade: Real);
var IBQueryResult:TIBQuery;
begin
  try
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.Close;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('UPDATE TB_ESTOQUE ' +
                              ' SET ' +
                              ' TBES_QUANTI =TBES_QUANTI - :pQuantidade ' +
                              'WHERE ID_PRODUTO=:pIdProduto ' +
                              ' AND ID_ESTOQUE= :pIdEstoque ');

    IBQueryResult.ParamByName('pIdProduto').AsInteger := idProduto  ;
    IBQueryResult.ParamByName('pIdEstoque').AsInteger :=IdEstoque ;
    IBQueryResult.ParamByName('pQuantidade').Value := Quantidade;
    IBQueryResult.ExecSQL;
    except
    on E: EDatabaseError do
    begin
      tFrmMensagens.Mensagem('Erro ao atualizar estoque. unit:URepositoryEstoque, Metodo:atualizaEstoque','E',[mbOK], E.Message);

    end;



  end;

end;

function TRepositoryEstoque.buscarEstoqueAtualProduto( idProduto: integer): Integer;
var IBQueryResult:TIBQuery;
begin
  Try
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.Close;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('SELECT TBES_QUANTI '+
                           ' FROM TB_ESTOQUE ' +
                             'WHERE ID_PRODUTO=:PPRODUTO ');
    IBQueryResult.ParamByName('PPRODUTO').AsInteger := idProduto  ;

    IBQueryResult.Open;
    if not IBQueryResult.IsEmpty then
      Result:= IBQueryResult.FieldByName('TBES_QUANTI').AsInteger
    else
       tFrmMensagens.Mensagem('Não foi localizado estoque para este item','I',[mbOK]);
  except
    on E: EDatabaseError do
    begin
      tFrmMensagens.Mensagem('Erro ao atualizar estoque. unit:URepositoryEstoque, Metodo:atualizaEstoque','E',[mbOK], E.Message);

    end;


  End;


end;

end.
