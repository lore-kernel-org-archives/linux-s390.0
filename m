Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269678;
	b=3nux+27TZtSBcD87P5tJhVJreb7nmj6N2BDtwRSGJpail4sCN4IDhG7eKzIGmfg/gqmw
	 ZmcuWywy5CXI18Up9cCciRXe9g8T1IBbNP9/mCuRkPpxpb+mrUFMtrb1Qg8AYD9wA1pPf
	 wcdn1F5KztJxECCOMoD/LKOeA1ZNc6rmghGO4iotYmYYZcw+/1EiMR7jFclTFGE+qhtVM
	 KwtHXmOQIGrrEcaeoTP2toLLgeNm0zjzD61YqOVUi9yVuAcjAa9ydpdUgMh7vVuRaB0a0
	 9zpukL6vVfozMFoifFcGGY6QLmsO+pgbT0R8zz7uklo0VWEDIkTJnPm52z1KnZWNeCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x+p1BivMKqZQF2Lai/zKcpPx++y3KNVi7TiXeFum94Y=;
	b=hZnjLsBDJtvwLAstPQRRKBEQZdaI6cNVpprbgJuzggMu23gkzhmsS7a1GUmHVpQ2kATy
	 xAOVBqAHwcvtG6T5l1NPV/kDmu3eo7deMJpNcOxTGkLpYSYx0VBo6aI/sNfoaD62HKKhp
	 w55i+qqo2lH6MCuoYZb9ORQpghS5Tjv7CRBiJIhqeARtWZkXN4PP+M8c/UEwewCA6Xzyg
	 Usrlfe/Ia3CyO/YHQIUHruxJgEzSANE+CbnoeiXEDK7/UnKtj37WSEW1LYjHcKsmSb2g5
	 MZQCcbzac1YA2KgieUvJ2nD6ADzi+cD79poy7rWj9lYn5/aMdUPlGDW9+hKW56hGaBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hsJBrS1V;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA33B606A329;
	Mon, 14 Dec 2026 17:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA33B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hsJBrS1V
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGUT2H860325;
	Mon, 14 Dec 2026 17:34:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=x+p1BivMKqZQF2Lai/zKcpPx++y3KN
	Vi7TiXeFum94Y=; b=hsJBrS1V1Xnv9pWqALpvigKgvGd7kQJBdYUPgfhm0tDjQ4
	3wsk1gu9m80GEz62hCx+8QzqtecbY9KlO5QEW92dIHs1EuaG9OjcWD+WWXtL69CS
	KMq7n8HGpLn9jOXpL15wchx6yCeTuWo8SUxXBxlY0VFw+nvJkTyeusXv85W8JGPD
	ium6L8d8wLH51yCx3ItjGUjmW8ll6t+MKFPv8g0Z6xJceo38VBW3+7Sdp1ulaZbR
	7uvOhPBuYAWDQGlqKrc0wQKTqXij+0vsGOweZ9iT0HoQp5yI+01vzcuW9JmCQ2kw
	IG+/aoTybgeyjBo2RF8ByuhwG/ULvj6hLCQgs5gA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfj4g8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 17:34:34 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGJTMF1144578;
	Mon, 14 Dec 2026 17:34:34 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ydnsk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 17:34:34 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEHYXm465470896
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 17:34:33 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E80395805C;
	Mon, 14 Dec 2026 17:34:32 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DBD3658059;
	Mon, 14 Dec 2026 17:34:30 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 17:34:30 +0000 (GMT)
Date: Mon, 14 Dec 2026 18:34:28 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v3 00/19] s390/mm: Large kernel mappings for vmalloc and
 execmem ROX cache
Message-ID: <d306f809-5027-4e94-ba6f-1237c69ba829-agordeev@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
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
In-Reply-To: <20261207150127.1701117-1-hca@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ZahtSNA4yKs_ovJaNGqmp7lILMsBX5b3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX4ilc1FyxEFhP
 3BykdwIW/akeKDsLwLEdb+dbD4VCPEPAd9FwwRs4V7QC9jp4pxzh/ueDdY6qLrpeaJnAbrov4VR
 bhO2TuoaDr3PurkM+GQBJ0GZe1TejXA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfXxVS83V6SOthr
 SJ9iDL9v3rGoQtjsuJFXB01aabkXkVGbUsALY4kyVq4vs4WzgDHacbFaY8v6db2lga3MrMfAUm3
 D1Ht3SJDpURIzNUE+Qn9CYlux9lR3JixQXBtv/SLS+LulRJlUM3+W9B9PTwSe3MFl3gzmlKwzC/
 VXCPwR03GHnyvCs6iovXWsql5GNVDSj6MVRCljMMlhx/a9bc0V+S7Nr63jua7GXMXKx1INfE5s2
 1bj+1BKFLAqxk0DwwnlV3u+hmzr2kYS3Im0IRwwTa+7DGC2INmjCytLurKTrq8qdLopQ0HYk4Tv
 2oURk41Dd9ZpfSucYFr6ZFT1JCDp1JyZRWHeUHFls8JRnd8YMRxNIfBcJzjeVDFncqn5SzDTeLI
 +ep25mEm8/WTWeRmdmWfbIl6MQdv5cWeCkKNpEwBwqRAw2CkxUikJrsetTo7djz+YUcdghNWfZJ
 mrtODFCl3FdSDliSntA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b2028aa cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=nbyZULfamyhOoCjayz0A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: ZahtSNA4yKs_ovJaNGqmp7lILMsBX5b3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140069

On Mon, Dec 07, 2026 at 04:01:08PM +0100, Heiko Carstens wrote:
> v3:
> - Add Fixes tag to ftrace trampoline allocation patch [Sashiko]
> - Reword commit message(s) [Shasiko]
> - Add includes plus forward declaration to set_memory.h [Sashiko]
> 
> A patch for potential use-after-free with lockless page table walkers
> like __vmalloc_to_page() via /proc/kcore has been sent:
> https://lore.kernel.org/linux-s390/20261207103311.3071224-1-hca@linux.ibm.com/
> 
> The potential problem with KMSAN, as reported by Sashiko with v2,
> needs to addressed separately.
> 
> v2:
> - Reshuffle patches to get dependencies right
> - Fold adding _SEGMENT_ENTRY_TYPE into kernel page table permission patch
> - Check return value of split_pud_page() in modify_pud_table()
> - Skip ftrace trampoline allocation for empty section [Sashiko]
> - Add more checks to page table allocation / freeing [Sashiko]
> - Add missing _ref attribute to vmem_pte_free() [Sashiko]
> - Avoid potential physical address corruption caused __va()/__pa()
>   round-trip [Sashiko]
> - Use _PAGE_SPECIAL instead of _PAGE_UNUSED for _PAGE_KERNEL_4K for
>   marking intentional 4k mappings [Sashiko]
> - Avoid splitting direct alias [Sashiko]
> 
> Not addressed:
> 
> - Lockless page table walkers like __vmalloc_to_page() need to be
>   addressed separately; same problem exist on x86. For /proc/kcore
>   readers the fix seems to be simple enough.
> 
> - Adding explicit EXECMEM_FTRACE and EXECMEM_KPROBES ranges leave the
>   direct map aliases in some cases writable. This appears to be an
>   execmem "problem". Won't be addressed with this series.
> 
> v1:
> 
> Enable the execmem ROX cache on s390. With EDAT1, module text, kprobes
> and ftrace allocations are backed by 1MB read-only and executable
> mappings instead of 4k mappings, which reduces TLB pressure.
> 
> The series consists of several parts:
> 
> Patches 1-4 are fixes and preparation, which are also useful on their
> own: init_mm->asce_limit is initialized, the direct map page counters are
> no longer modified for the kernel image, kernel page table changes are
> serialized with the init_mm mmap lock instead of two unrelated mutexes,
> and the vmem code uses the generic page table allocators.
> 
> Patches 5-7 add the page table dump WC attribute and implement
> HAVE_ARCH_HUGE_VMAP and HAVE_ARCH_HUGE_VMALLOC, so that vmap(),
> ioremap() and vmalloc() can use 1MB mappings.
> 
> Patches 8-13 rework pageattr.c: add helpers to replace live kernel page
> table entries, use a common helper to change permissions on all page
> table levels, avoid splitting mappings if the resulting entry would be
> identical, mark intentional 4k mappings, and collapse split mappings back
> into large pages after a successful set_memory_rox().
> 
> Patches 14-17 add PAGE_KERNEL_ROX, EXECMEM_KPROBES and EXECMEM_FTRACE
> ranges (which makes the s390 specific alloc_insn_page() and the explicit
> set_memory_rox() for ftrace trampolines obsolete), and finally enable
> ARCH_HAS_EXECMEM_ROX.
> 
> Tested on s390 with EDAT1: all module text lives in two 1MB "PMD RO X"
> mappings which stay intact across module load/unload and ftrace
> selftests.
> 
> Series applies on top of linux-next 20261204.
> 
> Thanks,
> Heiko
> 
> Heiko Carstens (19):
>   s390/module: Skip ftrace trampolines allocation for empty section
>   s390/mm: Avoid __va() and __pa() round-trip in pmd_pfn() and pud_pfn()
>   s390/boot: Initialize asce_limit for init_mm properly
>   s390/pageattr: Only account direct mapping in direct map page counters
>   s390/mm: Show write-combining attribute in page table dump
>   s390/mm: Serialize kernel page table changes with init_mm mmap lock
>   s390/vmem: Use generic page table allocators for vmem page tables
>   s390/mm: Implement HAVE_ARCH_HUGE_VMAP
>   s390/mm: Implement HAVE_ARCH_HUGE_VMALLOC
>   s390/pageattr: Add helpers to replace kernel page table entries
>   s390/pageattr: Use common helper to change kernel page table permissions
>   s390/pageattr: Avoid splitting mappings if permissions do not change
>   s390/pageattr: Avoid splitting direct map alias
>   s390/pageattr: Mark intentional 4k kernel mappings
>   s390/pageattr: Collapse kernel mappings after changing page attributes
>   s390/mm: Add PAGE_KERNEL_ROX
>   s390/execmem: Add EXECMEM_KPROBES range
>   s390/execmem: Add EXECMEM_FTRACE range
>   s390/execmem: Select ARCH_HAS_EXECMEM_ROX
> 
>  .../features/vm/huge-vmap/arch-support.txt    |   2 +-
>  arch/s390/Kconfig                             |   3 +
>  arch/s390/boot/vmem.c                         |   1 +
>  arch/s390/include/asm/pgalloc.h               |   2 +
>  arch/s390/include/asm/pgtable.h               |  43 ++-
>  arch/s390/include/asm/set_memory.h            |   8 +-
>  arch/s390/include/asm/vmalloc.h               |  16 +
>  arch/s390/kernel/kprobes.c                    |  16 -
>  arch/s390/kernel/module.c                     |  13 +-
>  arch/s390/mm/dump_pagetables.c                |  18 +-
>  arch/s390/mm/init.c                           |  45 +++
>  arch/s390/mm/pageattr.c                       | 350 +++++++++++++-----
>  arch/s390/mm/pgalloc.c                        |   7 +-
>  arch/s390/mm/pgtable.c                        |  81 ++++
>  arch/s390/mm/vmem.c                           |  81 ++--
>  15 files changed, 521 insertions(+), 165 deletions(-)

Acked-by: Alexander Gordeev <agordeev@linux.ibm.com>
