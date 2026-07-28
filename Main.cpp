//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop

#include <vector>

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
    Variant ActiveWindow = WordApp.OlePropertyGet("ActiveWindow");
    AnsiString cap = DBGridRab->DataSource->DataSet->FieldByName("ФИО")->AsString;
    ActiveWindow.OlePropertySet("Caption", cap.c_str());
    Variant Tables = Document.OlePropertyGet("Tables");


    Variant TargetTable = Tables.OleFunction("Item", 1);
    AnsiString Text = DM->QueryRab->FieldByName("Обязательство")->AsString;

    Variant Cell1 = TargetTable.OleFunction("Cell", 1, 1);
    Variant Range1 = Cell1.OlePropertyGet("Range");
    Range1.OlePropertySet("Text", Text.c_str());

    TargetTable = Tables.OleFunction("Item", 2);
    Cell1 = TargetTable.OleFunction("Cell", 1, 2);
    Range1 = Cell1.OlePropertyGet("Range");
    Range1.OlePropertySet("Text", cap.c_str());

    Cell1 = TargetTable.OleFunction("Cell", 2, 2);
    Range1 = Cell1.OlePropertyGet("Range");
    Text = DM->QueryRab->FieldByName("Департамент")->AsString;
    Range1.OlePropertySet("Text", Text.c_str());

    Cell1 = TargetTable.OleFunction("Cell", 3, 2);
    Range1 = Cell1.OlePropertyGet("Range");
    Text = DM->QueryRab->FieldByName("должность")->AsString;
    Range1.OlePropertySet("Text", Text.c_str());

    Cell1 = TargetTable.OleFunction("Cell", 4, 2);
    Range1 = Cell1.OlePropertyGet("Range");
    Text = DM->QueryRab->FieldByName("служебный телефон")->AsString;
    Range1.OlePropertySet("Text", Text.c_str());

    TargetTable = Tables.OleFunction("Item", 4);
    Cell1 = TargetTable.OleFunction("Cell", 1, 3);
    Range1 = Cell1.OlePropertyGet("Range");
    Text =  FormatFIO(cap);
    Range1.OlePropertySet("Text", Text.c_str());

//---
  TargetTable = Tables.OleFunction("Item", 3);

// ?? начинаем обход QueryPhones
DM->QueryPhones->First();

int index = 1;

while (!DM->QueryPhones->Eof)
{
    Variant Rows = TargetTable.OlePropertyGet("Rows");
    Variant NewRow = Rows.OleFunction("Add");

    int RowIndex = NewRow.OlePropertyGet("Index");

    // --- 1. Порядковый номер ---
    TargetTable.OleFunction("Cell", RowIndex, 1)
        .OlePropertyGet("Range")
        .OlePropertySet("Text", IntToStr(index).c_str());

    // --- 2. Модель ---
    AnsiString model = "";
    if (!DM->QueryPhones->FieldByName("модель")->IsNull)
        model = DM->QueryPhones->FieldByName("модель")->AsString;

    TargetTable.OleFunction("Cell", RowIndex, 2)
        .OlePropertyGet("Range")
        .OlePropertySet("Text", model.c_str());

    // --- 3. Инвентарный номер ---
    AnsiString inv = "";
    if (!DM->QueryPhones->FieldByName("инвентарный")->IsNull)
        inv = DM->QueryPhones->FieldByName("инвентарный")->AsString;

    TargetTable.OleFunction("Cell", RowIndex, 3)
        .OlePropertyGet("Range")
        .OlePropertySet("Text", inv.c_str());

    // --- 4. Серийный номер ---
    AnsiString serial = "";
    if (!DM->QueryPhones->FieldByName("серийный")->IsNull)
        serial = DM->QueryPhones->FieldByName("серийный")->AsString;

    TargetTable.OleFunction("Cell", RowIndex, 4)
        .OlePropertyGet("Range")
        .OlePropertySet("Text", serial.c_str());

    // --- 5. Местоположение (из QueryRab!) ---
    AnsiString place = "";
    if (!DM->QueryRab->FieldByName("местоположение")->IsNull)
        place = DM->QueryRab->FieldByName("местоположение")->AsString;

    TargetTable.OleFunction("Cell", RowIndex, 5)
        .OlePropertyGet("Range")
        .OlePropertySet("Text", place.c_str());

    index++;
    DM->QueryPhones->Next();
}
//---
  Variant Rows = TargetTable.OlePropertyGet("Rows");
  Variant Row2 = Rows.OleFunction("Item", 2);
  Row2.OleFunction("Delete");

// сохраняем
  AnsiString path = ExtractFilePath(Application->ExeName);
  AnsiString sp = DBGridSP->DataSource->DataSet->FieldByName("СП")->AsString;
  AnsiString fullPath = path + sp + "\\" +  cap;
  if (!DirectoryExists(path + sp))
{
    CreateDir(path + sp);
}
        Document.OleProcedure("SaveAs", fullPath.c_str());
        WordApp.OleProcedure("Quit");
        WordApp = Unassigned;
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

AnsiString _fastcall TFormMain::FormatFIO(const AnsiString &fio)
{
    std::vector<AnsiString> parts;
    AnsiString temp = "";

    // Разбиваем строку по пробелам
    for (int i = 1; i <= fio.Length(); i++)
    {
        if (fio[i] == ' ')
        {
            if (!temp.IsEmpty())
            {
                parts.push_back(temp);
                temp = "";
            }
        }
        else
        {
            temp += fio[i];
        }
    }

    if (!temp.IsEmpty())
        parts.push_back(temp);

    // Ожидаем: Фамилия Имя Отчество
    if (parts.size() < 2)
        return fio; // если формат не тот — возвращаем как есть

    AnsiString result = "";

    if (parts.size() >= 2)
        result += parts[1].SubString(1, 1) + ".";

    if (parts.size() >= 3)
        result += parts[2].SubString(1, 1) + ".";

    result += " " + parts[0];

    return result;
}
void __fastcall TFormMain::Button1Click(TObject *Sender)
{
        TDataSet * tbl = DBGridRab->DataSource->DataSet;
        tbl->First();
        while (!tbl->Eof)
        {
                BtnPrintClick(Sender);
                tbl->Next();
        }

}
//---------------------------------------------------------------------------


void __fastcall TFormMain::FormCreate(TObject *Sender)
{
     DBGridPhonesColEnter(Sender); 
}
//---------------------------------------------------------------------------

