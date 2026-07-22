//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop

#include "Main.h"
#include "UnitRab.h"
#include "UnitDM.h"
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


void __fastcall TFormMain::QueryRabBeforePost(TDataSet *DataSet)
{
         AnsiString sp = DM->QuerySP->FieldByName("СП")->AsString;
         DataSet->FieldByName("СП")->AsString = sp; 
}
//---------------------------------------------------------------------------


void __fastcall TFormMain::QueryPhonesBeforePost(TDataSet *DataSet)
{
        AnsiString sp = DM->QueryPhones->Parameters->ParamByName("sp")->Value;
        AnsiString fio = DM->QueryPhones->Parameters->ParamByName("fio")->Value;
        DataSet->FieldByName("СП")->AsString = sp;
        DataSet->FieldByName("ФИО")->AsString = fio;

}
//---------------------------------------------------------------------------



void __fastcall TFormMain::DBGridPhonesColEnter(TObject *Sender)
{
        TColumn* TargetColumn = DBGridPhones->Columns->Items[0];
        TargetColumn->PickList->Clear();
        DM->QueryModels->First();
        while (!DM->QueryModels->Eof)
        {
            TargetColumn->PickList->Add(DM->QueryModels->FieldByName("Модель")->AsString);
            DM->QueryModels->Next();
        }

}
//---------------------------------------------------------------------------

void __fastcall TFormMain::BtnPrintClick(TObject *Sender)
{
CoInitialize(NULL);

try {
    AnsiString AppPath = ExtractFilePath(Application->ExeName);
    AnsiString TemplatePath = AppPath + "обязательство.dotx";

    if (!FileExists(TemplatePath)) {
        throw Exception("Шаблон не найден:\n" + TemplatePath);
    }

    Variant WordApp = Variant::CreateObject("Word.Application");
    WordApp.OlePropertySet("Visible", true);

    Variant Documents = WordApp.OlePropertyGet("Documents");
    Variant Document = Documents.OleFunction("Add", TemplatePath.c_str());

    Variant Tables = Document.OlePropertyGet("Tables");

    int TableCount = Tables.OlePropertyGet("Count");
    if (TableCount < 2) {
        throw Exception("В шаблоне найдено таблиц: : " + IntToStr(TableCount) + ". Ожидалось минимум 2.");
    }

    Variant TargetTable = Tables.OleFunction("Item", 2);

    Variant Rows = TargetTable.OlePropertyGet("Rows");
    Variant NewRow = Rows.OleFunction("Add");

    int NewRowIndex = NewRow.OlePropertyGet("Index");

    Variant Cell1 = TargetTable.OleFunction("Cell", NewRowIndex, 1);
    Cell1.OlePropertyGet("Range").OlePropertySet("Text", "смартфон");

     Variant Cell2 = TargetTable.OleFunction("Cell", NewRowIndex, 2);
    Cell2.OlePropertyGet("Range").OlePropertySet("Text", "12345");

    Variant Cell3 = TargetTable.OleFunction("Cell", NewRowIndex, 3);
    Cell3.OlePropertyGet("Range").OlePropertySet("Text", "6789");

}
catch (Exception &e) {
    ShowMessage("Ошибка OLE: " + e.Message);
}

CoUninitialize();
}
//---------------------------------------------------------------------------

void __fastcall TFormMain::DBGridRabDblClick(TObject *Sender)
{
        FormRab->ShowModal();
}
//---------------------------------------------------------------------------

