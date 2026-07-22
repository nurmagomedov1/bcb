//---------------------------------------------------------------------------

#ifndef MainH
#define MainH
//---------------------------------------------------------------------------
#include <Classes.hpp>
#include <Controls.hpp>
#include <StdCtrls.hpp>
#include <Forms.hpp>
#include <ADODB.hpp>
#include <DB.hpp>
#include <DBCtrls.hpp>
#include <DBGrids.hpp>
#include <ExtCtrls.hpp>
#include <Grids.hpp>
//---------------------------------------------------------------------------
class TFormMain : public TForm
{
__published:	// IDE-managed Components
        TADOConnection *ADOConnection1;
        TADOQuery *QuerySP;
        TDataSource *DSSP;
        TADOQuery *QueryRab;
        TDataSource *DSRab;
        TWideStringField *QueryRabDSDesigner;
        TWideStringField *QueryRabDSDesigner2;
        TADOQuery *QueryPhones;
        TDataSource *DSPhones;
        TWideStringField *QueryPhonesDSDesigner;
        TWideStringField *QueryPhonesDSDesigner2;
        TWideStringField *QueryPhonesDSDesigner3;
        TWideStringField *QueryPhonesDSDesigner4;
        TWideStringField *QueryPhonesDSDesigner5;
        TADOQuery *QueryModels;
        TDataSource *DSModels;
        TWideStringField *QueryModelsDSDesigner;
        TStringField *QueryPhonesModelLookup;
        TADOQuery *QueryCountPhones;
        TIntegerField *QueryCountPhonescc;
        TADOQuery *QueryCountRab;
        TPanel *PanelSP;
        TDBGrid *DBGridSP;
        TDBNavigator *DBNSP;
        TPanel *PanelRab;
        TDBNavigator *DBNRab;
        TDBGrid *DBGridRab;
        TSplitter *Splitter1;
        TPanel *Panel1;
        TSplitter *Splitter2;
        TPanel *PanelPhones;
        TDBNavigator *DBNPhones;
        TDBGrid *DBGridPhones;
        TPanel *PanelModel;
        TDBGrid *DBGridModels;
        TDBNavigator *DBNModels;
        TSplitter *Splitter3;
        TButton *BtnPrint;
        TAutoIncField *QueryRabDSDesigner3;
        TWideStringField *QueryRabDSDesigner4;
        TWideStringField *QueryRabDSDesigner5;
        TWideStringField *QueryRabDSDesigner6;
        TWideStringField *QueryRabDSDesigner7;
        void __fastcall QuerySPAfterScroll(TDataSet *DataSet);
        void __fastcall FormCreate(TObject *Sender);
        void __fastcall QueryRabBeforePost(TDataSet *DataSet);
        void __fastcall QueryRabAfterScroll(TDataSet *DataSet);
        void __fastcall QueryPhonesBeforePost(TDataSet *DataSet);
        void __fastcall QueryRabBeforeDelete(TDataSet *DataSet);
        void __fastcall QuerySPBeforeDelete(TDataSet *DataSet);
        void __fastcall DBGridPhonesColEnter(TObject *Sender);
        void __fastcall BtnPrintClick(TObject *Sender);
        void __fastcall DBGridRabDblClick(TObject *Sender);
private:	// User declarations
public:		// User declarations
        __fastcall TFormMain(TComponent* Owner);
};
//---------------------------------------------------------------------------
extern PACKAGE TFormMain *FormMain;
//---------------------------------------------------------------------------
#endif
