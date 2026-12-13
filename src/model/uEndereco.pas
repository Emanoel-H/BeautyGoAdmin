unit uEndereco;

interface

uses
  System.SysUtils;
type
  TEndereco = class
  private
    iId: Int64;
    sNome: string;
    sCodigo: string;
    sLogradouro: string;
    sBairro: string;
    sNumero: string;
    sCep: string;
    sReferencia: string;
    sCidade: string;
    sCodigoIBGE: string;
    sEstado: string;
    dLatitude: Double;
    dLongitude: Double;
  public

  end;
implementation

end.
