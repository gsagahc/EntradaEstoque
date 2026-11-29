unit UTextFile;

interface

uses IniFiles, Classes, Forms, System.SysUtils;
type TTextFile= class
  Function ConsultarBanco(sCaminho:string):String;
  function ConsultarUserNameAndPassword(sCaminho:string):TStringList;
  class function replacePontoeVirgula(sTextoOriginal:string):string;
  class function caminhoDaAplicacao:string;

end;  
implementation

{ TTextFile }

class function TTextFile.caminhoDaAplicacao: string;
var SCaminho:string;
begin
  sCaminho:=Application.ExeName;
  sCaminho:=Copy(sCaminho,1, pos('EntradaEstoque.exe',sCaminho)-1);
  Result:=sCaminho;
end;

function TTextFile.ConsultarBanco(sCaminho:string):String;
Var ArqIni: TIniFile;
    caminho:string;
    BancoDados:String;
begin

  ArqIni := TIniFile.Create(sCaminho+'Config.ini');
  try
    BancoDados := ArqIni.ReadString('Configuracoes', 'DATABASE', BancoDados);
    Result:=BancoDados;
  finally
    ArqIni.Free;
  end;

end;

function TTextFile.ConsultarUserNameAndPassword(sCaminho:string):TStringList;
Var ArqIni: TIniFile;
    caminho:string;
    sTexto:string;
    slResult:TStringList;
begin
  ArqIni := TIniFile.Create(sCaminho+'Config.ini');
  try
    slResult:=TStringList.Create;
    sTexto := 'SYSDBA';
    slResult.Add(sTexto);
    sTexto := 'P4o3l8l1@@';
    slResult.Add(sTexto);
    Result:=slResult;
  finally
    ArqIni.Free;
   
  end;

end;

class function TTextFile.replacePontoeVirgula(sTextoOriginal: string): string;
begin
  Result := StringReplace(sTextoOriginal, ',', '.', [rfReplaceAll]);
end;

end.
