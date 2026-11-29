unit UItenVenda;

interface
Type TItenVenda = Class
     Public
     Nome:String;
     Id_produto:Integer;
     Quantidade:Real;
     Tamanho:string;
     Formato:String;
     Unidade:String;
     Cadarco:Boolean;
     ValUnitario:Real;
     constructor Create();overload;
     constructor Create(Nome, Tamanho, Formato, Unidade: string;Id_produto,Id_estoque:integer; Cadarco:boolean; ValUnitario:Real);overload;

End;

implementation

{ TPrazo }

constructor TItenVenda.Create(Nome, Tamanho, Formato, Unidade: string;Id_produto,Id_estoque:integer; Cadarco:boolean; ValUnitario:Real );
begin
  Self.Nome:=Nome;
  Self.Tamanho:=Tamanho;
  Self.Formato:=Formato;
  Self.Unidade:=Unidade;
  Self.Id_produto:=Id_produto;
  Self.Cadarco:=Cadarco;
end;
constructor TItenVenda.Create( );
begin

end;

end.
