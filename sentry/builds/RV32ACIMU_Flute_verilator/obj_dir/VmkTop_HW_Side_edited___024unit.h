// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See VmkTop_HW_Side_edited.h for the primary calling header

#ifndef _VMKTOP_HW_SIDE_EDITED___024UNIT_H_
#define _VMKTOP_HW_SIDE_EDITED___024UNIT_H_  // guard

#include "verilated_heavy.h"
#include "VmkTop_HW_Side_edited__Dpi.h"

//==========

class VmkTop_HW_Side_edited__Syms;
class VmkTop_HW_Side_edited_VerilatedVcd;


//----------

VL_MODULE(VmkTop_HW_Side_edited___024unit) {
  public:
    
    // INTERNAL VARIABLES
  private:
    VmkTop_HW_Side_edited__Syms* __VlSymsp;  // Symbol table
  public:
    
    // CONSTRUCTORS
  private:
    VL_UNCOPYABLE(VmkTop_HW_Side_edited___024unit);  ///< Copying not allowed
  public:
    VmkTop_HW_Side_edited___024unit(const char* name = "TOP");
    ~VmkTop_HW_Side_edited___024unit();
    
    // INTERNAL METHODS
    void __Vconfigure(VmkTop_HW_Side_edited__Syms* symsp, bool first);
    void __Vdpiimwrap_c_debug_client_connect_TOP____024unit(const SData/*15:0*/ tcp_port, CData/*7:0*/(&  c_debug_client_connect__Vfuncrtn));
    void __Vdpiimwrap_c_debug_client_disconnect_TOP____024unit(const CData/*7:0*/ dummy, CData/*7:0*/(&  c_debug_client_disconnect__Vfuncrtn));
    void __Vdpiimwrap_c_debug_client_request_recv_TOP____024unit(const CData/*7:0*/ dummy, QData/*63:0*/(&  c_debug_client_request_recv__Vfuncrtn));
    void __Vdpiimwrap_c_debug_client_response_send_TOP____024unit(const IData/*31:0*/ data, CData/*7:0*/(&  c_debug_client_response_send__Vfuncrtn));
    void __Vdpiimwrap_c_end_timing_TOP____024unit(const QData/*63:0*/ cycle_num);
    void __Vdpiimwrap_c_get_symbol_val_TOP____024unit(const std::string(&  symbol), QData/*63:0*/(&  c_get_symbol_val__Vfuncrtn));
    void __Vdpiimwrap_c_putchar_TOP____024unit(const CData/*7:0*/ ch, IData/*31:0*/(&  c_putchar__Vfuncrtn));
    void __Vdpiimwrap_c_start_timing_TOP____024unit(const QData/*63:0*/ cycle_num);
    void __Vdpiimwrap_c_trace_file_close_TOP____024unit(const CData/*7:0*/ dummy, IData/*31:0*/(&  c_trace_file_close__Vfuncrtn));
    void __Vdpiimwrap_c_trace_file_load_byte_in_buffer_TOP____024unit(const IData/*31:0*/ j, const CData/*7:0*/ data, IData/*31:0*/(&  c_trace_file_load_byte_in_buffer__Vfuncrtn));
    void __Vdpiimwrap_c_trace_file_load_word64_in_buffer_TOP____024unit(const IData/*31:0*/ byte_offset, const QData/*63:0*/ data, IData/*31:0*/(&  c_trace_file_load_word64_in_buffer__Vfuncrtn));
    void __Vdpiimwrap_c_trace_file_open_TOP____024unit(const CData/*7:0*/ dummy, IData/*31:0*/(&  c_trace_file_open__Vfuncrtn));
    void __Vdpiimwrap_c_trace_file_write_buffer_TOP____024unit(const IData/*31:0*/ n, IData/*31:0*/(&  c_trace_file_write_buffer__Vfuncrtn));
    void __Vdpiimwrap_c_trygetchar_TOP____024unit(const CData/*7:0*/ dummy, CData/*7:0*/(&  c_trygetchar__Vfuncrtn));
  private:
    void _ctor_var_reset() VL_ATTR_COLD;
  public:
    static void traceInit(VerilatedVcd* vcdp, void* userthis, uint32_t code);
    static void traceFull(VerilatedVcd* vcdp, void* userthis, uint32_t code);
    static void traceChg(VerilatedVcd* vcdp, void* userthis, uint32_t code);
} VL_ATTR_ALIGNED(VL_CACHE_LINE_BYTES);

//----------


#endif  // guard
