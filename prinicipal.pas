unit Prinicipal;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ActnList, Menus,
  ComCtrls, ExtCtrls, JvXPButtons, JvXPBar, JvOutlookBar, JvNavigationPane;

type

  { TfrmPrincipal }

  TfrmPrincipal = class(TForm)
    MainMenu1: TMainMenu;
    MenuItem1: TMenuItem;
    MenuItem10: TMenuItem;
    MenuItem11: TMenuItem;
    MenuItem12: TMenuItem;
    MenuItem13: TMenuItem;
    MenuItem14: TMenuItem;
    MenuItem15: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    MenuItem6: TMenuItem;
    MenuItem7: TMenuItem;
    MenuItem8: TMenuItem;
    MenuItem9: TMenuItem;
    procedure MenuItem2Click(Sender: TObject);
  private

  public
    function MessageDlg2(
    ACaption:String;
    ATitle:String;
    AText:String;
    AButtonText1:String;
    AButtonText2:String):TModalResult;


  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

uses
  CadastroPadrao;

{$R *.lfm}





//  funcoes

procedure TfrmPrincipal.MenuItem2Click(Sender: TObject);
begin
  frmCadastroVendedor.ShowModal;
end;

function TfrmPrincipal.MessageDlg2(
    ACaption:String;
    ATitle:String;
    AText:String;
    AButtonText1:String;
    AButtonText2:String):TModalResult;
begin
  Result:=mrNone;
  if ACaption=emptyStr
    then ACaption:=ExtractFileName(Application.ExeName);
  if ATitle=emptyStr
    then ATitle:='Questão:';
  with TTaskDialog.Create(self) do
  try
    Caption := ACaption;
    Title := ATitle;
    Text := AText;
    // CommonButtons deve estar vazio porque irei constituir meus próprios botões
    CommonButtons := [];
    // Note que cada botão acrescentado, devo ter um ModalResult atribuído para ele
    with TTaskDialogButtonItem(Buttons.Add) do
    begin
      Caption := AButtonText1;
      ModalResult := mrYes;
    end;
    with TTaskDialogButtonItem(Buttons.Add) do
    begin
      Caption := AButtonText2;
      ModalResult := mrNo;
    end;
    MainIcon := tdiQuestion;
    if Execute then
    begin
      Result:=ModalResult;
    end;
  finally
    Free;
  end;
end;

end.

