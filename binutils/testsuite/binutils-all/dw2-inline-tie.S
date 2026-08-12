/* Copyright (C) 2026 Free Software Foundation, Inc.

   This program is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */

/* A function whose whole body came from one inlined call, so the
   DW_TAG_inlined_subroutine covers exactly the same range as the
   DW_TAG_subprogram containing it.  Two entries in the function table then
   have the same address range, and lookup_address_in_function_table has to
   break the tie.  It must pick the inlined routine -- the innermost one, and
   the one later in the DIE stream -- and it must pick it every time.

   Historically the tie was broken by comparing the two funcinfo pointers,
   which made the answer depend on the addresses bfd_zalloc happened to
   return.  */

	.text
	.globl outer_fn
	.type outer_fn, %function
outer_fn:
.Lfunc_begin:
	.4byte	0
	.4byte	0
.Lfunc_end:
	.size	outer_fn, .-outer_fn

/* A pointer, purely so that the CU header's address_size below and the
   DW_FORM_addr attributes agree with the target without the test having to
   know how wide a pointer is.  */

	.section .debug_ptrsize
.Lptr_begin:
	.dc.a	0
.Lptr_end:

	.section .debug_info
.Lcu_begin:
	.4byte	.Lcu_end - .Lcu_start		/* Length of Compilation Unit */
.Lcu_start:
	.2byte	4				/* DWARF Version */
	.4byte	.Labbrev_begin			/* Offset into abbrev section */
	.byte	.Lptr_end - .Lptr_begin		/* Pointer size */

	/* CU die */
	.uleb128	1			/* Abbrev: DW_TAG_compile_unit */
	.ascii		"dw2-inline-tie.c\0"	/* DW_AT_name */
	.byte		1			/* DW_AT_language (C) */
	.4byte		.Lline_begin		/* DW_AT_stmt_list */
	.dc.a		.Lfunc_begin		/* DW_AT_low_pc */
	.dc.a		.Lfunc_end		/* DW_AT_high_pc */

	/* The containing function.  */
	.uleb128	2			/* Abbrev: DW_TAG_subprogram */
	.ascii		"outer_fn\0"		/* DW_AT_name */
	.dc.a		.Lfunc_begin		/* DW_AT_low_pc */
	.dc.a		.Lfunc_end		/* DW_AT_high_pc */

	/* Inlined into it, over exactly the same range.  */
	.uleb128	3			/* Abbrev: DW_TAG_inlined_subroutine */
	.ascii		"inlined_fn\0"		/* DW_AT_name */
	.dc.a		.Lfunc_begin		/* DW_AT_low_pc */
	.dc.a		.Lfunc_end		/* DW_AT_high_pc */

	.byte		0			/* End of children of outer_fn */
	.byte		0			/* End of children of CU */
.Lcu_end:

	.section .debug_abbrev
.Labbrev_begin:
	.uleb128	1			/* Abbrev code */
	.uleb128	0x11			/* DW_TAG_compile_unit */
	.byte		1			/* has_children */
	.uleb128	0x3			/* DW_AT_name */
	.uleb128	0x8			/* DW_FORM_string */
	.uleb128	0x13			/* DW_AT_language */
	.uleb128	0xb			/* DW_FORM_data1 */
	.uleb128	0x10			/* DW_AT_stmt_list */
	.uleb128	0x17			/* DW_FORM_sec_offset */
	.uleb128	0x11			/* DW_AT_low_pc */
	.uleb128	0x1			/* DW_FORM_addr */
	.uleb128	0x12			/* DW_AT_high_pc */
	.uleb128	0x1			/* DW_FORM_addr */
	.byte		0x0			/* Terminator */
	.byte		0x0			/* Terminator */

	.uleb128	2			/* Abbrev code */
	.uleb128	0x2e			/* DW_TAG_subprogram */
	.byte		1			/* has_children */
	.uleb128	0x3			/* DW_AT_name */
	.uleb128	0x8			/* DW_FORM_string */
	.uleb128	0x11			/* DW_AT_low_pc */
	.uleb128	0x1			/* DW_FORM_addr */
	.uleb128	0x12			/* DW_AT_high_pc */
	.uleb128	0x1			/* DW_FORM_addr */
	.byte		0x0			/* Terminator */
	.byte		0x0			/* Terminator */

	.uleb128	3			/* Abbrev code */
	.uleb128	0x1d			/* DW_TAG_inlined_subroutine */
	.byte		0			/* has_children */
	.uleb128	0x3			/* DW_AT_name */
	.uleb128	0x8			/* DW_FORM_string */
	.uleb128	0x11			/* DW_AT_low_pc */
	.uleb128	0x1			/* DW_FORM_addr */
	.uleb128	0x12			/* DW_AT_high_pc */
	.uleb128	0x1			/* DW_FORM_addr */
	.byte		0x0			/* Terminator */
	.byte		0x0			/* Terminator */

	.byte		0x0			/* Terminator */
	.byte		0x0			/* Terminator */

/* A line program is required: the function lookup is only reached once the
   line table for the unit has decoded.  */

	.section .debug_line
.Lline_begin:
	.4byte		.Lline_end - .Lline_start	/* Initial length */
.Lline_start:
	.2byte		2			/* Version */
	.4byte		.Lline_lines - .Lline_hdr	/* header_length */
.Lline_hdr:
	.byte		1			/* Minimum insn length */
	.byte		1			/* default_is_stmt */
	.byte		1			/* line_base */
	.byte		1			/* line_range */
	.byte		0x10			/* opcode_base */

	/* Standard opcode lengths */
	.byte		0
	.byte		1
	.byte		1
	.byte		1
	.byte		1
	.byte		0
	.byte		0
	.byte		0
	.byte		1
	.byte		0
	.byte		0
	.byte		1
	.byte		0
	.byte		0
	.byte		0

	/* Include directories */
	.byte		0

	/* File names */
	.ascii		"dw2-inline-tie.c\0"
	.uleb128	0
	.uleb128	0
	.uleb128	0

	.byte		0

.Lline_lines:
	.byte		0			/* DW_LNE_set_address */
	.uleb128	1 + (.Lptr_end - .Lptr_begin)
	.byte		2
	.dc.a		.Lfunc_begin

	.byte		3			/* DW_LNS_advance_line */
	.sleb128	16			/* ... to 17 */

	.byte		1			/* DW_LNS_copy */

	.byte		0			/* DW_LNE_set_address */
	.uleb128	1 + (.Lptr_end - .Lptr_begin)
	.byte		2
	.dc.a		.Lfunc_end

	.byte		0			/* DW_LNE_end_of_sequence */
	.uleb128	1
	.byte		1
.Lline_end:
