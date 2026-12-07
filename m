Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667672;
	b=gGB0kr4qhK2mVnZDh+9Vu7SStz791Grx9waxhxpMqZUEr4zLO1T42QVVcy5iK/26qvO9
	 23+PwPxorZ/5mqMSFUXoBdGQRS8iaBmnnawYxRRMKuHxpW2ZJ7HZ5drV2yLnOsa6zV7Y7
	 UrTM5O1681TJWil7CVREL3MbFk3c0MCBnt1rf6kfpuuEpIRtWBpcWEG+Ggn9KTmCOKr5c
	 5a9hN/7gFw/26JYHjvAwKRZXI/ECx8PkayCYJEoAcEqX2aGevUPFvsIfhcYu76tz+pCsa
	 N/T3CLYWCslNCm/T2rHqSqfkwYfLQXA/8orxSVBrkvit2RH3FTAnt0QoashfvDX0Mvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ug10a4XHxzzj53TIjbS5RM79NayXiZ3JSytacTE12WU=;
	b=zGzTW4Hx4FwZzRTGQCJWgqbwDVlKo512vT+wEob1/5ukxV0DPy38mX0TNxngknO/JDOg
	 N5WQ2IXnoAJM8qINrzC2gcVZ59EpzWoj5Q+sTh6eJFCt73b+XO9GvEyUPHaefxyq7vlhZ
	 ns54U30KJFWFoRX+GeRoLAqzO0a7ATndwy4mT0V2OBS6t8zFvLAIjXErGmUQPtq6CRBvk
	 KX4nqSUlCdWbpstlCdC3sYmEJhdiCNP+IKDWuCIGVoFopwuyr4zk5tL/wTo/rk4IUjIDo
	 PnWC3XxNK5MwKQCwgfOj81z9dk4knkWw6/w4dYIjE/4TN/7zZa3QwA8csgnMLXdc5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=btUi4Gdv;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A04606A31D;
	Mon,  7 Dec 2026 18:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=btUi4Gdv
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUmeQ1381564;
	Mon, 7 Dec 2026 18:21:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=Ug10a4XHxzzj53TIjbS5RM79NayXiZ
	3JSytacTE12WU=; b=btUi4GdvxV1noFoZ6pVKRHxAHC8ukQ+mUpCXE+WROoQMxM
	eNIUQAxO0mS8qCxnXmObQO0DwDanMK1zFZAvmT7W32VUP5CdJJOCoAIA5drg5gmY
	oetpg2ex8bTBYGMundjAbK6EX9kKrMqtem0AqZJxcdG+pxepbalClc/Bvg4/0Ljs
	/moBZk/3vFctPd8fKer+4K1AU2XpF4K3Ae4ayEiZSa8He093PzhAoxVHNpjSatv6
	i4hjM/oyVKggdhh668LBhFFcyOgT1+9YKX6U1fDDIw8NzCSBc2Ja1vmqvcQoLPra
	7gfooenBh7xvHKW0aQW+eCojK3wjwJr5HDCl/WNw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7fcw4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 18:21:06 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYM9M3880300;
	Mon, 7 Dec 2026 18:21:06 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh6etn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 18:21:06 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7IL4wZ51511726
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 18:21:04 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AF1B358058;
	Mon,  7 Dec 2026 18:21:04 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8CF6758064;
	Mon,  7 Dec 2026 18:21:03 +0000 (GMT)
Received: from osiris (unknown [9.111.68.44])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 18:21:03 +0000 (GMT)
Date: Mon, 7 Dec 2026 19:21:01 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-s390@vger.kernel.org, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH v3 07/19] s390/vmem: Use generic page table allocators
 for vmem page tables
Message-ID: <20261207182101.40922A2c-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-8-hca@linux.ibm.com>
 <sashiko-outbox-254692@kernel.org>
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
In-Reply-To: <sashiko-outbox-254692@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX18itNWfUYFqa
 N+0L49UMUQLSAz7nbgFcn5yaVeqXuFzNnEkAVbftQq1AL4RK5LCnDMzO8oaZTjhaV1DpsfO8cX2
 xtGk1N2xAakfBwOv+EkjwonL69fhMFLk81hCoivyZiSO31J+S1QR5gYVlwMV2Zl8IakrOOVjyQ4
 NASXKftO+3wJb2+VXulPaZ986K5fhdzHGOTnb+QAAHwz/IoNZSciz9me+jwy+0ZOyuQLk+696Ja
 Rlel+PosaBV6om2W1qeGJavqqZW3n4FgwPZO9bindhn+e06I+zi3zu7pKQ13+2GX+ZN+GYdQXed
 gBucyh0xljhEsvVNGx8bevR52MaF5Tm4y/VI5Y5XCMv0h3wSaEzwOm2X7U1ugIKnIJjVgSgTxHB
 gtSJOko7K8vlZt3BNcGuoTOVo8wILNVyQeSvO8LiPE+2OR3jc7kY7J5Nh6Jn1kqfsRCrWPbwquA
 rL6+BRR9xFnRaCJaLMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX45bNfp7lncuX
 4lCE6wrR48958USXfwhQLjH3RnNVYD4hgDVr5vWm+w7rYLaLADuJco2qMQ8snwu5BdpeT49srHu
 grra/apRv+eqnviFTKggjhpwgP+29p4=
X-Proofpoint-GUID: oz9n0aZm0OZiUM8BjFY9DvL8PjaozwFD
X-Proofpoint-ORIG-GUID: oz9n0aZm0OZiUM8BjFY9DvL8PjaozwFD
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16f912 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=I4UFGluLKODFdCTbyhQA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

On Mon, Dec 07, 2026 at 06:06:35PM +0000, sashiko-bot@kernel.org wrote:
> commit 9d4c28bd9a83c90d1b8fbace2064bb76f53f138a
> Author: Heiko Carstens <hca@linux.ibm.com>
> 
> s390/vmem: Use generic page table allocators for vmem page tables
> 
> This commit switches vmem_crst_alloc() to use generic pXd_alloc_one()
> allocators once slab is available, updates crst_table_free() and
> vmem_pte_free() to handle both memblock and generic allocations, adds
> vmem_crst_free(), and makes vmem_pte_free() globally visible.

...

> > diff --git a/arch/s390/include/asm/set_memory.h b/arch/s390/include/asm/set_memory.h
> > index b453dd2d6a8ec..76323fe0851f1 100644
> > --- a/arch/s390/include/asm/set_memory.h
> > +++ b/arch/s390/include/asm/set_memory.h
> > @@ -2,6 +2,10 @@
> >  #ifndef _ASMS390_SET_MEMORY_H
> >  #define _ASMS390_SET_MEMORY_H
> >  
> > +#include <linux/types.h>
> > +#include <linux/bits.h>
> > +#include <vdso/page.h>
> > +
> >  enum {
> >  	_SET_MEMORY_RO_BIT,
> >  	_SET_MEMORY_RW_BIT,
> > @@ -56,6 +60,8 @@ __SET_MEMORY_FUNC(set_memory_rox, SET_MEMORY_RO | SET_MEMORY_X)
> >  __SET_MEMORY_FUNC(set_memory_rwnx, SET_MEMORY_RW | SET_MEMORY_NX)
> >  __SET_MEMORY_FUNC(set_memory_4k, SET_MEMORY_4K)
> >  
> > +struct page;
> > +
> >  int set_direct_map_invalid_noflush(struct page *page, unsigned int nr);
> >  int set_direct_map_default_noflush(struct page *page, unsigned int nr);
> >  bool kernel_page_present(struct page *page);
> > diff --git a/arch/s390/mm/dump_pagetables.c b/arch/s390/mm/dump_pagetables.c
> > index 21eb1243c9d20..3643a8cac284e 100644
> > --- a/arch/s390/mm/dump_pagetables.c
> > +++ b/arch/s390/mm/dump_pagetables.c
> > @@ -1,7 +1,6 @@
> >  // SPDX-License-Identifier: GPL-2.0
> >  
> >  #include <linux/cpufeature.h>
> > -#include <linux/set_memory.h>
> >  #include <linux/ptdump.h>
> >  #include <linux/seq_file.h>
> >  #include <linux/debugfs.h>
> 
> [Severity: Low]
> Do these changes to arch/s390/include/asm/set_memory.h and
> arch/s390/mm/dump_pagetables.c belong in commit "s390/mm: Serialize kernel
> page table changes with init_mm mmap lock" instead?

Yeah.. clever me folded this into the wrong commit. But I won't post a new
version just for this. Can be fixed when applying, or with the next version if
any (or leave it as it is, since it is a minor nit, that has zero effect on
the end result).
