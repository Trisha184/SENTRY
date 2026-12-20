// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See VmkTop_HW_Side_edited.h for the primary calling header

#include "VmkTop_HW_Side_edited___024unit.h"
#include "VmkTop_HW_Side_edited__Syms.h"

#include "verilated_dpi.h"

//==========

VL_CTOR_IMP(VmkTop_HW_Side_edited___024unit) {
    // Reset internal values
    // Reset structure values
    _ctor_var_reset();
}

void VmkTop_HW_Side_edited___024unit::__Vconfigure(VmkTop_HW_Side_edited__Syms* vlSymsp, bool first) {
    if (0 && first) {}  // Prevent unused
    this->__VlSymsp = vlSymsp;
}

VmkTop_HW_Side_edited___024unit::~VmkTop_HW_Side_edited___024unit() {
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_start_timing_TOP____024unit(const QData/*63:0*/ cycle_num) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_start_timing_TOP____024unit\n"); );
    // Body
    unsigned long long cycle_num__Vcvt;
    cycle_num__Vcvt = cycle_num;
    c_start_timing(cycle_num__Vcvt);
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_end_timing_TOP____024unit(const QData/*63:0*/ cycle_num) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_end_timing_TOP____024unit\n"); );
    // Body
    unsigned long long cycle_num__Vcvt;
    cycle_num__Vcvt = cycle_num;
    c_end_timing(cycle_num__Vcvt);
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trygetchar_TOP____024unit(const CData/*7:0*/ dummy, CData/*7:0*/(&  c_trygetchar__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trygetchar_TOP____024unit\n"); );
    // Body
    unsigned char dummy__Vcvt;
    dummy__Vcvt = dummy;
    unsigned char c_trygetchar__Vfuncrtn__Vcvt = c_trygetchar(dummy__Vcvt);
    c_trygetchar__Vfuncrtn = (0xffU & c_trygetchar__Vfuncrtn__Vcvt);
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_putchar_TOP____024unit(const CData/*7:0*/ ch, IData/*31:0*/(&  c_putchar__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_putchar_TOP____024unit\n"); );
    // Body
    unsigned char ch__Vcvt;
    ch__Vcvt = ch;
    unsigned int c_putchar__Vfuncrtn__Vcvt = c_putchar(ch__Vcvt);
    c_putchar__Vfuncrtn = c_putchar__Vfuncrtn__Vcvt;
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_get_symbol_val_TOP____024unit(const std::string(&  symbol), QData/*63:0*/(&  c_get_symbol_val__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_get_symbol_val_TOP____024unit\n"); );
    // Body
    const char* symbol__Vcvt;
    symbol__Vcvt = symbol.c_str();
    unsigned long long c_get_symbol_val__Vfuncrtn__Vcvt = c_get_symbol_val(symbol__Vcvt);
    c_get_symbol_val__Vfuncrtn = c_get_symbol_val__Vfuncrtn__Vcvt;
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trace_file_open_TOP____024unit(const CData/*7:0*/ dummy, IData/*31:0*/(&  c_trace_file_open__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trace_file_open_TOP____024unit\n"); );
    // Body
    unsigned char dummy__Vcvt;
    dummy__Vcvt = dummy;
    unsigned int c_trace_file_open__Vfuncrtn__Vcvt = c_trace_file_open(dummy__Vcvt);
    c_trace_file_open__Vfuncrtn = c_trace_file_open__Vfuncrtn__Vcvt;
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trace_file_load_byte_in_buffer_TOP____024unit(const IData/*31:0*/ j, const CData/*7:0*/ data, IData/*31:0*/(&  c_trace_file_load_byte_in_buffer__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trace_file_load_byte_in_buffer_TOP____024unit\n"); );
    // Body
    unsigned int j__Vcvt;
    j__Vcvt = j;
    unsigned char data__Vcvt;
    data__Vcvt = data;
    unsigned int c_trace_file_load_byte_in_buffer__Vfuncrtn__Vcvt = c_trace_file_load_byte_in_buffer(j__Vcvt, data__Vcvt);
    c_trace_file_load_byte_in_buffer__Vfuncrtn = c_trace_file_load_byte_in_buffer__Vfuncrtn__Vcvt;
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trace_file_load_word64_in_buffer_TOP____024unit(const IData/*31:0*/ byte_offset, const QData/*63:0*/ data, IData/*31:0*/(&  c_trace_file_load_word64_in_buffer__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trace_file_load_word64_in_buffer_TOP____024unit\n"); );
    // Body
    unsigned int byte_offset__Vcvt;
    byte_offset__Vcvt = byte_offset;
    unsigned long long data__Vcvt;
    data__Vcvt = data;
    unsigned int c_trace_file_load_word64_in_buffer__Vfuncrtn__Vcvt = c_trace_file_load_word64_in_buffer(byte_offset__Vcvt, data__Vcvt);
    c_trace_file_load_word64_in_buffer__Vfuncrtn = 
        c_trace_file_load_word64_in_buffer__Vfuncrtn__Vcvt;
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trace_file_write_buffer_TOP____024unit(const IData/*31:0*/ n, IData/*31:0*/(&  c_trace_file_write_buffer__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trace_file_write_buffer_TOP____024unit\n"); );
    // Body
    unsigned int n__Vcvt;
    n__Vcvt = n;
    unsigned int c_trace_file_write_buffer__Vfuncrtn__Vcvt = c_trace_file_write_buffer(n__Vcvt);
    c_trace_file_write_buffer__Vfuncrtn = c_trace_file_write_buffer__Vfuncrtn__Vcvt;
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trace_file_close_TOP____024unit(const CData/*7:0*/ dummy, IData/*31:0*/(&  c_trace_file_close__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_trace_file_close_TOP____024unit\n"); );
    // Body
    unsigned char dummy__Vcvt;
    dummy__Vcvt = dummy;
    unsigned int c_trace_file_close__Vfuncrtn__Vcvt = c_trace_file_close(dummy__Vcvt);
    c_trace_file_close__Vfuncrtn = c_trace_file_close__Vfuncrtn__Vcvt;
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_debug_client_connect_TOP____024unit(const SData/*15:0*/ tcp_port, CData/*7:0*/(&  c_debug_client_connect__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_debug_client_connect_TOP____024unit\n"); );
    // Body
    short int tcp_port__Vcvt;
    tcp_port__Vcvt = tcp_port;
    unsigned char c_debug_client_connect__Vfuncrtn__Vcvt = c_debug_client_connect(tcp_port__Vcvt);
    c_debug_client_connect__Vfuncrtn = (0xffU & c_debug_client_connect__Vfuncrtn__Vcvt);
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_debug_client_disconnect_TOP____024unit(const CData/*7:0*/ dummy, CData/*7:0*/(&  c_debug_client_disconnect__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_debug_client_disconnect_TOP____024unit\n"); );
    // Body
    unsigned char dummy__Vcvt;
    dummy__Vcvt = dummy;
    unsigned char c_debug_client_disconnect__Vfuncrtn__Vcvt = c_debug_client_disconnect(dummy__Vcvt);
    c_debug_client_disconnect__Vfuncrtn = (0xffU & 
                                           c_debug_client_disconnect__Vfuncrtn__Vcvt);
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_debug_client_request_recv_TOP____024unit(const CData/*7:0*/ dummy, QData/*63:0*/(&  c_debug_client_request_recv__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_debug_client_request_recv_TOP____024unit\n"); );
    // Body
    unsigned char dummy__Vcvt;
    dummy__Vcvt = dummy;
    unsigned long long c_debug_client_request_recv__Vfuncrtn__Vcvt = c_debug_client_request_recv(dummy__Vcvt);
    c_debug_client_request_recv__Vfuncrtn = c_debug_client_request_recv__Vfuncrtn__Vcvt;
}

VL_INLINE_OPT void VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_debug_client_response_send_TOP____024unit(const IData/*31:0*/ data, CData/*7:0*/(&  c_debug_client_response_send__Vfuncrtn)) {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::__Vdpiimwrap_c_debug_client_response_send_TOP____024unit\n"); );
    // Body
    unsigned int data__Vcvt;
    data__Vcvt = data;
    unsigned char c_debug_client_response_send__Vfuncrtn__Vcvt = c_debug_client_response_send(data__Vcvt);
    c_debug_client_response_send__Vfuncrtn = (0xffU 
                                              & c_debug_client_response_send__Vfuncrtn__Vcvt);
}

void VmkTop_HW_Side_edited___024unit::_ctor_var_reset() {
    VL_DEBUG_IF(VL_DBG_MSGF("+        VmkTop_HW_Side_edited___024unit::_ctor_var_reset\n"); );
}
