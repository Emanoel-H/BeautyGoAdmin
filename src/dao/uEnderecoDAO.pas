unit uEnderecoDAO;

interface

uses
  System.SysUtils, IRepositorio, uEndereco, System.Generics.Collections, uDmConexao,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Stan.Param, FireDAC.Phys.PG, DB,
  Classes, System.RegularExpressions, System.StrUtils;
type
  TEnderecoDAO = class(TInterfacedObject, IRepositorio.Repositorio<TEndereco>)
  private
    FConexao: TFDConnection;
  public
    constructor Create(AConexao: TFDConnection);

      function Inserir(AEntidade: TEndereco): int64;
      procedure Atualizar(AEntidade: TEndereco);
      procedure Deletar(AEntidade: TEndereco);
      function BuscarPorCodigo(ACodigo: string): TEndereco;
      function Listar(AEntidade: TEndereco): TFDQuery;
      function Existe(AEntidade: TEndereco): boolean;
  end;

implementation

{ TEnderecoDAO }

procedure TEnderecoDAO.Atualizar(AEntidade: TEndereco);
begin

end;

function TEnderecoDAO.BuscarPorCodigo(ACodigo: string): TEndereco;
begin

end;

constructor TEnderecoDAO.Create(AConexao: TFDConnection);
begin
  FConexao := AConexao;
end;

procedure TEnderecoDAO.Deletar(AEntidade: TEndereco);
begin

end;

function TEnderecoDAO.Existe(AEntidade: TEndereco): boolean;
begin

end;

function TEnderecoDAO.Inserir(AEntidade: TEndereco): int64;
begin

end;

function TEnderecoDAO.Listar(AEntidade: TEndereco): TFDQuery;
begin

end;

end.
