//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop

#include "Main.h"
//---------------------------------------------------------------------------
#pragma package(smart_init)
#pragma resource "*.dfm"
TFormMain *FormMain;
//---------------------------------------------------------------------------
__fastcall TFormMain::TFormMain(TComponent* Owner)
        : TForm(Owner)
{
}
//---------------------------------------------------------------------------
void __fastcall TFormMain::QuerySPAfterScroll(TDataSet *DataSet)
{
        AnsiString sp = DataSet->FieldByName("СП")->AsString;
        QueryRab->Close();
        QueryRab->Parameters->ParamByName("sp")->Value = sp;
        QueryRab->Open();
}
//---------------------------------------------------------------------------

void __fastcall TFormMain::FormCreate(TObject *Sender)
{
        String exePath = ExtractFilePath(ParamStr(0));
        String dbPath = exePath + "ob.mdb";
        ADOConnection1->Close();
        ADOConnection1->ConnectionString = "Provider=Microsoft.Jet.OLEDB.4.0;User ID=Admin;Mode=Share Deny None;Jet OLEDB:System database="";Jet OLEDB:Registry Path="";Jet OLEDB:Database Password="";Jet OLEDB:Engine Type=5;Jet OLEDB:Database Locking Mode=1;Jet OLEDB:Global Partial Bulk Ops=2;Jet OLEDB:Global Bulk Transactions=1;Jet OLEDB:New Database Password="";Jet OLEDB:Create System Database=False;Jet OLEDB:Encrypt Database=False;Jet OLEDB:Don't Copy Locale on Compact=False;Jet OLEDB:Compact Without Replica Repair=False;Jet OLEDB:SFP=False;Data Source=" +  dbPath  + ";" ;

        ADOConnection1->Open();
        QuerySP->Open();
        QueryModels->Open();
}
//---------------------------------------------------------------------------

void __fastcall TFormMain::QueryRabBeforePost(TDataSet *DataSet)
{
         AnsiString sp = QuerySP->FieldByName("СП")->AsString;
         DataSet->FieldByName("СП")->AsString = sp; 
}
//---------------------------------------------------------------------------

void __fastcall TFormMain::QueryRabAfterScroll(TDataSet *DataSet)
{
        AnsiString sp = DataSet->FieldByName("СП")->AsString;
        AnsiString fio = DataSet->FieldByName("ФИО")->AsString;

        QueryPhones->Close();
        QueryPhones->Parameters->ParamByName("sp")->Value = sp;
        QueryPhones->Parameters->ParamByName("fio")->Value = fio;

        QueryPhones->Open();

}
//---------------------------------------------------------------------------

void __fastcall TFormMain::QueryPhonesBeforePost(TDataSet *DataSet)
{
        AnsiString sp = QueryPhones->Parameters->ParamByName("sp")->Value;
        AnsiString fio = QueryPhones->Parameters->ParamByName("fio")->Value;
        DataSet->FieldByName("СП")->AsString = sp;
        DataSet->FieldByName("ФИО")->AsString = fio;

}
//---------------------------------------------------------------------------

void __fastcall TFormMain::QueryRabBeforeDelete(TDataSet *DataSet)
{
        QueryCountPhones->Parameters->ParamByName("sp")->Value =
        DataSet->FieldByName("СП")->AsString;
        QueryCountPhones->Parameters->ParamByName("fio")->Value =
        DataSet->FieldByName("ФИО")->AsString;
        QueryCountPhones->Open();
        QueryCountPhones->First();
        int rowsCount = QueryCountPhones->FieldByName("cc")->AsInteger        ;
        if (rowsCount) {
                ShowMessage("За данным работником есть телефоны. Удаление невозможно.");
                Abort();
        }


}
//---------------------------------------------------------------------------

void __fastcall TFormMain::QuerySPBeforeDelete(TDataSet *DataSet)
{
        QueryCountRab->Parameters->ParamByName("sp")->Value =
        DataSet->FieldByName("СП")->AsString;
        QueryCountRab->Open();
        QueryCountRab->First();
        int rowsCount = QueryCountRab->FieldByName("cc")->AsInteger        ;
        if (rowsCount) {
                ShowMessage("За данным СП есть работники. Удаление невозможно.");
                Abort();
        }

}
//---------------------------------------------------------------------------

void __fastcall TFormMain::DBGridPhonesColEnter(TObject *Sender)
{
        TColumn* TargetColumn = DBGridPhones->Columns->Items[0];
        TargetColumn->PickList->Clear();
        QueryModels->First();
        while (!QueryModels->Eof)
        {
            TargetColumn->PickList->Add(QueryModels->FieldByName("Модель")->AsString);
            QueryModels->Next();
        }

}
//---------------------------------------------------------------------------

