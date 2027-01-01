unit uPedido;

interface
uses
  System.SysUtils, uCategoria, uServicoOferecido, uProfissional;
type
  TPedido = class
    private
      private
      iId: Int64;
      Categoria: TCategoria;
      Profissional: TProfissional;
      ServicoOferecido: TServicoOferecido;
      sStatus: string;
      sCodigo: string;
      cPrecoCobrado: Currency;
    public
      
    public

  end;
implementation

end.
