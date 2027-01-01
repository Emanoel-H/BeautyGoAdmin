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
  end;
implementation

end.
