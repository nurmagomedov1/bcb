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
#include <ComCtrls.hpp>
#include <ToolWin.hpp>
//---------------------------------------------------------------------------
class TFormMain : public TForm
{
__published:	// IDE-managed Components
        TDataSource *DSSP;
        TDataSource *DSRab;
        TDataSource *DSPhones;
        TDataSource *DSModels;
        TPanel *PanelSP;
        TDBGrid *DBGridSP;
        TDBNavigator *DBNSP;
        TPanel *PanelRab;
        TDBNavigator *DBNRab;
        TDBGrid *DBGridRab;
        TSplitter *Splitter1;
        TSplitter *Splitter2;
        TPanel *Panel1;
        TSplitter *Splitter3;
        TPanel *PanelPhones;
        TDBNavigator *DBNPhones;
        TDBGrid *DBGridPhones;
        TPanel *PanelModel;
        TDBGrid *DBGridModels;
        TDBNavigator *DBNModels;
        TPanel *Panel2;
        TButton *BtnPrint;
        TButton *Button1;
        void __fastcall QueryRabBeforePost(TDataSet *DataSet);
        void __fastcall QueryPhonesBeforePost(TDataSet *DataSet);
        void __fastcall DBGridPhonesColEnter(TObject *Sender);
        void __fastcall BtnPrintClick(TObject *Sender);
        void __fastcall DBGridRabDblClick(TObject *Sender);
        AnsiString __fastcall FormatFIO(const AnsiString &fio);
        void __fastcall Button1Click(TObject *Sender);
        void __fastcall FormCreate(TObject *Sender);
private:	// User declarations
public:		// User declarations
        __fastcall TFormMain(TComponent* Owner);
};
//---------------------------------------------------------------------------
extern PACKAGE TFormMain *FormMain;
//---------------------------------------------------------------------------
#endif
