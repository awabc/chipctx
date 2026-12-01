// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Tracing implementation internals

#include "verilated_vcd_c.h"
#include "Vtb__Syms.h"


void Vtb___024root__trace_chg_0_sub_0(Vtb___024root* vlSelf, VerilatedVcd::Buffer* bufp);

void Vtb___024root__trace_chg_0(void* voidSelf, VerilatedVcd::Buffer* bufp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root__trace_chg_0\n"); );
    // Body
    Vtb___024root* const __restrict vlSelf VL_ATTR_UNUSED = static_cast<Vtb___024root*>(voidSelf);
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    if (VL_UNLIKELY(!vlSymsp->__Vm_activity)) return;
    Vtb___024root__trace_chg_0_sub_0((&vlSymsp->vlInst.TOP), bufp);
}

void Vtb___024root__trace_chg_0_sub_0(Vtb___024root* vlSelf, VerilatedVcd::Buffer* bufp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root__trace_chg_0_sub_0\n"); );
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    uint32_t* const oldp VL_ATTR_UNUSED = bufp->oldp(vlSymsp->__Vm_baseCode + 0);
    if (VL_UNLIKELY((((vlSelfRef.__VtraceActivity[1U] 
                       | vlSelfRef.__VtraceActivity[2U]) 
                      | vlSelfRef.__VtraceActivity[3U])))) {
        bufp->chgBit(oldp+0,(vlSelfRef.tb__DOT__rst));
        bufp->chgBit(oldp+1,(vlSelfRef.tb__DOT__we));
        bufp->chgBit(oldp+2,(vlSelfRef.tb__DOT__en));
        bufp->chgSData(oldp+3,(vlSelfRef.tb__DOT__waddr),10);
        bufp->chgSData(oldp+4,(vlSelfRef.tb__DOT__raddr),10);
        bufp->chgCData(oldp+5,(vlSelfRef.tb__DOT__din),8);
        bufp->chgCData(oldp+6,((0x000000ffU & ((0x00000080U 
                                                & (::IData)(vlSelfRef.tb__DOT__din))
                                                ? (4U 
                                                   ^ 
                                                   ((::IData)(0x11U) 
                                                    + (::IData)(vlSelfRef.tb__DOT__din)))
                                                : ((::IData)(0x11U) 
                                                   + (::IData)(vlSelfRef.tb__DOT__din))))),8);
        bufp->chgCData(oldp+7,((0x000000ffU & ((::IData)(0x11U) 
                                               + (::IData)(vlSelfRef.tb__DOT__din)))),8);
    }
    bufp->chgBit(oldp+8,(vlSelfRef.tb__DOT__clk_a));
    bufp->chgBit(oldp+9,(vlSelfRef.tb__DOT__clk_b));
    bufp->chgCData(oldp+10,(vlSelfRef.tb__DOT__d__DOT__out_q),8);
    bufp->chgIData(oldp+11,(vlSelfRef.tb__DOT__i),32);
    bufp->chgCData(oldp+12,(vlSelfRef.tb__DOT__d__DOT__rd_q),8);
    bufp->chgCData(oldp+13,(vlSelfRef.tb__DOT__d__DOT__lat),8);
}

void Vtb___024root__trace_cleanup(void* voidSelf, VerilatedVcd* /*unused*/) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vtb___024root__trace_cleanup\n"); );
    // Body
    Vtb___024root* const __restrict vlSelf VL_ATTR_UNUSED = static_cast<Vtb___024root*>(voidSelf);
    Vtb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    vlSymsp->__Vm_activity = false;
    vlSymsp->vlInst.TOP.__VtraceActivity[0U] = 0U;
    vlSymsp->vlInst.TOP.__VtraceActivity[1U] = 0U;
    vlSymsp->vlInst.TOP.__VtraceActivity[2U] = 0U;
    vlSymsp->vlInst.TOP.__VtraceActivity[3U] = 0U;
}
