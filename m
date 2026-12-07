Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666095;
	b=W13L+lTxU9B31TMks6H/1PkmoOPecjjDRE9afomfhgHzxlhU5890nAozJ/FwPI99Zuf6
	 TS7RO0U4QlSQNXTyFwxhkP/oiFK4c9638DqYr4zTgnTB8zQR+2alfE0z/2nrdAZfY53xz
	 nCjpSlgxAD1EmmvyS/A9MCXpRkBanax9TSR8hfO1ka2d+hRxV8ST7O3Dvx1ynjvjCw5rF
	 zaY/E5qE6P184UvDFCxWz3P1uc7MN0OqSCiKAbtu8EN8L/9w8tpfKW5mMZFWVeBzKcEu+
	 mjiVHiQcNkmFA3vcxuq8kLHtvHAALVHUxpbc1RJ9dbiNnek0PrZE5bBH6tEJhOwTMIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JRZPjzsx0QGM4YItp0yCExLWALKm1Y3aiGGCKTi+gKs=;
	b=CCCq3SYzKBbG45Pi2KABWtQTe0uB/QVCN1LmTQ3vPoL+E+tRw81EGVkMFAzw9ssvh1LA
	 rZlmSNQWvUSZSGoaKZnaut8jBr0kXaDM4PXodZRI8DOZ7ABXC6WZugOdwqmO40DxOTYeZ
	 Tt7VpAhk0EsByn83Fho3D09jswz9nN7cC3Q/YWGGRJAzmMdfUaPYUThTDFWLwqsKF5SVC
	 iEwf8zJb5rdJQ4mcqLLAjWzVW7e7S1wEJLgNbCV6EVL4xgSR5c53pj12DKncXiKRDjeiq
	 zGTsIpX2Y3ZxJGAiW3F8fSzjihWEr8Fcir7MnzYiuUSBLrSL2gKWa8eqj9N/oYb3Zhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gxiysUzd;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4D7606A32F;
	Mon,  7 Dec 2026 17:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4D7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gxiysUzd
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUg0r2662693;
	Mon, 7 Dec 2026 17:54:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=JRZPjzsx0QGM4YItp0yCExLWALKm1Y3aiGGCKTi+g
	Ks=; b=gxiysUzd2StPh3PeOcspXZZM/5JLu37XmIkJQvka8AxgVfTmIMVoLwlh1
	zDbGxHQoSi83ErjNTkgjQe4lo1hJhKY1oLAWO2ZV25rKiOOLAXwh4HRCtLFwEfhX
	qjP5D8VyH9ZwOZ5jruih7ctMyDnz3w7n8ug1a0fMZTtIOgbXCNy683Gt75FAL4OR
	533MUzBWgnDNOxMuR1URbG+yLdsZr1G3iqM2Jwpvl2eL2eEz8EFniDz1am/AMXYQ
	2o6zfRSmPWCTBkB6ub2ibgY2w6aQum2HabyBjqI/ZgMWnF9eTAmms7ZiCHMrDZGv
	qHeW7/iDyJoiuPUAeuRA01ufKHVqg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s1yva-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:30 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYIBS011973;
	Mon, 7 Dec 2026 17:54:30 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk6bmg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:30 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HsStk4129370
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:54:29 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9B03058068;
	Mon,  7 Dec 2026 17:54:28 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 928655806E;
	Mon,  7 Dec 2026 17:54:25 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:54:25 +0000 (GMT)
From: Mikhail Zaslonko <zaslonko@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Ilya Leoshkevich <iii@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>, Jiri Bohac <jbohac@suse.cz>,
        Jonathan Corbet <corbet@lwn.net>, Usama Arif <usama.arif@linux.dev>,
        linux-s390@vger.kernel.org, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/8] s390/kdump: Add crashkernel CMA support
Date: Mon,  7 Dec 2026 18:54:16 +0100
Message-ID: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16f2d6 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=c92rfblmAAAA:8 a=VnNF1IyMAAAA:8
 a=5KyjthiEFrfcw1M12DQA:9 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: ZIsIE3TjDAKAEyrz5BpF2Vfyzqrmletg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX7ggS7Vq7tmLF
 p68W2SHchWU2LiLYnRLXXsTx1Ay1fcYEsbFs1GlM3/SLmD19bcsV3Csl5Ma7JCXfDyvty090imh
 eHhkC/f69C/PJWnPo65HUFHiluiUAhZsEl5g8cXBBX4IoKHkNQVt9Xl2hOWLB9ii2eRBKzud6gm
 rPdIlzamgL0cOydV30L+VrukX/VMcH4FkdG348REdyeGq5nQNW2Rd0NKseOmUDAJYpWpLjmJpTI
 0Y7GcIHkneQr9cjOJ/wNOSz35y8GrrBa7a84IuI21aoVQyjPipcT90/1KckOKMjWp4E6mCYo6eJ
 EgC7GoGrrNYSK6RUKpUUkPg5vLlpketz+WJBa5zzLvrHcjI3/mroVV24H5Uf83PAlC3LbW2OQ9r
 pEDjBrOkW61CW8tAt12lqO1sA7UOCSgvg+PaLiiyZO0BS2etKHFdtQ1UDlBneGTrp/dyE/gmvxy
 F4k61wDdOlb2xytsqeQ==
X-Proofpoint-ORIG-GUID: ZIsIE3TjDAKAEyrz5BpF2Vfyzqrmletg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX9vYAbG/o3j2v
 WOFd2S7VRuT/Um+Ew6HszK/kjCWPLqnSjKwr43iNy2lnq9RFJrsyUpA902pOdOnujt08+XTAOzK
 /x1nC56spbtq37HAo1IfZLegVdro750=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070059

This series adds support for crashkernel=size,cma on s390, as already
available on x86, arm64, riscv and powerpc. In addition to the regular
crashkernel reservation, CMA memory is reserved. The production kernel
uses it for movable allocations, and the kdump kernel uses it as
additional memory. The regular reservation then only needs to hold the
kdump kernel and its initrd.

On s390 the kdump kernel runs in the crashkernel memory, which is
swapped to address 0, and its decompressor limits usable memory to the
crashkernel size. All other memory belongs to the crashed kernel and
makes up the dump. To use the CMA memory, the kdump kernel has to know
where it is, and the decompressor has to handle usable memory above
that limit.

Patches 1-3 hand the requested size to the generic crashkernel CMA code
with crashkernel_cma_set_size() and store the resulting ranges in the
parmarea of a kdump kernel loaded with kexec_file_load(). The generic
code reuses existing hugetlb CMA memory first. The ranges are sorted by
address when they are copied, as the hugetlb ranges come before the
dedicated CMA ranges. For this, 64 of the 72 parmarea padding bytes
before the command line are used, enough for the four ranges the generic
code reserves at most. Kernel images have this area zeroed, so older and
newer kernels keep working together, just without CMA memory for kdump.
kexec_load() needs a matching kexec-tools change, which can read the
ranges from /sys/kernel/kexec_crash_cma_ranges. They are not necessarily
sorted there.

Patch 4 replaces the decompressor's usable memory limit with a small
sorted array of usable ranges, physmem_info.usable[]. The iterator
returns their intersection with online memory, and the boot allocator
walks only these ranges, top-down from ident_map_size. The identity
mapping, the KASAN shadow and memblock use the same iterator. A normal
boot has a single range from 0 to ident_map_size and behaves as before.

Patch 5 excludes the CMA ranges from /proc/vmcore. They are kept in
oldmem_data and added to oldmem_type next to the crashkernel memory, so
no PT_LOAD headers are created for them.

Patch 6 lets the kdump kernel use the CMA memory. If the parmarea
contains CMA ranges, the decompressor does not limit ident_map_size to
the crashkernel size and adds the crashkernel memory and the CMA ranges
as usable ranges. All other memory up to ident_map_size is treated as
a memory hole. The CMA memory is then mapped, added to memblock and
freed to the buddy allocator like any other memory. Boot allocations can
use it as well: page tables, the KASAN shadow and the initrd.

Patch 7 skips the generic 10 second wait for pending DMA before the
kdump kernel is started. s390 does not need it, as s390_reset_system()
terminates all in-flight I/O before the kdump kernel starts. The patch
makes the timeout overridable in kernel/crash_core.c and sets it to 0
on s390. It is the only patch in the series that touches generic code.

Patch 8 updates the documentation.

Without ",cma", the behavior is the same as before: the decompressor
has a single usable range, and a kdump kernel uses only the crashkernel
memory.

Tested on a 32G z/VM guest and on a 64G LPAR:
- crashkernel=82M crashkernel=1G,cma: the kdump kernel has ~1.1G of
  memory and writes a dump that contains all memory except the
  crashkernel and CMA ranges. With crashkernel=128M alone, the same
  kdump kernel and initrd run out of memory.
- 26G of CMA in four ranges (z/VM): same result.
- hugetlb_cma=2G crashkernel=82M crashkernel=3G,cma (LPAR): 2G of
  hugetlb_cma memory reused and 1G newly reserved, same result. Also
  with a dedicated range below the hugetlb_cma area, so that the ranges
  have to be sorted before they are passed on.
- crashkernel=5G crashkernel=2G,cma (z/VM): the CMA range starts below
  5G. The kdump kernel uses only the part above 5G, and the part below
  stays in the dump.
- With ",cma", the kdump kernel starts without the 10 second wait.
- Without ",cma": same memory layout and dump as before.

Changes since v1[4]:

Rebased onto kexec-next[1], which changes the generic code this series
builds on:
- Patch 1: select ARCH_HAS_GENERIC_CRASHKERNEL_RESERVATION instead of
  defining it, as kernel/Kconfig.kexec now declares it.
- Patch 2: pass the size to crashkernel_cma_set_size(). The generic code
  now reserves the CMA memory in mm_core_init_early(), after
  setup_arch(), and reuses hugetlb_cma memory first. So with
  hugetlb_cma=, crashkernel=,cma on s390 reuses that memory as well.
- Patch 3: sort the ranges when filling the parmarea instead of in
  setup_arch(), where they are not known any more. The generic code adds
  them in no addressed order, reused hugetlb CMA ranges come first.
- The two generic fixes v1 referred to are part of kexec-7.5 now.

Changed after the Sashiko review of v1 [2]:
- Patch 5: a CMA range can lie below the crashkernel size, mainly with a
  crashkernel larger than 4G. That memory is swapped with the
  crashkernel memory and not used by the kdump kernel. Keep it in the
  dump and exclude only the part above the crashkernel size.
- Patch 6:
  - Add only the part of a CMA range above the crashkernel size as
    usable memory, instead of merging it into [0, oldmem_data.size).
  - Pass at most the crashkernel size to parse_crashkernel() in a kdump
    kernel. ident_map_size is no longer capped there, so a crashkernel=
    on the kdump command line was accepted and its range lay outside
    the usable memory.
- With debug_pagealloc=on, a kdump kernel that uses CMA memory has a
  hole in its identity mapping, and __kernel_map_pages() crashes on the
  first page above it. Commit "s390/mm: Skip holes in identity mapping in
  set_memory()" on the s390 tree [3] fixes this.

Not changed, reported by Sashiko:
- CMA allocated below the crashkernel size (patch 2): this is decided
  by the generic allocation code. Since patches 5 and 6 handle it, the
  cost is capacity only for kdump kernel.
- CMA ranges dropped with 3-level paging (patch 6): This needs several TB
  of memory and a CMA range above roughly 3.5 TB. CMA is allocated
  bottom-up from 4G, so I don't expect that in practice.
- Missing KASAN shadow for holes (patch 6, Low): in a kdump kernel these
  holes are the crashed kernel's memory, which is guest storage, so
  z/VM cannot load a DCSS there.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git/log/?h=kexec-next
[2] https://sashiko.dev/#/patchset/20261112112105.1169118-1-zaslonko%40linux.ibm.com
[3] https://lore.kernel.org/linux-s390/20261129165327.1188117-1-hca@linux.ibm.com/
[4] https://lore.kernel.org/r/20261112112105.1169118-1-zaslonko@linux.ibm.com

Mikhail Zaslonko (8):
  s390/kdump: Enable crashkernel CMA infrastructure
  s390/kdump: Reserve crashkernel CMA memory
  s390/kexec: Pass crashkernel CMA ranges to the kdump kernel
  s390/boot: Allow additional usable memory ranges
  s390/kdump: Exclude crashkernel CMA memory from vmcore
  s390/kdump: Use crashkernel CMA memory in the kdump kernel
  s390/kdump: Skip the crashkernel CMA DMA wait
  Documentation: kdump: Add s390 to crashkernel CMA

 Documentation/admin-guide/kdump/kdump.rst     |  3 +
 .../admin-guide/kernel-parameters.txt         |  2 +-
 arch/s390/Kconfig                             |  1 +
 arch/s390/boot/boot.h                         |  3 +-
 arch/s390/boot/kaslr.c                        |  4 +-
 arch/s390/boot/physmem_info.c                 | 65 ++++++++++++++++---
 arch/s390/boot/startup.c                      | 32 +++++++--
 arch/s390/boot/vmem.c                         |  7 +-
 arch/s390/include/asm/crash_reserve.h         | 24 +++++++
 arch/s390/include/asm/kexec.h                 |  3 +
 arch/s390/include/asm/physmem_info.h          | 63 +++++++++++++-----
 arch/s390/include/asm/setup.h                 | 10 ++-
 arch/s390/kernel/crash_dump.c                 | 52 ++++++++++++---
 arch/s390/kernel/machine_kexec_file.c         | 10 +++
 arch/s390/kernel/setup.c                      | 20 ++++--
 kernel/crash_core.c                           |  2 +
 16 files changed, 251 insertions(+), 50 deletions(-)
 create mode 100644 arch/s390/include/asm/crash_reserve.h


base-commit: 31baba50dacc74f121f725d422d9b58102fd7503
-- 
2.55.0

