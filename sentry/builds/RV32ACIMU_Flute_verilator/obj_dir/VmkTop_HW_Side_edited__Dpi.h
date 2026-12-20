// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Prototypes for DPI import and export functions.
//
// Verilator includes this file in all generated .cpp files that use DPI functions.
// Manually include this file where DPI .c import functions are declared to ensure
// the C functions match the expectations of the DPI imports.

#include "svdpi.h"

#ifdef __cplusplus
extern "C" {
#endif
    
    
    // DPI IMPORTS
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:91
    extern unsigned char c_debug_client_connect(short int tcp_port);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:94
    extern unsigned char c_debug_client_disconnect(unsigned char dummy);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:97
    extern unsigned long long c_debug_client_request_recv(unsigned char dummy);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:100
    extern unsigned char c_debug_client_response_send(unsigned int data);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:37
    extern void c_end_timing(unsigned long long cycle_num);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:59
    extern unsigned long long c_get_symbol_val(const char* symbol);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:51
    extern unsigned int c_putchar(unsigned char ch);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:29
    extern void c_start_timing(unsigned long long cycle_num);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:82
    extern unsigned int c_trace_file_close(unsigned char dummy);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:73
    extern unsigned int c_trace_file_load_byte_in_buffer(unsigned int j, unsigned char data);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:76
    extern unsigned int c_trace_file_load_word64_in_buffer(unsigned int byte_offset, unsigned long long data);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:70
    extern unsigned int c_trace_file_open(unsigned char dummy);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:79
    extern unsigned int c_trace_file_write_buffer(unsigned int n);
    // DPI import at Verilog_RTL/mkTop_HW_Side_edited.v:48
    extern unsigned char c_trygetchar(unsigned char dummy);
    
#ifdef __cplusplus
}
#endif
