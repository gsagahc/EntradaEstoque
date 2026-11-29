unit URepositoryEstoque;

Interface
 Uses
   URepository, IBX.IBQuery,IBX.IBDatabase, DB, System.Classes,System.SysUtils,UConnectDataBase ;
Type
{ Repository }
  TRepositoryEstoque = class(TRepository)
 procedure atualizaEstoque(idProduto,  Quantidade: Integer);
 function buscarEstoqueAtualProduto(idProduto:integer):Integer;
 function retornaIDEstoque(idProduto:Integer):Integer;
 procedure insereMovimentacaoEstoque(Tipo:String; IdProduto,
                                      Quantidade,SaldoAnteior,
                                      SaldoTotal:Integer;IdPedido:Integer=0;
                                      IdCliente:integer=0;Formato:String='');
  end;

implementation
Uses uMensagens;
{ TRepositoryEstoque }

procedure TRepositoryEstoque.atualizaEstoque(idProduto,  Quantidade: Integer);
var IBQueryResult:TIBQuery;
    idEstoque:Integer;
begin
  try
    idEstoque:=retornaIDEstoque(idProduto);
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.Close;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('UPDATE TB_ESTOQUE ' +
                              ' SET ' +
                              ' TBES_QUANTI = :pQuantidade ' +
                              'WHERE ID_PRODUTO=:pIdProduto ' +
                              ' AND ID_ESTOQUE= :pIdEstoque ');

    IBQueryResult.ParamByName('pIdProduto').AsInteger := idProduto  ;
    IBQueryResult.ParamByName('pIdEstoque').AsInteger :=IdEstoque ;
    IBQueryResult.ParamByName('pQuantidade').Value := Quantidade;
    if not Self.Database.DefaultTransaction.Active then
      Self.Database.DefaultTransaction.StartTransaction;
    IBQueryResult.ExecSQL;
    Self.Database.DefaultTransaction.Commit;
    Self.Database.CloseDataSets;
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

procedure TRepositoryEstoque.insereMovimentacaoEstoque(Tipo:String; IdProduto,
                                      Quantidade,SaldoAnteior,
                                      SaldoTotal:Integer;IdPedido:Integer=0;
                                      IdCliente:integer=0;Formato:String='');
var IBQueryResult:TIBQuery;
    IdEstoque:Integer;

begin
  try
    try
      IdEstoque:= self.retornaIDEstoque(IdProduto);
      IBQueryResult:=TIBQuery.Create(nil);
      IBQueryResult.BufferChunks:=10000;
      IBQueryResult.FetchAll;
      IBQueryResult.Database:=Self.Database;
      IBQueryResult.Close;
      IBQueryResult.SQL.Clear;
      IBQueryResult.SQL.Add('INSERT INTO TB_MOVESTOQUE '+
                                                      '(TBMOVE_DATA, '+
                                                       'TBMOVE_TIPO, '+
                                                       'ID_ESTOQUE, '+
                                                       'ID_USUARIO,  '+
                                                       'ID_PEDIDO,  '+
                                                       'ID_CLIENTE, '+
                                                       'ID_PRODUTO, '+
                                                       'TBMOVE_FORMATO, '+
                                                       'TBMOVE_SALDOANT, '+
                                                       'TBMOVE_SOMA, '+
                                                       'TBMOVE_HORA, '+
                                                       'TBMOVE_QUANT) '+
                                          'VALUES      (:TBMOVE_DATA,  '+
                                                       ':TBMOVE_TIPO, '+
                                                       ':ID_ESTOQUE, '+
                                                       ':ID_USUARIO, '+
                                                       ':ID_PEDIDO, '+
                                                       ':ID_CLIENTE, '+
                                                       ':ID_PRODUTO, '+
                                                       ':TBMOVE_FORMATO, '+
                                                       ':TBMOVE_SALDOANT,  '+
                                                       ':TBMOVE_SOMA, '+
                                                       ':TBMOVE_HORA, '+
                                                       ':TBMOVE_QUANT)'  );

      IBQueryResult.ParamByName('TBMOVE_DATA').AsDate := now() ;
      IBQueryResult.ParamByName('TBMOVE_TIPO').AsString := Tipo;
      IBQueryResult.ParamByName('ID_ESTOQUE').AsInteger :=IdEstoque ;
      IBQueryResult.ParamByName('ID_USUARIO').AsInteger := 11;
      IBQueryResult.ParamByName('ID_PEDIDO').AsInteger := IdPedido;
      IBQueryResult.ParamByName('ID_CLIENTE').AsInteger := IdCliente;
      IBQueryResult.ParamByName('ID_PRODUTO').AsInteger := idProduto  ;
      IBQueryResult.ParamByName('TBMOVE_FORMATO').AsString :=Formato ;
      IBQueryResult.ParamByName('TBMOVE_SALDOANT').AsInteger := SaldoAnteior;
      IBQueryResult.ParamByName('TBMOVE_SOMA').AsInteger := SaldoTotal  ;
      IBQueryResult.ParamByName('TBMOVE_HORA').AsDateTime :=now() ;
      IBQueryResult.ParamByName('TBMOVE_QUANT').AsInteger := Quantidade;
      if not Self.Database.DefaultTransaction.Active then
        Self.Database.DefaultTransaction.StartTransaction;
      IBQueryResult.ExecSQL;
      Self.Database.DefaultTransaction.Commit;
      Self.Database.CloseDataSets;
     
      except
      on E: EDatabaseError do
      begin
        tFrmMensagens.Mensagem('Erro ao atualizar movimentação de estoque. unit:URepositoryEstoque, Metodo:insereMovimentacaoEstoque','E',[mbOK], E.Message);
        Abort;
      end;


    end;
  finally

  end;
end;

function TRepositoryEstoque.retornaIDEstoque(idProduto: Integer): Integer;
var IBQueryResult:TIBQuery;
begin
  Try
    IBQueryResult:=TIBQuery.Create(nil);
    IBQueryResult.BufferChunks:=10000;
    IBQueryResult.FetchAll;
    IBQueryResult.Database:=Self.Database;
    IBQueryResult.Close;
    IBQueryResult.SQL.Clear;
    IBQueryResult.SQL.Add('SELECT ID_ESTOQUE '+
                           ' FROM TB_ESTOQUE ' +
                             'WHERE ID_PRODUTO=:PPRODUTO ');
    IBQueryResult.ParamByName('PPRODUTO').AsInteger := idProduto  ;

    IBQueryResult.Open;
    if not IBQueryResult.IsEmpty then
      Result:= IBQueryResult.FieldByName('ID_ESTOQUE').AsInteger
    else
       tFrmMensagens.Mensagem('Não foi localizado estoque para este produto','I',[mbOK]);
  except
    on E: EDatabaseError do
    begin
      tFrmMensagens.Mensagem('Erro ao buscar estoque. unit:URepositoryEstoque, Metodo:retornaIDEstoque','E',[mbOK], E.Message);

    end;


  End;

end;

end.
