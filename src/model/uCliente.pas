unit uCliente;

interface

uses
  System.SysUtils;
type
  TCliente = class
    private
      iId: Int64;
      sNome: string;
      sCodigo: string;
      sEmail: string;
      sTelefone: string;
      sSenha: string;
      dLatitude: Double;
      dLongitude: Double;
      sEndereco: string;
    public

  end;
implementation

end.
