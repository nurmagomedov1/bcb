//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop

#include "UnitDM.h"
#include "Main.h"
//---------------------------------------------------------------------------
#pragma package(smart_init)
#pragma resource "*.dfm"
TDM *DM;
//---------------------------------------------------------------------------
__fastcall TDM::TDM(TComponent* Owner)
        : TDataModule(Owner)
{
}
//---------------------------------------------------------------------------
void __fastcall TDM::DataModuleCreate(TObject *Sender)
{
        String exePath = ExtractFilePath(ParamStr(0));
        String dbPath = exePath + "ob.mdb";
        DM->ADOConnection1->Close();
        DM->ADOConnection1->ConnectionString = "Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Mode=Share Deny None;Jet OLEDB:System database="";Jet OLEDB:Registry Path="";Jet OLEDB:Database Password="";Jet OLEDB:Engine Type=5;Jet OLEDB:Database Locking Mode=1;Jet OLEDB:Global Partial Bulk Ops=2;Jet OLEDB:Global Bulk Transactions=1;Jet OLEDB:New Database Password="";Jet OLEDB:Create System Database=False;Jet OLEDB:Encrypt Database=False;Jet OLEDB:Don't Copy Locale on Compact=False;Jet OLEDB:Compact Without Replica Repair=False;Jet OLEDB:SFP=False;Data Source=" +  dbPath  + ";" ;

        DM->ADOConnection1->Open();
        DM->QuerySP->Open();
        DM->QueryRab->Open();
        
        
}
//---------------------------------------------------------------------------
void __fastcall TDM::QuerySPAfterScroll(TDataSet *DataSet)
{
        AnsiString sp = DataSet->FieldByName("СП")->AsString;
        DM->QueryRab->Close();
        DM->QueryRab->Parameters->ParamByName("sp")->Value = sp;
        DM->QueryRab->Open();

}
//---------------------------------------------------------------------------
void __fastcall TDM::QueryRabAfterScroll(TDataSet *DataSet)
{
        AnsiString sp = DataSet->FieldByName("СП")->AsString;
        AnsiString fio = DataSet->FieldByName("ФИО")->AsString;

        QueryPhones->Close();
        QueryPhones->Parameters->ParamByName("sp")->Value = sp;
        QueryPhones->Parameters->ParamByName("fio")->Value = fio;

        QueryPhones->Open();
        QueryModels->Open();

        
}
//---------------------------------------------------------------------------

void __fastcall TDM::QueryRabBeforeDelete(TDataSet *DataSet)
{
        DM->QueryCountPhones->Parameters->ParamByName("sp")->Value =
        DataSet->FieldByName("СП")->AsString;
        DM->QueryCountPhones->Parameters->ParamByName("fio")->Value =
        DataSet->FieldByName("ФИО")->AsString;
        DM->QueryCountPhones->Open();
        DM->QueryCountPhones->First();
        int rowsCount = DM->QueryCountPhones->FieldByName("cc")->AsInteger        ;
        if (rowsCount) {
                ShowMessage("За данным работником есть телефоны. Удаление невозможно.");
                Abort();
        }

        
}
//---------------------------------------------------------------------------

void __fastcall TDM::QuerySPBeforeDelete(TDataSet *DataSet)
{
        DM->QueryCountRab->Parameters->ParamByName("sp")->Value =
        DataSet->FieldByName("СП")->AsString;
        DM->QueryCountRab->Open();
        DM->QueryCountRab->First();
        int rowsCount = DM->QueryCountRab->FieldByName("cc")->AsInteger        ;
        if (rowsCount) {
                ShowMessage("За данным СП есть работники. Удаление невозможно.");
                Abort();
        }
        
}
//---------------------------------------------------------------------------

void __fastcall TDM::QueryModelsAfterPost(TDataSet *DataSet)
{
  FormMain->DBGridPhonesColEnter(this);
}
//---------------------------------------------------------------------------

