// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vtb.h for the primary calling header

#ifndef VERILATED_VTB___024ROOT_H_
#define VERILATED_VTB___024ROOT_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"


class Vtb__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vtb___024root final {
  public:

    // TRIVIALLY CONSTRUCTIBLE STATE
    ::CData/*0:0*/ tb__DOT__clk_a;
    ::CData/*0:0*/ tb__DOT__clk_b;
    ::CData/*0:0*/ tb__DOT__rst;
    ::CData/*0:0*/ tb__DOT__we;
    ::CData/*0:0*/ tb__DOT__en;
    ::CData/*7:0*/ tb__DOT__din;
    ::CData/*7:0*/ tb__DOT__d__DOT__out_q;
    ::CData/*7:0*/ tb__DOT__d__DOT__rd_q;
    ::CData/*7:0*/ tb__DOT__d__DOT__lat;
    ::CData/*7:0*/ __Vdly_Val__tb__DOT__d__DOT__mem_2;
    ::CData/*0:0*/ __Vdly_Set__tb__DOT__d__DOT__mem_4;
    ::CData/*0:0*/ __Vtrigprevexpr___TOP__tb__DOT__clk_a__0;
    ::CData/*0:0*/ __Vtrigprevexpr___TOP__tb__DOT__clk_b__0;
    ::CData/*0:0*/ __Vtrigprevexpr___TOP__tb__DOT__rst__0;
    ::SData/*9:0*/ tb__DOT__waddr;
    ::SData/*9:0*/ tb__DOT__raddr;
    ::SData/*9:0*/ __Vdly_Dim0__tb__DOT__d__DOT__mem_3;
    ::IData/*31:0*/ tb__DOT__i;
    ::IData/*31:0*/ __Vi;
    ::VlUnpacked<::CData/*7:0*/, 1024> tb__DOT__d__DOT__mem;
    ::VlUnpacked<::QData/*63:0*/, 1> __VstlTriggered;
    ::VlUnpacked<::QData/*63:0*/, 1> __VicoTriggered;
    ::VlUnpacked<::QData/*63:0*/, 1> __VactTriggered;
    ::VlUnpacked<::QData/*63:0*/, 1> __VactTriggeredAcc;
    ::VlUnpacked<::QData/*63:0*/, 1> __VnbaTriggered;
    ::VlUnpacked<::CData/*0:0*/, 4> __VtraceActivity;

    // NOT TRIVIALLY CONSTRUCTIBLE STATE
    union {
        struct {
            ::VlDelayScheduler __VdlySched;
            ::VlTriggerScheduler __VtrigSched_hb97cbead__0;
            ::VlTriggerScheduler __VtrigSched_hb97cc144__0;
            ::VlTriggerScheduler __VtrigSched_hda818345__0;
            ::VlTriggerScheduler __VtrigSched_hda82787c__0;
        } __Vnontrivs;
    };

    // INTERNAL VARIABLES
    Vtb__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Vtb___024root(Vtb__Syms* symsp, const char* namep);
    ~Vtb___024root();
    VL_UNCOPYABLE(Vtb___024root);
    VL_UNMOVABLE(Vtb___024root);

    // INTERNAL METHODS
};


#endif  // guard
