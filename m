Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655702;
	b=RSsYMM16iwibwP3JdEpiUpSuv3H4Ni84/YEfCBoy/7wd2jtqAY9MVzzkrINjAO5NO2FQ
	 T03oOJPi5TZssSM3jlNREu2z/TWt4Ec8OaAyet/hbR3ASaiuhXRcWNR4yKMl3Ob1jBW54
	 HrJdFydPYnXXPIlWr1O9pIWD87NDCbsdDzUoUe2RS2gPKy4LubX/ft38T1liZpoxtlac+
	 BTqSJEg3xlNx2B/9x92sHcQZUVfr4yFuVfcbpNpoowt4nKmimzmzuOpP95Vcd5OfX+ugs
	 RcPMpVy2bTDNoGqNJBEKTLh0S+2UBfBGvL/YWCYk6aQgsk1vjuPckWh/vuQIfix6c6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vd7bALxcyWsetIMekHxSovs6H+LeTtiOCgo3AjpnGLs=;
	b=PyOXCqjrGHElnwe3HtG9/uojXqBATXRCSdObPn/SctXfbliK3rrJ3OMQmdTD9YhBO7ZU
	 EprpMQv0LYNA48sv+BvnOANu9YZFn9Q4XKCqLP7SSBWpVdR2XzN+/Ml/EIgKRWzL2TQtG
	 yugTsRBuENVZOmpxfs1MSiBAuAYuOIH5ppfZb+mbj8lv24PDg91dVe8FwOVZLL92n6A12
	 jpi6ribvOtXGkj00C+RugHWapRIu1rELEewVaq5AjtOd7mF2upRaXfkdoHmcH6KWtBJZ1
	 GlqgVPbBJI+FrfnbweYk293Kax2vr2d2OGVob/y/KGhPW2IIjluTCkrghdbbDXt1dIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=muus4ABg;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF84606A334;
	Mon,  7 Dec 2026 15:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF84606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=muus4ABg
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUJC21912645;
	Mon, 7 Dec 2026 15:01:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=Vd7bALxcyWsetIMekHxSovs6H+LeTtiOCgo3AjpnG
	Ls=; b=muus4ABgclcF+2aUCYbwNYCNH4PrIcp6Ja4bD8lcrblJDL2l7CkDcEL+/
	GzSYbBUxBcAaSr88X2OTYn5BZh3YvkslidpULJfRcFMYSx4zet18WZWjo0kGnfRb
	8nsrXjLSnvewiHfYgWujpgN1qfW+2cvd4wJbYeoVR2zUCvr2h4DiDdxJo7wGb6ld
	Cbr0cemqIlMjJISG7xAN4HPpSSuRwhdKIOuQVmijV8rH0pkIDI6uDozIRaUGKY0t
	Dp0IRr17BSYdBFwTSwKrx14OY8HhKQhPqykfv1WWdrL4KqF59xQUBz2bir1EydQi
	KbhrAhaV1KCc0x27XtOoBI2XGkTng==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s19rq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:31 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7EQaYx1243073;
	Mon, 7 Dec 2026 15:01:30 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gwj0m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 15:01:30 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7F1Ti427591374
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 15:01:29 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4636158062;
	Mon,  7 Dec 2026 15:01:29 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E14E55805D;
	Mon,  7 Dec 2026 15:01:27 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 15:01:27 +0000 (GMT)
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: [PATCH v3 00/19] s390/mm: Large kernel mappings for vmalloc and execmem ROX cache
Date: Mon,  7 Dec 2026 16:01:08 +0100
Message-ID: <20261207150127.1701117-1-hca@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16ca4b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=CSdPXoEfNXwJJWzDGYAA:9
X-Proofpoint-GUID: glYMcvRAoZ-z7kTYV_gagkx8IBtx6_9o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX0qsfWv8q5OoG
 n8ASoBmNQBfIxge4qEB1RKOP3X81VnnVtXAjGVJhnDNne7Xas0oDq3zCb1eNnqiKJX80VQrPx1y
 EVprystJoAtGeMHR00w2ivryFxZ/ZzCGFvv1BqZfTnYuAUBT1esMFe0EQq0FbH2Zr9wUvTGm9BK
 6ffuQy7Z51Ju2YnM0O01x29bNfKzM1MvoKeW4OoOOmznMls9Rj0BjnJSbALro/z4+GMIXfSd+IC
 /g6rwzkDRqlxpPpxbuE1+8te8J1lM8UdOKuIlVfbv8FIEM2e0rPj5x8JTxn/Vg3LVuu+6DVXl4f
 vJSCPrbg+B7Z5Gg2LPo4zMCl8A/+TANs62+OYvjppGaHvK1ZiajIbuV4mlVe80oFUbu47/FVs5l
 bPzEC7g1XLyhpRYPgoLVVna08oBjwDuFh5mFLq3I14vxwBURad1KHjiY9k/MGGCI5Uk9gAK5KD6
 VenQ7L+yLr0OtOciDWQ==
X-Proofpoint-ORIG-GUID: glYMcvRAoZ-z7kTYV_gagkx8IBtx6_9o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0OSBTYWx0ZWRfX9Gg6UyGXz0+X
 PtRpI4z9IVlWv22ZR5O7ElTTsQTKAcVRHJARZuq2U+h0coxxv0+tuCvtP6ZGrz4DwJ7jvx6wir6
 98AlbW3Ui5s4oc8Q6z5HYCLEDJW99a4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070049

v3:
- Add Fixes tag to ftrace trampoline allocation patch [Sashiko]
- Reword commit message(s) [Shasiko]
- Add includes plus forward declaration to set_memory.h [Sashiko]

A patch for potential use-after-free with lockless page table walkers
like __vmalloc_to_page() via /proc/kcore has been sent:
https://lore.kernel.org/linux-s390/20261207103311.3071224-1-hca@linux.ibm.com/

The potential problem with KMSAN, as reported by Sashiko with v2,
needs to addressed separately.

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

Series applies on top of linux-next 20261204.

Thanks,
Heiko

Heiko Carstens (19):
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

 .../features/vm/huge-vmap/arch-support.txt    |   2 +-
 arch/s390/Kconfig                             |   3 +
 arch/s390/boot/vmem.c                         |   1 +
 arch/s390/include/asm/pgalloc.h               |   2 +
 arch/s390/include/asm/pgtable.h               |  43 ++-
 arch/s390/include/asm/set_memory.h            |   8 +-
 arch/s390/include/asm/vmalloc.h               |  16 +
 arch/s390/kernel/kprobes.c                    |  16 -
 arch/s390/kernel/module.c                     |  13 +-
 arch/s390/mm/dump_pagetables.c                |  18 +-
 arch/s390/mm/init.c                           |  45 +++
 arch/s390/mm/pageattr.c                       | 350 +++++++++++++-----
 arch/s390/mm/pgalloc.c                        |   7 +-
 arch/s390/mm/pgtable.c                        |  81 ++++
 arch/s390/mm/vmem.c                           |  81 ++--
 15 files changed, 521 insertions(+), 165 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.53.0

