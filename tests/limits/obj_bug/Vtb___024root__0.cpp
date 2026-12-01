// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vtb.h for the primary calling header

#include "Vtb__pch.h"

VlCoroutine Vtb___024root___eval_initial__TOP__Vtiming__0(Vtb___024root* vlSelf);
VlCoroutine Vtb___024root___eval_initial__TOP__Vtiming__1(Vtb___024root* vlSelf);
VlCoroutine Vtb___024root___eval_initial__TOP__Vtiming__2(Vtb___024root* vlSelf);

void Vtb___024root___eval_initial(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_initial\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    Vtb___024root___eval_initial__TOP__Vtiming__0(vlSelf);
    vlSelfRef.__VtraceActivity[2U] = 1U;
    Vtb___024root___eval_initial__TOP__Vtiming__1(vlSelf);
    Vtb___024root___eval_initial__TOP__Vtiming__2(vlSelf);
}

void Vtb___024root___eval_sample(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_sample\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

#ifdef VL_DEBUG
VL_ATTR_COLD void Vtb___024root___dump_triggers__ico(const ::VlUnpacked<::QData/*63:0*/, 1> &triggers, const ::std::string &tag);
#endif  // VL_DEBUG

bool Vtb___024root___eval_ico(Vtb___024root* vlSelf, ::CData/*0:0*/ firstIteration) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_ico\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__VicoTriggered[0U] = ((0xfffffffffffffffeULL 
                                      & vlSelfRef.__VicoTriggered[0U]) 
                                     | (::IData)((::IData)(firstIteration)));
#ifdef VL_DEBUG
    if (VL_UNLIKELY(vlSymsp->_vm_contextp__->debug())) {
        Vtb___024root___dump_triggers__ico(vlSelfRef.__VicoTriggered, "ico"s);
    }
#endif
    return (0U);
}

void Vtb___024root___timing_ready(Vtb___024root* vlSelf);
void Vtb___024root___trigger_orInto__act_vec_vec(::VlUnpacked<::QData/*63:0*/, 1> &out, const ::VlUnpacked<::QData/*63:0*/, 1> &in);
#ifdef VL_DEBUG
VL_ATTR_COLD void Vtb___024root___dump_triggers__act(const ::VlUnpacked<::QData/*63:0*/, 1> &triggers, const ::std::string &tag);
#endif  // VL_DEBUG
bool Vtb___024root___trigger_anySet__act(const ::VlUnpacked<::QData/*63:0*/, 1> &in);
void Vtb___024root___timing_resume(Vtb___024root* vlSelf);

bool Vtb___024root___eval_act(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_act\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::CData/*0:0*/ __VactExecute;
    // Body
    {
        // Inlined CFunc: _eval_triggers_vec__act
        vlSelfRef.__VactTriggered[0U] = (::QData)((::IData)(
                                                            (((vlSelfRef.__Vnontrivs.__VdlySched.awaitingCurrentTime() 
                                                               << 5U) 
                                                              | (((~ (::IData)(vlSelfRef.tb__DOT__clk_b)) 
                                                                  & (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_b__0)) 
                                                                 << 4U)) 
                                                             | (((((~ (::IData)(vlSelfRef.tb__DOT__clk_a)) 
                                                                   & (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_a__0)) 
                                                                  << 3U) 
                                                                 | (((::IData)(vlSelfRef.tb__DOT__rst) 
                                                                     & (~ (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__rst__0))) 
                                                                    << 2U)) 
                                                                | ((((::IData)(vlSelfRef.tb__DOT__clk_b) 
                                                                     & (~ (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_b__0))) 
                                                                    << 1U) 
                                                                   | ((::IData)(vlSelfRef.tb__DOT__clk_a) 
                                                                      & (~ (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_a__0))))))));
        vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_a__0 
            = vlSelfRef.tb__DOT__clk_a;
        vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_b__0 
            = vlSelfRef.tb__DOT__clk_b;
        vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__rst__0 
            = vlSelfRef.tb__DOT__rst;
    }
    Vtb___024root___timing_ready(vlSelf);
    Vtb___024root___trigger_orInto__act_vec_vec(vlSelfRef.__VactTriggered, vlSelfRef.__VactTriggeredAcc);
#ifdef VL_DEBUG
    if (VL_UNLIKELY(vlSymsp->_vm_contextp__->debug())) {
        Vtb___024root___dump_triggers__act(vlSelfRef.__VactTriggered, "act"s);
    }
#endif
    Vtb___024root___trigger_orInto__act_vec_vec(vlSelfRef.__VnbaTriggered, vlSelfRef.__VactTriggered);
    __VactExecute = Vtb___024root___trigger_anySet__act(vlSelfRef.__VactTriggered);
    if (__VactExecute) {
        vlSelfRef.__VactTriggeredAcc.fill(0ULL);
        Vtb___024root___timing_resume(vlSelf);
        {
            // Inlined CFunc: _eval_body__act
            if ((((0x000000000000001bULL & vlSelfRef.__VactTriggered[0U])) != 0ULL)) {
                {
                    // Inlined CFunc: _act_comb__TOP__0
                    if (vlSelfRef.tb__DOT__en) {
                        vlSelfRef.tb__DOT__d__DOT__lat 
                            = vlSelfRef.tb__DOT__d__DOT__rd_q;
                    }
                }
            }
        }
    }
    return (__VactExecute);
}

bool Vtb___024root___eval_inact(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_inact\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::CData/*0:0*/ __VinactExecute;
    // Body
    __VinactExecute = vlSelfRef.__Vnontrivs.__VdlySched.awaitingZeroDelay();
    if (__VinactExecute) {
        VL_FATAL_MT("limits.sv", 33, "", "ZERODLY: Design Verilated with '--no-sched-zero-delay', but #0 delay executed at runtime");
    }
    return (__VinactExecute);
}

void Vtb___024root___trigger_clear__act(::VlUnpacked<::QData/*63:0*/, 1> &out);

bool Vtb___024root___eval_nba(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_nba\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::CData/*0:0*/ __VnbaExecute;
    // Body
    __VnbaExecute = Vtb___024root___trigger_anySet__act(vlSelfRef.__VnbaTriggered);
    if (__VnbaExecute) {
        {
            // Inlined CFunc: _eval_body__nba
            if ((((1ULL & vlSelfRef.__VnbaTriggered[0U])) != 0ULL)) {
                {
                    // Inlined CFunc: _nba_sequent__TOP__0
                    vlSelfRef.__Vdly_Set__tb__DOT__d__DOT__mem_4 = 0U;
                    if (vlSelfRef.tb__DOT__we) {
                        vlSelfRef.__Vdly_Val__tb__DOT__d__DOT__mem_2 
                            = (0x000000ffU & ((0x00000080U 
                                               & (::IData)(vlSelfRef.tb__DOT__din))
                                               ? (4U 
                                                  ^ 
                                                  ((::IData)(0x11U) 
                                                   + (::IData)(vlSelfRef.tb__DOT__din)))
                                               : ((::IData)(0x11U) 
                                                  + (::IData)(vlSelfRef.tb__DOT__din))));
                        vlSelfRef.__Vdly_Dim0__tb__DOT__d__DOT__mem_3 
                            = vlSelfRef.tb__DOT__waddr;
                        vlSelfRef.__Vdly_Set__tb__DOT__d__DOT__mem_4 = 1U;
                    }
                }
            }
            if ((((6ULL & vlSelfRef.__VnbaTriggered[0U])) != 0ULL)) {
                {
                    // Inlined CFunc: _nba_sequent__TOP__1
                    vlSelfRef.tb__DOT__d__DOT__out_q 
                        = ((::IData)(vlSelfRef.tb__DOT__rst)
                            ? 0U : (::IData)(vlSelfRef.tb__DOT__d__DOT__lat));
                }
            }
            if ((((2ULL & vlSelfRef.__VnbaTriggered[0U])) != 0ULL)) {
                {
                    // Inlined CFunc: _nba_sequent__TOP__2
                    vlSelfRef.tb__DOT__d__DOT__rd_q 
                        = vlSelfRef.tb__DOT__d__DOT__mem
                        [vlSelfRef.tb__DOT__raddr];
                }
            }
            if ((((1ULL & vlSelfRef.__VnbaTriggered[0U])) != 0ULL)) {
                {
                    // Inlined CFunc: _nba_sequent__TOP__3
                    if (vlSelfRef.__Vdly_Set__tb__DOT__d__DOT__mem_4) {
                        vlSelfRef.tb__DOT__d__DOT__mem[vlSelfRef.__Vdly_Dim0__tb__DOT__d__DOT__mem_3] 
                            = vlSelfRef.__Vdly_Val__tb__DOT__d__DOT__mem_2;
                    }
                }
            }
            if ((((0x000000000000001bULL & vlSelfRef.__VnbaTriggered[0U])) != 0ULL)) {
                {
                    // Inlined CFunc: _act_comb__TOP__0
                    if (vlSelfRef.tb__DOT__en) {
                        vlSelfRef.tb__DOT__d__DOT__lat 
                            = vlSelfRef.tb__DOT__d__DOT__rd_q;
                    }
                }
            }
        }
        Vtb___024root___trigger_clear__act(vlSelfRef.__VnbaTriggered);
    }
    return (__VnbaExecute);
}

bool Vtb___024root___eval_obs(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_obs\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    return (0U);
}

bool Vtb___024root___eval_react(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_react\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    return (0U);
}

void Vtb___024root___eval_postponed(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_postponed\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}

void Vtb___024root____VbeforeTrig_hb97cbead__0(Vtb___024root* vlSelf, const char* __VeventDescription);
void Vtb___024root____VbeforeTrig_hb97cc144__0(Vtb___024root* vlSelf, const char* __VeventDescription);
void Vtb___024root____VbeforeTrig_hda818345__0(Vtb___024root* vlSelf, const char* __VeventDescription);
void Vtb___024root____VbeforeTrig_hda82787c__0(Vtb___024root* vlSelf, const char* __VeventDescription);

VlCoroutine Vtb___024root___eval_initial__TOP__Vtiming__0(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_initial__TOP__Vtiming__0\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::IData/*31:0*/ tb__DOT__unnamedblk1_1__DOT____Vrepeat0;
    tb__DOT__unnamedblk1_1__DOT____Vrepeat0 = 0;
    ::IData/*31:0*/ tb__DOT__unnamedblk1_2__DOT____Vrepeat1;
    tb__DOT__unnamedblk1_2__DOT____Vrepeat1 = 0;
    // Body
    vlSymsp->_vm_contextp__->dumpfile("/Users/awabchoudhury/Downloads/chipctx/tests/limits/bug.vcd"s);
    vlSymsp->_traceDumpOpen();
    tb__DOT__unnamedblk1_1__DOT____Vrepeat0 = 3U;
    while (VL_LTS_III(32, 0U, tb__DOT__unnamedblk1_1__DOT____Vrepeat0)) {
        Vtb___024root____VbeforeTrig_hb97cbead__0(vlSelf, 
                                                  "@(posedge tb.clk_a)");
        co_await vlSelfRef.__Vnontrivs.__VtrigSched_hb97cbead__0.trigger(0U, 
                                                                         nullptr, 
                                                                         "@(posedge tb.clk_a)", 
                                                                         "limits.sv", 
                                                                         43);
        vlSelfRef.__VtraceActivity[3U] = 1U;
        tb__DOT__unnamedblk1_1__DOT____Vrepeat0 = (tb__DOT__unnamedblk1_1__DOT____Vrepeat0 
                                                   - (::IData)(1U));
    }
    vlSelfRef.tb__DOT__rst = 0U;
    vlSelfRef.tb__DOT__i = 0U;
    while (VL_GTS_III(32, 0x000000c8U, vlSelfRef.tb__DOT__i)) {
        Vtb___024root____VbeforeTrig_hb97cc144__0(vlSelf, 
                                                  "@(negedge tb.clk_a)");
        co_await vlSelfRef.__Vnontrivs.__VtrigSched_hb97cc144__0.trigger(0U, 
                                                                         nullptr, 
                                                                         "@(negedge tb.clk_a)", 
                                                                         "limits.sv", 
                                                                         45);
        vlSelfRef.__VtraceActivity[3U] = 1U;
        vlSelfRef.tb__DOT__we = 1U;
        vlSelfRef.tb__DOT__waddr = (0x000003ffU & VL_MULS_III(32, (::IData)(5U), vlSelfRef.tb__DOT__i));
        vlSelfRef.tb__DOT__din = (0x000000ffU & VL_RANDOM_I());
        vlSelfRef.tb__DOT__i = ((::IData)(1U) + vlSelfRef.tb__DOT__i);
    }
    Vtb___024root____VbeforeTrig_hb97cc144__0(vlSelf, 
                                              "@(negedge tb.clk_a)");
    co_await vlSelfRef.__Vnontrivs.__VtrigSched_hb97cc144__0.trigger(0U, 
                                                                     nullptr, 
                                                                     "@(negedge tb.clk_a)", 
                                                                     "limits.sv", 
                                                                     47);
    vlSelfRef.__VtraceActivity[3U] = 1U;
    vlSelfRef.tb__DOT__we = 0U;
    vlSelfRef.tb__DOT__i = 0U;
    while (VL_GTS_III(32, 0x000000c8U, vlSelfRef.tb__DOT__i)) {
        Vtb___024root____VbeforeTrig_hda818345__0(vlSelf, 
                                                  "@(negedge tb.clk_b)");
        co_await vlSelfRef.__Vnontrivs.__VtrigSched_hda818345__0.trigger(0U, 
                                                                         nullptr, 
                                                                         "@(negedge tb.clk_b)", 
                                                                         "limits.sv", 
                                                                         49);
        vlSelfRef.__VtraceActivity[3U] = 1U;
        vlSelfRef.tb__DOT__raddr = (0x000003ffU & VL_MULS_III(32, (::IData)(5U), vlSelfRef.tb__DOT__i));
        vlSelfRef.tb__DOT__en = (2U != VL_MODDIVS_III(32, vlSelfRef.tb__DOT__i, (::IData)(3U)));
        vlSelfRef.tb__DOT__i = ((::IData)(1U) + vlSelfRef.tb__DOT__i);
    }
    tb__DOT__unnamedblk1_2__DOT____Vrepeat1 = 5U;
    while (VL_LTS_III(32, 0U, tb__DOT__unnamedblk1_2__DOT____Vrepeat1)) {
        Vtb___024root____VbeforeTrig_hda82787c__0(vlSelf, 
                                                  "@(posedge tb.clk_b)");
        co_await vlSelfRef.__Vnontrivs.__VtrigSched_hda82787c__0.trigger(0U, 
                                                                         nullptr, 
                                                                         "@(posedge tb.clk_b)", 
                                                                         "limits.sv", 
                                                                         51);
        vlSelfRef.__VtraceActivity[3U] = 1U;
        tb__DOT__unnamedblk1_2__DOT____Vrepeat1 = (tb__DOT__unnamedblk1_2__DOT____Vrepeat1 
                                                   - (::IData)(1U));
    }
    VL_FINISH_MT("limits.sv", 51, "");
    vlSelfRef.__VtraceActivity[3U] = 1U;
    co_return;
}

VlCoroutine Vtb___024root___eval_initial__TOP__Vtiming__1(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_initial__TOP__Vtiming__1\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    while (VL_LIKELY(!vlSymsp->_vm_contextp__->gotFinish())) {
        co_await vlSelfRef.__Vnontrivs.__VdlySched.delay(4ULL, 
                                                         nullptr, 
                                                         "limits.sv", 
                                                         38);
        vlSelfRef.tb__DOT__clk_b = (1U & (~ (::IData)(vlSelfRef.tb__DOT__clk_b)));
    }
    co_return;
}

VlCoroutine Vtb___024root___eval_initial__TOP__Vtiming__2(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_initial__TOP__Vtiming__2\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    while (VL_LIKELY(!vlSymsp->_vm_contextp__->gotFinish())) {
        co_await vlSelfRef.__Vnontrivs.__VdlySched.delay(3ULL, 
                                                         nullptr, 
                                                         "limits.sv", 
                                                         37);
        vlSelfRef.tb__DOT__clk_a = (1U & (~ (::IData)(vlSelfRef.tb__DOT__clk_a)));
    }
    co_return;
}

bool Vtb___024root___trigger_anySet__ico(const ::VlUnpacked<::QData/*63:0*/, 1> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___trigger_anySet__ico\n"); );
    // Locals
    ::IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        if (in[n]) {
            return (1U);
        }
        n = ((::IData)(1U) + n);
    } while ((1U > n));
    return (0U);
}

bool Vtb___024root___trigger_anySet__act(const ::VlUnpacked<::QData/*63:0*/, 1> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___trigger_anySet__act\n"); );
    // Locals
    ::IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        if (in[n]) {
            return (1U);
        }
        n = ((::IData)(1U) + n);
    } while ((1U > n));
    return (0U);
}

void Vtb___024root___timing_ready(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___timing_ready\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((((1ULL & vlSelfRef.__VactTriggered[0U])) != 0ULL)) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hb97cbead__0.ready(
                                                              "@(posedge tb.clk_a)");
    }
    if ((((8ULL & vlSelfRef.__VactTriggered[0U])) != 0ULL)) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hb97cc144__0.ready(
                                                              "@(negedge tb.clk_a)");
    }
    if ((((0x0000000000000010ULL & vlSelfRef.__VactTriggered[0U])) != 0ULL)) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hda818345__0.ready(
                                                              "@(negedge tb.clk_b)");
    }
    if ((((2ULL & vlSelfRef.__VactTriggered[0U])) != 0ULL)) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hda82787c__0.ready(
                                                              "@(posedge tb.clk_b)");
    }
}

void Vtb___024root___timing_resume(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___timing_resume\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__Vnontrivs.__VtrigSched_hb97cbead__0.moveToResumeQueue(
                                                                      "@(posedge tb.clk_a)");
    vlSelfRef.__Vnontrivs.__VtrigSched_hb97cc144__0.moveToResumeQueue(
                                                                      "@(negedge tb.clk_a)");
    vlSelfRef.__Vnontrivs.__VtrigSched_hda818345__0.moveToResumeQueue(
                                                                      "@(negedge tb.clk_b)");
    vlSelfRef.__Vnontrivs.__VtrigSched_hda82787c__0.moveToResumeQueue(
                                                                      "@(posedge tb.clk_b)");
    vlSelfRef.__Vnontrivs.__VtrigSched_hb97cbead__0.resume(
                                                           "@(posedge tb.clk_a)");
    vlSelfRef.__Vnontrivs.__VtrigSched_hb97cc144__0.resume(
                                                           "@(negedge tb.clk_a)");
    vlSelfRef.__Vnontrivs.__VtrigSched_hda818345__0.resume(
                                                           "@(negedge tb.clk_b)");
    vlSelfRef.__Vnontrivs.__VtrigSched_hda82787c__0.resume(
                                                           "@(posedge tb.clk_b)");
    if ((((0x0000000000000020ULL & vlSelfRef.__VactTriggered[0U])) != 0ULL)) {
        vlSelfRef.__Vnontrivs.__VdlySched.resume();
    }
}

void Vtb___024root___trigger_orInto__act_vec_vec(::VlUnpacked<::QData/*63:0*/, 1> &out, const ::VlUnpacked<::QData/*63:0*/, 1> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___trigger_orInto__act_vec_vec\n"); );
    // Locals
    ::IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        out[n] = (out[n] | in[n]);
        n = ((::IData)(1U) + n);
    } while ((0U >= n));
}

void Vtb___024root___trigger_clear__act(::VlUnpacked<::QData/*63:0*/, 1> &out) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___trigger_clear__act\n"); );
    // Locals
    ::IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        out[n] = 0ULL;
        n = ((::IData)(1U) + n);
    } while ((1U > n));
}

void Vtb___024root____VbeforeTrig_hb97cbead__0(Vtb___024root* vlSelf, const char* __VeventDescription) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root____VbeforeTrig_hb97cbead__0\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::VlUnpacked<::QData/*63:0*/, 1> __VTmp;
    // Body
    __VTmp[0U] = (::QData)((::IData)(((((~ (::IData)(vlSelfRef.tb__DOT__clk_a)) 
                                        & (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_a__0)) 
                                       << 3U) | ((::IData)(vlSelfRef.tb__DOT__clk_a) 
                                                 & (~ (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_a__0))))));
    vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_a__0 
        = vlSelfRef.tb__DOT__clk_a;
    if ((1ULL & __VTmp[0U])) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hb97cbead__0.ready(__VeventDescription);
    }
    if ((8ULL & __VTmp[0U])) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hb97cc144__0.ready(__VeventDescription);
    }
    vlSelfRef.__VactTriggeredAcc[0U] = (vlSelfRef.__VactTriggeredAcc[0U] 
                                        | __VTmp[0U]);
}

void Vtb___024root____VbeforeTrig_hb97cc144__0(Vtb___024root* vlSelf, const char* __VeventDescription) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root____VbeforeTrig_hb97cc144__0\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::VlUnpacked<::QData/*63:0*/, 1> __VTmp;
    // Body
    __VTmp[0U] = (::QData)((::IData)(((((~ (::IData)(vlSelfRef.tb__DOT__clk_a)) 
                                        & (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_a__0)) 
                                       << 3U) | ((::IData)(vlSelfRef.tb__DOT__clk_a) 
                                                 & (~ (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_a__0))))));
    vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_a__0 
        = vlSelfRef.tb__DOT__clk_a;
    if ((1ULL & __VTmp[0U])) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hb97cbead__0.ready(__VeventDescription);
    }
    if ((8ULL & __VTmp[0U])) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hb97cc144__0.ready(__VeventDescription);
    }
    vlSelfRef.__VactTriggeredAcc[0U] = (vlSelfRef.__VactTriggeredAcc[0U] 
                                        | __VTmp[0U]);
}

void Vtb___024root____VbeforeTrig_hda818345__0(Vtb___024root* vlSelf, const char* __VeventDescription) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root____VbeforeTrig_hda818345__0\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::VlUnpacked<::QData/*63:0*/, 1> __VTmp;
    // Body
    __VTmp[0U] = (::QData)((::IData)(((((~ (::IData)(vlSelfRef.tb__DOT__clk_b)) 
                                        & (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_b__0)) 
                                       << 4U) | (((::IData)(vlSelfRef.tb__DOT__clk_b) 
                                                  & (~ (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_b__0))) 
                                                 << 1U))));
    vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_b__0 
        = vlSelfRef.tb__DOT__clk_b;
    if ((2ULL & __VTmp[0U])) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hda82787c__0.ready(__VeventDescription);
    }
    if ((0x0000000000000010ULL & __VTmp[0U])) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hda818345__0.ready(__VeventDescription);
    }
    vlSelfRef.__VactTriggeredAcc[0U] = (vlSelfRef.__VactTriggeredAcc[0U] 
                                        | __VTmp[0U]);
}

void Vtb___024root____VbeforeTrig_hda82787c__0(Vtb___024root* vlSelf, const char* __VeventDescription) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root____VbeforeTrig_hda82787c__0\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::VlUnpacked<::QData/*63:0*/, 1> __VTmp;
    // Body
    __VTmp[0U] = (::QData)((::IData)(((((~ (::IData)(vlSelfRef.tb__DOT__clk_b)) 
                                        & (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_b__0)) 
                                       << 4U) | (((::IData)(vlSelfRef.tb__DOT__clk_b) 
                                                  & (~ (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_b__0))) 
                                                 << 1U))));
    vlSelfRef.__Vtrigprevexpr___TOP__tb__DOT__clk_b__0 
        = vlSelfRef.tb__DOT__clk_b;
    if ((2ULL & __VTmp[0U])) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hda82787c__0.ready(__VeventDescription);
    }
    if ((0x0000000000000010ULL & __VTmp[0U])) {
        vlSelfRef.__Vnontrivs.__VtrigSched_hda818345__0.ready(__VeventDescription);
    }
    vlSelfRef.__VactTriggeredAcc[0U] = (vlSelfRef.__VactTriggeredAcc[0U] 
                                        | __VTmp[0U]);
}

#ifdef VL_DEBUG
void Vtb___024root___eval_debug_assertions(Vtb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root___eval_debug_assertions\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}
#endif  // VL_DEBUG
