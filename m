Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603492;
	b=VT+rmZ1H6rfcNHQn2XSdzR6tfq0uCWhK3uqf73yf5OF9S8Q3ARaCwdC2lctPzHMavMFC
	 gKExUpSu6rzn1hfv4S3aKqiHX1MsMlfN6Z2vdtGIiUk2zcTMoMgZDMTUYYLnIuVAcgQYe
	 oCtXLh7UaoFQSkPtPOvv/r7/XCefoNoqw73Cabn4+ftFGaxIMy8XDK/Xif46I2Dto+X8W
	 d+xasYSSA2T9CNrE/s82ryLkLpA2tkSxsvUuV+cAAr+zKGP/sjiBJQoe6b+4h5ql1Y2je
	 v9IKQuM6jAMhf5WSP7FIU3U1EHBEqXq2R1tOmU8l+WuNRqvNk5IMcXHTndy1oVveSWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eBdlJynVBspzETFIzRPbJNjrCjj8AfMH1AbnsVbE4jI=;
	b=eyif1ZIAu7pDn98kdH2Ui5UwCiANmlA/y+K3ox83OBhuyWA5N5XQI/AnBNWWYpPCa+Af
	 q3DAij0GY0bbLR5zzjqnWEZsoy+xosw+ouF3UVeAPhLV7Y3x/1Mv0EBrUCdZzbhbKVvFW
	 C403aqiSF3SyY8oGWm454tbAE1WE1UU8jQUa6mx3x+qG0Xny+5WnDZXbEFHYN0JgZ++ki
	 6ohFXet3hYK1r8jdyjNneZvC3FJsn88Jnb28jaTukVrEX3uA2+9bE4BvF3BaVYyeUnCf+
	 e9nCrOxwJoe0cfZt/ZP77LUB0jsOjHM0dD//ACzj9H11LKDL2Cvbg542Ql11a6Q4P6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ktRVaQ97;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20474606A32D;
	Fri, 18 Dec 2026 14:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20474606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ktRVaQ97
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIC0HL21290349;
	Fri, 18 Dec 2026 14:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:message-id:mime-version:subject:to; s=
	pp1; bh=eBdlJynVBspzETFIzRPbJNjrCjj8AfMH1AbnsVbE4jI=; b=ktRVaQ97
	S6nAHLOx292mOgVG/2K6XxQaRlO6CZKNMsz87XmKwACK4306HfYdMvDQlxkvj+If
	1AxOSOzMU6fU1yyHmNhlmxJWplSy5eqPHW3RGXf4awlzXwGmpUDKBR4S2Vp4HMei
	eu78U1uqZnFYa9VzqlHitzvlOn/p7pu0LjSyLJzD+0gkQ0LJ6F6kLkGbT1jj8Pu9
	XKfHzub2hE84BzzsyRRCPxHrMD5RFJ9IhjVVPBGe7uJgzNnPsG3FECdZ7KAkb+KE
	a+c9Sq6uZvs2jjKuuYkUwF+PhLnWINIrszvTFOFmfhJr7adLTDHIoM5b9l130C/E
	NqQnb6IX8s3B9w==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygn05gk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 14:18:07 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBnFEA284241;
	Fri, 18 Dec 2026 14:18:07 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmdg65c0k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 14:18:07 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BIEI5VC27001534
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 14:18:06 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9EE5F5805A;
	Fri, 18 Dec 2026 14:18:05 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 28F4A5805D;
	Fri, 18 Dec 2026 14:18:04 +0000 (GMT)
Received: from tuxmaker (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Fri, 18 Dec 2026 14:18:03 +0000 (GMT)
Date: Fri, 18 Dec 2026 15:18:01 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>,
        Alex Williamson <alex@shazbot.org>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: s390 updates for 7.5 merge window
Message-ID: <20261218141801.3474219Ab5-agordeev@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b25409f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=iz2JytL1vHmX-yPsymwA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: 0Ip6HIp8dXIJjEJUC3W2z91EJszWe7Ne
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX7LIuRktYD0py
 ehpOtmvgMD+FT71+yv8xOCY89iLgcR42fddho+i7jYcrXBS8x+D1jczikjVndoyElRb6vXbfO6P
 oGrIKXjEInQLl9pbtb0JD774L7iqfyw=
X-Proofpoint-GUID: 0Ip6HIp8dXIJjEJUC3W2z91EJszWe7Ne
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX3CidF+kIJYOm
 /qCmSl/lRmXQ6IsvLSYkZ43ylqqqnWPAdzJT7DYhzFjTFRsOWs3gjlxdkPnbmcf1y02+yQ3tgFB
 So9AIld52G4S02jJkNcZhSfaCb2Qs1dLonvTBcZfFLKz10Sv+DCfNGM9ietPL8OSg9p5nSOAoDx
 VbcNGHTjViZjdjD+Pm3wppFHQTdjBHVYiTxsojO8yOoF+d6HjPecy4g+D5sODpOzzj9arWYKBK4
 ElGKxRNJaQ9UVEfqVBB0mw7rEbhEIvvRPVGJPVI7UnHOYLlrfHKZM2/V7JYh8zM6nBp8JYbRGZ9
 jk9J69dTHx2QQg4gYkjibcxBWlcPAMQzNE+kAVl6CvHVKSlY0jSuaJgEI6/PS595R3zAWnmXlQq
 yyMIbkrXRiSQZ4C8XCHjsdrJR68JrdeKqSGBdnObVhSLdOrpiZDoleKxyoH+cSLSkudlaSULTOI
 /d1N9Noy3pbr6NSeH6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180055

Hi Linus,

please pull s390 updates for 7.5 merge window.

There are changes to VFIO code, acked by Alex Williamson.

Also, due to a merge I updated the originally-generated git request-pull
diffstat according to Documentation/maintainer/messy-diffstat.rst.

Thanks,
Alexander Gordeev

The following changes since commit 10d9c52ff957fbafe57b7991d6b20b83b3fe68ae:

  s390/kprobes: Ignore exceptions from user space (2026-12-11 10:16:40 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.5-1

for you to fetch changes up to aee620dc02f186333d9bf7b7f752ed5932a05200:

  Merge branch 'static-call' into features (2026-12-15 21:55:19 +0100)

----------------------------------------------------------------
s390 updates for 7.5 merge window

- Add VFIO FMB enable and read features for zPCI passthrough devices
  to let QEMU provide accurate function measurement data to KVM guests.
  Rework the code to preserve the FMB state across device resets and
  to fence off host changes while a guest is using it

- Serialize all text patching with text_mutex, like other archs do.
  That covers jump labels, ftrace, BPF, runtime constants, modules,
  stack protector, nospec branches and alternatives

- Move s390_kernel_write() to asm/text-patching.h and replace its
  spinlock with an explicit CPU serialization. Add a lockdep assert
  to verify that text_mutex is held

- Add missing error handling for set_memory() callers in kfence,
  kprobes, kexec, module ftrace trampolines, zero pages and few
  other functions

- Add __must_check to set_memory() primitives to make sure no new
  callers which do not check the return value are added

- Implement __vdso_futex_robust_try_unlock(), the s390 version of
  the x86 implementation, required to support multi-size robust
  list pointers

- Use static call trampolines when kCFI is enabled, the s390 version
  of the arm64 implementation, to avoid kCFI false positives caused by
  __static_call_nop() and __static_call_ret0() mismatching prototypes

- Add CFI directives to call_on_stack() to allow unwinders (such as
  drgn) to unwind through stack switches and interrupt frames

- Replace page allocator calls with kmalloc() / kzalloc() in sclp,
  zcore, vmur, vmlogrdr, uvdevice and hmcdrv device drivers

- Remove gmap_asce from mm_context_t

- Remove the unused nodat parameter from ptep flush helpers

- De-duplicate machine_has_tlb_guest() checks and add common
  ptep_ipte(), pmdp_idte() and pudp_idte() helpers

- Fix a race between sclp_unregister() and event dispatching,
  which could call a callback once more after sclp_unregister()
  returned

- Validate SCCB and event headers of received sclp events to protect
  from out-of-range accesses caused by malformed hardware responses

- Always clear _SEGMENT_ENTRY_READ in pmdp_invalidate(), so that
  GUP-fast backs off from an invalidated PMD, like on other archs

- Align the decompressor command line parsing with the kernel to
  make sure both see the same parameter values

- Parse debug_pagealloc in the decompressor and map the identity
  map with 4K pages (when it is enabled), instead of splitting it
  later in the kernel

- Remove the dead arch/s390/boot/machine_kexec_reloc.c file

- Fix module loading with -ENOMEM when a module contains an empty
  __mcount_loc section

- Align pmd_pfn() and pud_pfn() with pgd_pfn(), p4d_pfn() and
  pte_pfn() to avoid corruption of non-RAM addresses (e.g. PCI MIO)

- Initialize init_mm asce_limit properly - with asce_limit being
  zero pxd_free() never freed kernel page tables, which could lead
  to memory leaks in some corner cases

- Fix direct map page counters accounting and update them only for
  addresses within the direct mapping, not for the kernel mapping

- Show the write-combining attribute in the kernel page table dump

- Serialize kernel page table changes with the init_mm mmap lock,
  instead of cpa_mutex and vmem_mutex, which could lead to an
  inconsistent mapping

- Use generic page table allocators for vmem page tables

- Implement HAVE_ARCH_HUGE_VMAP and HAVE_ARCH_HUGE_VMALLOC, which
  allows ioremap(), vmap() and vmalloc() use huge pages

- Introduce pXdp_replace_kernel() helpers and use it instead of
  pgt_set to replace live kernel page table entries

- Introduce a common pgt_apply_perm() helper across all page table
  levels to modify hardware bits directly and use it instead of
  user space helpers

- Avoid unnecessarily splits of large direct-map PMDs into 4KB PTEs
  when contiguous pages are mapped.

- Mark intentional 4KB kernel mappings with _PAGE_KERNEL_4K so they
  can be distinguished from split mappings and are not collapsed back
  into large pages

- After a successful set_memory_rox() replace page tables with 1MB
  mappings and if alignment and permissions allow

- Add PAGE_KERNEL_ROX, which allows allocation of read-only executable
  kernel mappings directly, without the need to change the permissions
  afterwards

- Add EXECMEM_KPROBES and EXECMEM_FTRACE ranges, which return read-only
  executable memory. With that remove the s390-specific alloc_insn_page()
  and the explicit set_memory_rox() calls

- Enable the execmem ROX cache. When EDAT1 is available the module text,
  kprobes and ftrace allocations are backed by 1MB read-only executable
  mappings

- Align replacement instructions to 2 bytes in all ALTERNATIVE macros
  and .altinstr_replacement section within vmlinux to 8 bytes

- Define ALT_INSTR_MAX_LEN and use it in alternative_dump() to fix
  the loop guard so that the last byte of a maximum-length alternative
  is not omitted from the output

- On machines with facility 85 patch the leading NOP of each trampoline
  at boot to a direct JG. As result, changing the target does not require
  stop_machine(), regardless of whether facility 85 is available

----------------------------------------------------------------
Alexander Egorenkov (2):
      s390/sclp: Ensure no callback gets called after sclp_unregister()
      s390/sclp: Make parsing of received event buffers more robust

Alexander Gordeev (8):
      Merge branch 'sclp-kmzalloc' into features
      Merge branch 'char-kmzalloc' into features
      Merge branch 'zpci-meas-enh' into features
      Merge branch 'dedup-machine_has_tlb_guest-usage' into features
      Merge branch 'gen-set_memory' into features
      Merge branch 'set-memory' into execmem-rox
      Merge branch 'execmem-rox' into features
      Merge branch 'static-call' into features

Heiko Carstens (48):
      s390/jump_label: Serialize text patching with text_mutex
      s390/ftrace: Serialize text patching with text_mutex
      s390/bpf: Serialize text patching with text_mutex
      s390/runtime-const: Serialize text patching with text_mutex
      s390/module: Serialize text patching with text_mutex
      s390/stackprotector: Serialize text patching with text_mutex
      s390/nospec-branch: Serialize text patching with text_mutex
      s390/alternative: Serialize text patching with text_mutex
      s390/uaccess: Move s390_kernel_write() to asm/text-patching.h
      s390/maccess: Remove spinlock from __s390_kernel_write()
      s390/kfence: Add error handling to arch_kfence_init_pool()
      s390/kprobes: Add error handling to alloc_insn_page()
      s390/kexec: Let crash_protect_pages() warn in case of an error
      s390/module: Add error handling to module_alloc_ftrace_hotpatch_trampolines()
      s390/mm: Add error handling to arch_setup_zero_pages()
      s390/mm: Add error handling to mark_rodata_ro()
      s390/mm: Add error handling to vmem_map_init()
      s390/set_memory: Add __must_check to set_memory() primitives
      Merge branch 'set-memory' into features
      s390/vdso: Implement __vdso_futex_robust_try_unlock()
      s390: Use static call trampolines when kCFI is enabled
      s390/mm: Remove gmap_asce from mm_context_t
      s390/mm: Remove unused nodat parameter from ptep flush helpers
      s390/mm: Add ptep_ipte() helper
      s390/mm: Add pmdp_idte() helper
      s390/mm: Add pudp_idte() helper
      s390/module: Skip ftrace trampolines allocation for empty section
      s390/mm: Avoid __va() and __pa() round-trip in pmd_pfn() and pud_pfn()
      s390/boot: Initialize asce_limit for init_mm properly
      s390/pageattr: Only account direct mapping in direct map page counters
      s390/mm: Show write-combining attribute in page table dump
      s390/mm: Serialize kernel page table changes with init_mm mmap lock
      s390/vmem: Use generic page table allocators for vmem page tables
      s390/mm: Implement HAVE_ARCH_HUGE_VMAP
      s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC
      s390/pageattr: Add helpers to replace kernel page table entries
      s390/pageattr: Use common helper to change kernel page table permissions
      s390/pageattr: Avoid splitting mappings if permissions do not change
      s390/pageattr: Avoid splitting direct map alias
      s390/pageattr: Mark intentional 4k kernel mappings
      s390/pageattr: Collapse kernel mappings after changing page attributes
      s390/mm: Add PAGE_KERNEL_ROX
      s390/execmem: Add EXECMEM_KPROBES range
      s390/execmem: Add EXECMEM_FTRACE range
      s390/execmem: Select ARCH_HAS_EXECMEM_ROX
      s390/alternatives: Align replacement instructions to halfwords
      s390/alternative: Define ALT_INSTR_MAX_LEN
      s390: Use static call trampolines unconditionally

Julian Braha (1):
      s390/boot: Cleanup dead machine_kexec_reloc.c

Mike Rapoport (Microsoft) (23):
      s390/sclp_vt220: Replace get_zeroed_page() with kzalloc()
      s390/sclp_config: Replace get_zeroed_page() with kzalloc()
      s390/sclp_pci: Replace get_zeroed_page() with kzalloc()
      s390/sclp_ctl: Replace get_zeroed_page() with kzalloc()
      s390/sclp_con: Replace get_zeroed_page() with kzalloc()
      s390/sclp_tty: Replace get_zeroed_page() with kzalloc()
      s390/sclp: Replace __get_free_page() with kmalloc()
      s390/sclp_sdias: Replace __get_free_page() with kmalloc()
      s390/sclp_sd: Replace __get_free_page() with kmalloc()
      s390/sclp_cmd: Replace page allocator calls with kzalloc()
      s390/sclp_cpi: Replace get_zeroed_page() with kzalloc()
      s390/sclp_ftp: Replace get_zeroed_page() with kzalloc()
      s390/sclp_mem: Replace page allocator calls with k[mz]alloc()
      s390/sclp_ap: Replace get_zeroed_page() with kzalloc()
      s390/zcore: Replace __get_free_page() with kmalloc()
      s390/vmur: Replace __get_free_page() with kmalloc()
      s390/vmlogrdr: Replace get_zeroed_page() with kzalloc()
      s390/uvdevice: Replace get_zeroed_page() with kzalloc()
      s390/hmcdrv: Replace page allocator calls with k[mz]alloc()
      s390/boot: Parse boolean parameters like the kernel
      s390/boot: Stop parsing the command line at "--"
      s390/boot: Treat dashes and underscores alike in parameter names
      s390/boot: Map the identity map with 4K pages for debug_pagealloc

Omar Elghoul (5):
      s390/pci: Hold fmb_lock when enabling or disabling PCI devices
      s390/pci: Improve function measurement state management
      s390/pci: Improve FMB memory management
      s390/pci: Fence FMB enable/disable via debugfs for passthrough devices
      vfio-pci/zdev: Add VFIO FMB device features

Stephen Brennan (1):
      s390: Add CFI directives for call_on_stack

Zi Yan (1):
      s390/mm: Always clear _SEGMENT_ENTRY_READ in pmdp_invalidate()

 .../features/vm/huge-vmap/arch-support.txt         |   2 +-
 arch/s390/Kconfig                                  |   5 +
 arch/s390/boot/alternative.c                       |  16 +-
 arch/s390/boot/boot.h                              |   1 +
 arch/s390/boot/ipl_parm.c                          |  64 +++-
 arch/s390/boot/machine_kexec_reloc.c               |   2 -
 arch/s390/boot/string.c                            |   9 +
 arch/s390/boot/vmem.c                              |   4 +-
 arch/s390/include/asm/alternative.h                |  15 +-
 arch/s390/include/asm/futex_robust.h               |  25 ++
 arch/s390/include/asm/kfence.h                     |   3 +-
 arch/s390/include/asm/mmu.h                        |   1 -
 arch/s390/include/asm/mmu_context.h                |   1 -
 arch/s390/include/asm/module.h                     |   4 +
 arch/s390/include/asm/pci.h                        |   8 +-
 arch/s390/include/asm/pgalloc.h                    |   2 +
 arch/s390/include/asm/pgtable.h                    |  82 ++++-
 arch/s390/include/asm/runtime-const.h              |   4 +-
 arch/s390/include/asm/sections.h                   |   1 +
 arch/s390/include/asm/set_memory.h                 |  12 +-
 arch/s390/include/asm/stacktrace.h                 |  13 +-
 arch/s390/include/asm/static_call.h                | 117 +++++++
 arch/s390/include/asm/text-patching.h              |  14 +
 arch/s390/include/asm/tlbflush.h                   |  12 +-
 arch/s390/include/asm/uaccess.h                    |   9 -
 arch/s390/include/asm/vmalloc.h                    |  16 +
 arch/s390/kernel/Makefile                          |   1 +
 arch/s390/kernel/alternative.c                     |  28 +-
 arch/s390/kernel/ftrace.c                          |  11 +
 arch/s390/kernel/jump_label.c                      |   3 +-
 arch/s390/kernel/kprobes.c                         |  40 ++-
 arch/s390/kernel/machine_kexec.c                   |   7 +-
 arch/s390/kernel/module.c                          |  15 +-
 arch/s390/kernel/nospec-branch.c                   |   4 +
 arch/s390/kernel/stackprotector.c                  |   6 +-
 arch/s390/kernel/static_call.c                     |  36 +++
 arch/s390/kernel/vdso.c                            |  19 ++
 arch/s390/kernel/vdso/Makefile                     |   7 +-
 arch/s390/kernel/vdso/gen_vdso_offsets.sh          |   3 +-
 arch/s390/kernel/vdso/vdso.lds.S                   |   3 +
 arch/s390/kernel/vdso/vfutex.S                     |  22 ++
 arch/s390/kernel/vmlinux.lds.S                     |   2 +
 arch/s390/kvm/gmap/dat.c                           |   5 +-
 arch/s390/mm/dump_pagetables.c                     |  18 +-
 arch/s390/mm/init.c                                |  55 +++-
 arch/s390/mm/maccess.c                             |   9 +-
 arch/s390/mm/pageattr.c                            | 350 +++++++++++++++------
 arch/s390/mm/pgalloc.c                             |   7 +-
 arch/s390/mm/pgtable.c                             | 175 ++++++-----
 arch/s390/mm/vmem.c                                |  95 +++---
 arch/s390/net/bpf_jit_comp.c                       |  21 +-
 arch/s390/pci/pci.c                                | 123 ++++++--
 arch/s390/pci/pci_debug.c                          |  15 +-
 drivers/s390/char/diag_ftp.c                       |   5 +-
 drivers/s390/char/hmcdrv_cache.c                   |  18 +-
 drivers/s390/char/hmcdrv_ftp.c                     |  14 +-
 drivers/s390/char/sclp.c                           |  52 ++-
 drivers/s390/char/sclp_ap.c                        |   4 +-
 drivers/s390/char/sclp_cmd.c                       |  13 +-
 drivers/s390/char/sclp_con.c                       |   5 +-
 drivers/s390/char/sclp_config.c                    |   4 +-
 drivers/s390/char/sclp_cpi_sys.c                   |   4 +-
 drivers/s390/char/sclp_ctl.c                       |   5 +-
 drivers/s390/char/sclp_ftp.c                       |  14 +-
 drivers/s390/char/sclp_mem.c                       |  12 +-
 drivers/s390/char/sclp_pci.c                       |   8 +-
 drivers/s390/char/sclp_sd.c                        |  20 +-
 drivers/s390/char/sclp_sdias.c                     |   5 +-
 drivers/s390/char/sclp_tty.c                       |   5 +-
 drivers/s390/char/sclp_vt220.c                     |   4 +-
 drivers/s390/char/uvdevice.c                       |   4 +-
 drivers/s390/char/vmlogrdr.c                       |   4 +-
 drivers/s390/char/vmur.c                           |   8 +-
 drivers/s390/char/zcore.c                          |   8 +-
 drivers/vfio/pci/vfio_pci_core.c                   |   4 +
 drivers/vfio/pci/vfio_pci_priv.h                   |  18 ++
 drivers/vfio/pci/vfio_pci_zdev.c                   |  64 ++++
 include/uapi/linux/vfio.h                          |  30 ++
 78 files changed, 1406 insertions(+), 448 deletions(-)
 delete mode 100644 arch/s390/boot/machine_kexec_reloc.c
 create mode 100644 arch/s390/include/asm/futex_robust.h
 create mode 100644 arch/s390/include/asm/static_call.h
 create mode 100644 arch/s390/kernel/static_call.c
 create mode 100644 arch/s390/kernel/vdso/vfutex.S
