Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641100;
	b=fBVmkMe0oApYxG9K8DvIffc5FwfXZAeOA3IdZBoLw4r6sZfbJW47S3hUBZMTY6Yzuv6F
	 CU9dAZsitiJWkQdaLGCD/ivV2m+ihzzcLrwgK+Q3GCL/AL6+8EBs/RcAZz/9nS59O55R6
	 EVdPKxQq4GNNau83miukkcS8IDKndoe482taHU2k1aE9FagC0LMnjM7HwhXWrumJ5nLmz
	 Mwx5MQAAdhcrLJccydQTA0hrD7MIXyYTjU7gvKlYCD9EoRQ3T7JI1W5HMgbr6ICFhXZy6
	 qK7Zxsmsu8hGNC50nwPg+8O11he3Hp3pWCDalHVIHUpxD/tcLlBrRxaKzT0pY8IJ7ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uEQPO/gYT2aSigo11u4Ep1zGfPfU+yQvReVY4ygqFzM=;
	b=az0T/K36GVouo9mbIXPLLjh1bgzO4q7xXOKBDkMTHRXaxZapLiN7syMFO7mz3lWOikf5
	 ygAcH4yS3qvIKEkD4KDYPKtOz/crCezng5nO+IrQgFN1xdA1AJhd4YiqmGdVeeSHMlMzB
	 h5617LU+bUjsyNSxCpPdDDoMhohDiTTTClPcMA+6JmDSqqfttxNivU8OGmMqkrFy7eWju
	 XBdFP0506jSHJ1G5TPstK5d/kOlu5JH9gKBVmIOdV3abQpD4Lr7e9CDjSEKiYiOq/v0KY
	 NTZMYCGqFL0M1V0aeiy4kKItrXlrC/gRm6Of/5OqraotJHBE5jtB0VLxQ2RFBJ4vSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gLVVgLmT;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8B6606A321;
	Mon,  7 Dec 2026 10:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8B6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gLVVgLmT
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUfDu266659;
	Mon, 7 Dec 2026 10:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=uEQPO/gYT2aSigo11u4Ep1zGfPfU+y
	QvReVY4ygqFzM=; b=gLVVgLmTfDG8URAa1cBdyrzhGYsC1s32CK8AMnFeW6zOOZ
	AEfLkuZueJ3B5zn+TQvSgAl1zTpFyl6kvHCioza1D06TasKCPOHsnirO9Nu3khVy
	8OuiKRlYClfdNXELjnDcHhA6kwHgi3RnA8m0zdd6043vt2bATTWfgaJ/jD8mHMQL
	Iwbjfb/Zl2K7o+6AGc6pMPmsFQdm6TJR36q3txNEKpKIZcV48cCetXnQW9lR1W3O
	eP8sCKpLFeJer5T3fblY1cNTlQSljsEOeTRmpllhKyLAHE3JKgBDpM8OyIBo9szR
	eMkNQAwsdhB+/rfvApBBoeE0/CVVkm7+sdywvRkg==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qgbfw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:58:17 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYEIJ1641648;
	Mon, 7 Dec 2026 10:58:16 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavmub6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:58:16 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7AwFLV16974462
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 10:58:15 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3B5765805A;
	Mon,  7 Dec 2026 10:58:15 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6278E58054;
	Mon,  7 Dec 2026 10:58:13 +0000 (GMT)
Received: from osiris (unknown [9.87.150.138])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 10:58:13 +0000 (GMT)
Date: Mon, 7 Dec 2026 11:58:04 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v2 00/20] s390/mm: Large kernel mappings for vmalloc and
 execmem ROX cache
Message-ID: <20261207105804.27838A57-hca@linux.ibm.com>
References: <20261206182850.1758673-1-hca@linux.ibm.com>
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
In-Reply-To: <20261206182850.1758673-1-hca@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: dL-1PrWsjgBnL3IqhdnP9vTVeLclfGKt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXxE7T6nA4/0IZ
 5mhKt/2edO1mboyHx/nyS485hRUYuivITB0UV4oH8JOjVkrTbJ9LVKiC1q3PLXAi7ziXKONF2H4
 RW6McyibFzyeQYBn6Px5mMiQTuHmr18D0/YjIJo1tJUd2wPMMibfFTDgYnL6WFj6dXMIMMA18t6
 Qc1XVGDlhrPdQpVzqZd8KWefsfOA9/Mks3Lvc+hIW8HEURfb2b9UJMcz5ySFaaJ884FXy3vs/Od
 44TC1TOv78I8oXrJstjgDsti0VbBILrJALjGOCAd212WtlR1FC5xR9rRhMtTC9QH79/oRusPB3H
 S309ndx2V+Q4cfn51fvpROLNCGKHqs0dWEDFy9X+hS+ls4BYnKZ+9YWiM78zyU6APqgHcyq5x9p
 1/ERm2v6aPD1+3cTGfCbSV5gHduvJ4jF4xnGGrPohz47CmbvFwcv7cxNEBtOj2t4hs5M4yioTuW
 N1EWJDMnPLWg21f4XLw==
X-Proofpoint-ORIG-GUID: dL-1PrWsjgBnL3IqhdnP9vTVeLclfGKt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXxA11xykeonik
 C1SYDAG4lUt/dxsHTqOmCT6RKSytGbUlBZe2Z/t0cYRcenOvJxNU7yRlhQtyjxOrppHOJ+G8qJW
 co2fsCLI8MtjOWQJzlZ49NGyvZItFRg=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b169149 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=Evaab7Txa7Hu1jiCrlgA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031

On Sun, Dec 06, 2026 at 07:28:30PM +0100, Heiko Carstens wrote:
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
...
> 
> Heiko Carstens (20):
>   s390/module: Skip ftrace trampolines allocation for empty section
>   s390/vmem: Check return value of split_pud_page() in modify_pud_table()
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
>  arch/s390/include/asm/set_memory.h            |   4 -
>  arch/s390/include/asm/vmalloc.h               |  16 +
>  arch/s390/kernel/kprobes.c                    |  16 -
>  arch/s390/kernel/module.c                     |  13 +-
>  arch/s390/mm/dump_pagetables.c                |  17 +-
>  arch/s390/mm/init.c                           |  45 +++
>  arch/s390/mm/pageattr.c                       | 350 +++++++++++++-----
>  arch/s390/mm/pgalloc.c                        |   7 +-
>  arch/s390/mm/pgtable.c                        |  81 ++++
>  arch/s390/mm/vmem.c                           |  84 +++--
>  15 files changed, 518 insertions(+), 166 deletions(-)

FWIW, I'm going to address a couple of Sashiko findings, even though mostly
cosmetics, and send a new version.

E.g. checking the return value of split_pud_page() in modify_pud_table() seems
to be project on its own, and I do not consider this really important given
that this is a < PAGE_COSTLY_ORDER GFP_KERNEL allocation. Similarly I'm not
going to address the KMSAN finding with this series; that's independent.
