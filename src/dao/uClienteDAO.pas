unit uClienteDAO;

interface

uses
  System.SysUtils, IRepositorio, uCliente, System.Generics.Collections, uDmConexao,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Stan.Param, FireDAC.Phys.PG, DB,
  Classes, System.RegularExpressions, System.StrUtils;

type
  TClienteDAO = class(TInterfacedObject, IRepositorio.Repositorio<TCliente>)
    private
      FConexao: TFDConnection;
    public
      constructor Create(AConexao: TFDConnection);

      function Inserir(AEntidade: TCliente): int64;
      procedure Atualizar(AEntidade: TCliente);
      procedure Deletar(AEntidade: TCliente);
      function BuscarPorCodigo(ACodigo: string): TCliente;
      function Listar(AEntidade: TCliente): TFDQuery;
      function Existe(AEntidade: TCliente): boolean;

  end;
implementation

{ TClienteDAO }

procedure TClienteDAO.Atualizar(AEntidade: TCliente);
begin

end;

function TClienteDAO.BuscarPorCodigo(ACodigo: string): TCliente;
begin

end;

constructor TClienteDAO.Create(AConexao: TFDConnection);
begin
  FConexao := AConexao;
end;

procedure TClienteDAO.Deletar(AEntidade: TCliente);
begin

end;

function TClienteDAO.Existe(AEntidade: TCliente): boolean;
begin

end;

function TClienteDAO.Inserir(AEntidade: TCliente): int64;
begin

end;

function TClienteDAO.Listar(AEntidade: TCliente): TFDQuery;
begin

end;

end.
