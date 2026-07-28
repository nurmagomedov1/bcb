//---------------------------------------------------------------------------

#ifndef UnitDMH
#define UnitDMH
//---------------------------------------------------------------------------
#include <Classes.hpp>
#include <Controls.hpp>
#include <StdCtrls.hpp>
#include <Forms.hpp>
#include <ADODB.hpp>
#include <DB.hpp>
//---------------------------------------------------------------------------
class TDM : public TDataModule
{
__published:	// IDE-managed Components
        TADOConnection *ADOConnection1;
        TADOQuery *QuerySP;
        TADOQuery *QueryCountRab;
        TADOQuery *QueryRab;
        TWideStringField *QueryRabDSDesigner;
        TWideStringField *QueryRabDSDesigner2;
        TAutoIncField *QueryRabDSDesigner3;
        TWideStringField *QueryRabDSDesigner4;
        TWideStringField *QueryRabDSDesigner5;
        TWideStringField *QueryRabDSDesigner6;
        TWideStringField *QueryRabDSDesigner7;
        TADOQuery *QueryPhones;
        TWideStringField *QueryPhonesDSDesigner;
        TWideStringField *QueryPhonesDSDesigner2;
        TWideStringField *QueryPhonesDSDesigner3;
        TWideStringField *QueryPhonesDSDesigner4;
        TWideStringField *QueryPhonesDSDesigner5;
        TADOQuery *QueryCountPhones;
        TIntegerField *QueryCountPhonescc;
        TADOQuery *QueryModels;
        TWideStringField *QueryModelsDSDesigner;
        TWideStringField *QueryRabDSDesigner8;
        void __fastcall DataModuleCreate(TObject *Sender);
        void __fastcall QuerySPAfterScroll(TDataSet *DataSet);
        void __fastcall QueryRabAfterScroll(TDataSet *DataSet);
        void __fastcall QueryRabBeforeDelete(TDataSet *DataSet);
        void __fastcall QuerySPBeforeDelete(TDataSet *DataSet);
        void __fastcall QueryModelsAfterPost(TDataSet *DataSet);
private:	// User declarations
public:		// User declarations
        __fastcall TDM(TComponent* Owner);
};
//---------------------------------------------------------------------------
extern PACKAGE TDM *DM;
//---------------------------------------------------------------------------
#endif
