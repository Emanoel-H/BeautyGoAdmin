unit uClienteService;

interface

uses
  System.SysUtils, IRepositorio, uCliente, FireDAC.Comp.Client, uClienteDAO,
  Vcl.Forms, Winapi.Windows;

type
  TClienteService = class

    private
      FDAO: Repositorio<TCliente>;
      ClienteDAO: TClienteDAO;
    public

  end;
implementation

end.
