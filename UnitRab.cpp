//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop

#include "UnitRab.h"
#include "Main.h"
#include "UnitDM.h"
//---------------------------------------------------------------------------
#pragma package(smart_init)
#pragma resource "*.dfm"
TFormRab *FormRab;
//---------------------------------------------------------------------------
__fastcall TFormRab::TFormRab(TComponent* Owner)
        : TForm(Owner)
{
}
//---------------------------------------------------------------------------
void __fastcall TFormRab::Button1Click(TObject *Sender)
{
        DM->QueryRab->Post();
        Close();      
}
//---------------------------------------------------------------------------

void __fastcall TFormRab::Button2Click(TObject *Sender)
{
        Close();        
}
//---------------------------------------------------------------------------

