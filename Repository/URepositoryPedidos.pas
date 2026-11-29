unit URepositoryPedidos;

interface
 Uses
   URepository, IBX.IBQuery,DB, System.Classes,System.SysUtils,DBClient ;

Type
{ Repository }
  TRepositoryClientes = class(TRepository)
    private
    public
    procedure gravarItensPedido(CDSItens:TClientDataSet);

  end;

implementation
  Uses uMensagens;

{ TRepositoryClientes }


{ TRepositoryClientes }

procedure TRepositoryClientes.gravarItensPedido(CDSItens: TClientDataSet);
var IBQueryResult:TIBQuery;
begin
  try
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('INSERT INTO tb_itenspedido  '+
                                                    '(id_produto,  '+
                                                    'tbitped_quant,  '+
                                                    'tbitped_valuni,  '+
                                                    'tbitped_valtot,  '+
                                                    'id_pedido,  '+
                                                    'id_prazo,  '+
                                                    'id_cliente,  '+
                                                    'id_usuario, '+
                                                    'tbitped_unidade,  '+
                                                    'tbitped_tipo,  '+
                                                    'tbitped_tamanho) '+
                                       ' VALUES      (:ID_PRODUTO,  '+
                                                     ':TBITPED_QUANT,  '+
                                                     ':TBITPED_VALUNI,  '+
                                                     ':TBITPED_VALTOT,  '+
                                                     ':ID_PEDIDO,  '+
                                                     ':ID_PRAZO,  '+
                                                     ':ID_CLIENTE,  '+
                                                     ':ID_USUARIO,  '+
                                                     ':TBITPED_UNIDADE, '+
                                                     ':TBITPED_TIPO, '+
                                                     ':TBITPED_TAMANHO)' );
    CDSItens.First;
    while not CDSItens.Eof do
    begin
//      IBQueryResult.ParamByName('pIdCliente').AsInteger:=idCliente;
//      IBQueryResult.ParamByName('IdPoduto').AsInteger:=IdProduto;
//      IBQueryResult.ParamByName('pIdCliente').AsInteger:=idCliente;
//      IBQueryResult.ParamByName('IdPoduto').AsInteger:=IdProduto;
//      IBQueryResult.ParamByName('pIdCliente').AsInteger:=idCliente;
//      IBQueryResult.ParamByName('IdPoduto').AsInteger:=IdProduto;
//      IBQueryResult.ParamByName('pIdCliente').AsInteger:=idCliente;
//      IBQueryResult.ParamByName('IdPoduto').AsInteger:=IdProduto;
//      IBQueryResult.ParamByName('pIdCliente').AsInteger:=idCliente;
//      IBQueryResult.ParamByName('IdPoduto').AsInteger:=IdProduto;
//      IBQueryResult.ParamByName('pIdCliente').AsInteger:=idCliente;
//      IBQueryResult.ParamByName('IdPoduto').AsInteger:=IdProduto;
//      IBQueryResult.ExecSQL;
//      CDSItens.Next;
    end;

  except
    on E: EDatabaseError do
    begin
      tFrmMensagens.Mensagem('Erro ao realizar consulta.unit:URepositoryProdutos, Metodo:verificarPrecoEspecialCliente','E',[mbOK], E.Message);

    end;
  end;
end;

end.
