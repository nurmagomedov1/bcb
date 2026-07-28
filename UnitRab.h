//---------------------------------------------------------------------------

#ifndef UnitRabH
#define UnitRabH
//---------------------------------------------------------------------------
#include <Classes.hpp>
#include <Controls.hpp>
#include <StdCtrls.hpp>
#include <Forms.hpp>
#include <DBCtrls.hpp>
#include <Mask.hpp>
#include <DB.hpp>
//---------------------------------------------------------------------------
class TFormRab : public TForm
{
__published:	// IDE-managed Components
        TDBEdit *DBEditFio;
        TLabel *Label1;
        TDBEdit *DBEditDep;
        TLabel *Label2;
        TDBEdit *DBEditTel;
        TLabel *Label3;
        TButton *Button1;
        TDBEdit *DBEditDolj;
        TLabel *Label4;
        TLabel *Label5;
        TDBMemo *DBMemoPlace;
        TButton *Button2;
        void __fastcall Button1Click(TObject *Sender);
        void __fastcall Button2Click(TObject *Sender);
private:	// User declarations
public:		// User declarations
        __fastcall TFormRab(TComponent* Owner);
};
//---------------------------------------------------------------------------
extern PACKAGE TFormRab *FormRab;
//---------------------------------------------------------------------------
#endif
