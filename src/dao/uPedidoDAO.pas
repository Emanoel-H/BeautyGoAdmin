unit uPedidoDAO;

interface
uses
  System.SysUtils, uProfissional, uServicoOferecido, uPedido, uCliente, uCategoria, System.Generics.Collections,
  uDmConexao, FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Stan.Param, FireDAC.Phys.PG, DB,
  Classes, System.RegularExpressions, System.StrUtils;
type
  TPedidoDAO = class
    private
      FConexao: TFDConnection;
    public
      constructor Create(AConexao: TFDConnection);

      function Listar(AEntidade: TPedido): TFDQuery;
      procedure AtualizarStatus(AEntidade: TPedido);
  end;
implementation

{ TPedidoDAO }

procedure TPedidoDAO.AtualizarStatus(AEntidade: TPedido);
begin

end;

constructor TPedidoDAO.Create(AConexao: TFDConnection);
begin

end;

function TPedidoDAO.Listar(AEntidade: TPedido): TFDQuery;
begin

end;

end.
