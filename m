Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581764;
	b=dFkW/f9ht2K1A4Ne1dxL93Z3Wj4jQsY6lPTD7TSeYCTVIU1p55tW21/dnBU4oWNPRZOR
	 dK4Zmj9xrtxOssKQrXdARAo0D+tH1i/LphBDZfcL0CTKTSk6qSHZNw5LBlePadV5rKlxd
	 2a+0plLwGqdy9b9Nr02egjMznuVy4b13DUL+qPupdIANuHaWeyOm7bDzu2C9vdCv4ri7T
	 wV3nVm1DQ9TfaXFYWWZLmCFahgZqb5kPrw41jRkwCjDSgeqsCX+EocdjSAKESteSwPwEy
	 g2bTvuf++iEE+NPS5466PF/JsCk9nw5Z52YOfNakP2SwjKnWhQUT2V+lb+1slgGl4tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v1Yv3Qo+U+784+ATFs0f7Tn2KHaSE+gdH2kH7AXNSb4=;
	b=oa3zI1iBtULCn5xMnTqyx+d+1Q6hSn/g/xbJaxQgUHAa3RqJP3z67u1YDoNej/7s27mi
	 ajXQR7cLYXJ0nlD0C48hgKRcoC/bfPgqeNiSQIEqjy+R4jzIogyCln7HLrLGyStgIKgl0
	 WgRFNsFeXHOGaEOxO/a31ttNKU54LQZMVjl1+r9r3B+5jDL139llZE++1vrGMB2J/aJmO
	 s7z8DNJylyxw3WCg7FCCecOa05OGVDROyCLrfCu1a0bApNe0eO8dj7/mQJV9msOfmEy+z
	 iaXAABy4vLJKIPRvlHDo6ZxXJv2BNuPljlraX8x9LBlf+knPS9ds4tzaznf7mEZOq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gid9gELo;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E8F606A31F;
	Sun,  6 Dec 2026 18:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gid9gELo
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6H0Hc74071024;
	Sun, 6 Dec 2026 18:29:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=v1Yv3Qo+U+784+ATFs0f7Tn2KHaSE+gdH2kH7AXNS
	b4=; b=gid9gELoxNJyg3lMxQlXncCAUMztl590lZi4d+Q5rehqnOiVx11IXgC2y
	K+btxREGpkCK1yiKvz300G/Nos0NwGo9yzuzXbCkJ7PLeQ4VVm3qgU2sTj9IWJE7
	GqIkdB5beCby0R7pJXU9XttP6KNaqhT+49Zrb+o8PHEGaClfcTYoMkwnNVzHkYLM
	03b5ur1JDns5u5Hb/tJZq3cnrE0FnIguoNkXnXEd8kih0quoYPiV9/+LfD9Dakt9
	darqUYWDI2V9RBzwmmrBynEUvwtmyLuf3yH6nGCKOzc9KAOM/NxZ0ZdXujMVBmzU
	YeuFvT3GtpRqqLo0ST/euS6pwqkvQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8rwasm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:14 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6Gnejt1270000;
	Sun, 6 Dec 2026 18:29:14 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxj2vq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 18:29:14 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B6ITDqm21627456
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 6 Dec 2026 18:29:13 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1FFF05805A;
	Sun,  6 Dec 2026 18:29:13 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B10625808C;
	Sun,  6 Dec 2026 18:29:11 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun,  6 Dec 2026 18:29:11 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v2 00/20] s390/mm: Large kernel mappings for vmalloc and execmem ROX cache
Date: Sun,  6 Dec 2026 19:28:30 +0100
Message-ID: <20261206182850.1758673-1-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b15a97a cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=QQkUXMzx2WpNYjMEGAQA:9
X-Proofpoint-GUID: aTLHDYan6qSGwIvI4_yckBu9iClCKRpj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX64YDbLOSXNW8
 cbOIrRS5MutkxK1BrqfZfIjNbWWz8iiwY0wt2EY9hr5C4RMNUjT2OtkpVeiEFxdBBsS/W0wHuKE
 ggGgeUL+Fqkkte1hW2GvFTI5waGXiex4iae970FHj2glfkrIcjKrmWP/lICgQ61TVjY5G+s5zkc
 i7nAFY+RdPyrsQzJCt/cMsgoJtb4QmRukSWN8BpYhVfMzBEfERsCp/zy8+ynqLWMNqaySzwOLek
 tvS4MALSsq77LpySl8NIOU5q0TupofvV0yoYrUScfBvi6+OxSUlEdVH24T5iH83oXsXmG2yHGPz
 MXmfgFQdq/wH8bCzfrVPysEtMlkt/k3vGRF6UkygPyzCBPcW9n502cvN0UBDamudzcJu9AmWUmv
 L69xQ0GEoh1jzs0VFLk91/SHdQJiE5DKnR27dwyRDsuXmIOt2oFYcklURUAqfrWFc9QwuuSmkFE
 S5Rxsijdq6RjCzmcUIA==
X-Proofpoint-ORIG-GUID: aTLHDYan6qSGwIvI4_yckBu9iClCKRpj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MSBTYWx0ZWRfX7VLijx35ymDZ
 Hr3l8iTz7lkQ8wCc/J4D8Xwv4a1/96++YocgkpyTrpMw2n4m8+QSrTKT0Ne4ME8+CZvnheDCPfX
 zUqnJt86UpT+N/Cz7Asxdkl5oWVJZBY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060051

v2:
- Reshuffle patches to get dependencies right
- Fold adding _SEGMENT_ENTRY_TYPE into kernel page table permission patch
- Check return value of split_pud_page() in modify_pud_table()
- Skip ftrace trampoline allocation for empty section [Sashiko]
- Add more checks to page table allocation / freeing [Sashiko]
- Add missing _ref attribute to vmem_pte_free() [Sashiko]
- Avoid potential physical address corruption caused __va()/__pa()
  round-trip [Sashiko]
- Use _PAGE_SPECIAL instead of _PAGE_UNUSED for _PAGE_KERNEL_4K for
  marking intentional 4k mappings [Sashiko]
- Avoid splitting direct alias [Sashiko]

Not addressed:

- Lockless page table walkers like __vmalloc_to_page() need to be
  addressed separately; same problem exist on x86. For /proc/kcore
  readers the fix seems to be simple enough.

- Adding explicit EXECMEM_FTRACE and EXECMEM_KPROBES ranges leave the
  direct map aliases in some cases writable. This appears to be an
  execmem "problem". Won't be addressed with this series.

v1:

Enable the execmem ROX cache on s390. With EDAT1, module text, kprobes
and ftrace allocations are backed by 1MB read-only and executable
mappings instead of 4k mappings, which reduces TLB pressure.

The series consists of several parts:

Patches 1-4 are fixes and preparation, which are also useful on their
own: init_mm->asce_limit is initialized, the direct map page counters are
no longer modified for the kernel image, kernel page table changes are
serialized with the init_mm mmap lock instead of two unrelated mutexes,
and the vmem code uses the generic page table allocators.

Patches 5-7 add the page table dump WC attribute and implement
HAVE_ARCH_HUGE_VMAP and HAVE_ARCH_HUGE_VMALLOC, so that vmap(),
ioremap() and vmalloc() can use 1MB mappings.

Patches 8-13 rework pageattr.c: add helpers to replace live kernel page
table entries, use a common helper to change permissions on all page
table levels, avoid splitting mappings if the resulting entry would be
identical, mark intentional 4k mappings, and collapse split mappings back
into large pages after a successful set_memory_rox().

Patches 14-17 add PAGE_KERNEL_ROX, EXECMEM_KPROBES and EXECMEM_FTRACE
ranges (which makes the s390 specific alloc_insn_page() and the explicit
set_memory_rox() for ftrace trampolines obsolete), and finally enable
ARCH_HAS_EXECMEM_ROX.

Tested on s390 with EDAT1: all module text lives in two 1MB "PMD RO X"
mappings which stay intact across module load/unload and ftrace
selftests.

Series applies on top of linux-next 20261202.

Thanks,
Heiko

Heiko Carstens (20):
  s390/module: Skip ftrace trampolines allocation for empty section
  s390/vmem: Check return value of split_pud_page() in modify_pud_table()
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

 .../features/vm/huge-vmap/arch-support.txt    |   2 +-
 arch/s390/Kconfig                             |   3 +
 arch/s390/boot/vmem.c                         |   1 +
 arch/s390/include/asm/pgalloc.h               |   2 +
 arch/s390/include/asm/pgtable.h               |  43 ++-
 arch/s390/include/asm/set_memory.h            |   4 -
 arch/s390/include/asm/vmalloc.h               |  16 +
 arch/s390/kernel/kprobes.c                    |  16 -
 arch/s390/kernel/module.c                     |  13 +-
 arch/s390/mm/dump_pagetables.c                |  17 +-
 arch/s390/mm/init.c                           |  45 +++
 arch/s390/mm/pageattr.c                       | 350 +++++++++++++-----
 arch/s390/mm/pgalloc.c                        |   7 +-
 arch/s390/mm/pgtable.c                        |  81 ++++
 arch/s390/mm/vmem.c                           |  84 +++--
 15 files changed, 518 insertions(+), 166 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.53.0

