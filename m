Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017339;
	b=cklbzmBQkmowcVi7eT9bF5ridlfYR3DJdqXaZdBTylK51h5s/2xqu2l628dobvph44e8
	 wZ85OvD+iKxXZdOtTqLa6GXqG9nfjXxRvyYlUJKy9m8RLV2Cmizt/FZyH5k8DWxDJkOes
	 XmvbDMBecEIIbRpBXsvJ//01VNve7PCMXW4ekRtJmF4scTmvC2IHppe9md1mMcrmxssXZ
	 tMn83MhpQowXgisBIE/LVpQja/rM9gIO/Vl3jLDGEnjSQiByaDnGlS27T1JfCAocgY5yw
	 wAwIOeuZlQAea9UBbtO60/T7b8qY7l9NGjl3LD1atFhDHxyfc35BqB7FaomQIgNfudw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r9iMb1R5Qy6PgNYtCbCmD5IYXz6yXYxguAvIjxF6GeQ=;
	b=4OrRCAhp/pT5QkcD2ZMF9AW4XQN17gF8ue4V4KbEHDpd0MOth3ZX4Y9DCzL3gF6s7jjo
	 JfjpdN0nhcEOiEhHSHE+WDalAQPLrqMxETi+ySszBjgEeNXTU3Zc+T6b8HOBJcA89Pnfn
	 DFE7j9H5/ugm0Nq8RKiqnODKEas/a3HuJtYIn2RdFjws8RAPG/hTAKna5/YeZpyaJR9/r
	 IQ1qKE+hzcdtqfnE+NlViO5LrnLGB9VB9FqAM1IS0/tV5N4VNqV7yr6uUJlIK3qhSrsaK
	 dc09Ga3r3HMrTuMqPtBdSa3mYlD8YW1pGjk7bAtbPNGI2lQqWDAxBxIK6s2Tu/8n4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="Yg/UqGfN";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23223606A325;
	Fri, 11 Dec 2026 19:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23223606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Yg/UqGfN
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0FrJ1933747;
	Fri, 11 Dec 2026 19:28:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=r9iMb1R5Qy6PgNYtCbCmD5IYXz6yXY
	xguAvIjxF6GeQ=; b=Yg/UqGfNc33Ne4ae6FwFY9EuMOwDKGKTQqk/ryr7Fepm6U
	wG5ZkQX4vYaUJAqLWOc9Jj85cI7FQEjLxRTMROf/EP+DN+5xeR3b5df2LzAG9tII
	R6BKChKsPofnbRNlKHn+CsM6yi/DiSOH9bknYHGwss6dpW2PCrGapEGAMePhN1N2
	eXSIz+l2eiElHkYs0MUzFD4Rxt6WQbxDwQg/zuBQmZpxGexjyKlNdV51A5aWII57
	VsHiU2mGWHGJ0iLbUWi5vkd1nzhrIzL20b4GEgAX5kAJQsGKlUnWAVZJrWVxva0O
	ncEQd1RS0Q3FfXVisJWiXRi/OAODjnR5LBOF9eCg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qvyt2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 19:28:54 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4I8m1902479;
	Fri, 11 Dec 2026 19:28:53 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxv08rs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 19:28:53 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBJRxX721430976
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 19:27:59 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 97D4458054;
	Fri, 11 Dec 2026 19:28:52 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E19ED5805A;
	Fri, 11 Dec 2026 19:28:50 +0000 (GMT)
Received: from osiris (unknown [9.111.53.232])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Fri, 11 Dec 2026 19:28:50 +0000 (GMT)
Date: Fri, 11 Dec 2026 20:28:48 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH v3 17/19] s390/execmem: Add EXECMEM_KPROBES range
Message-ID: <20261211192848.17564Ac0-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-18-hca@linux.ibm.com>
 <179692144863.4191794.1669971877083894381.b4-review@b4>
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
In-Reply-To: <179692144863.4191794.1669971877083894381.b4-review@b4>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: W00p5vLdLekvLxWY_3FMqCBOCEjg8WNm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX0b5cEzcvEed4
 rUwS6iHnUuTfnug4LHKqC5yM7rOiadeZJNXbZxu1svlKnYfvfUngHJvmAKBp7ccMOq3N/2Yz/ny
 nj0L0kTLwb22VSa5pvA6wH3fguI3G7BxhLssx/qL+aQz6LdqzETRjFhR2jOQj8IkIYaFvG6giKt
 sISu1RShuzUKi4qNTV5U8UaHey6tyi0GzcXtGjVWs4DvCvUDnefuUXZ4IUz/DpXQKUkQLtGwZCx
 qtp7Mh2EZxtn1tvoXkbJNec2my//8le6HaxdsBty+3MM9iUlh6SUhf0Ii24BVw0s1b+19/14Ihc
 sal7I0GYKPTcRyPQJbXf1hyzGGXW5SIbM9OfwHUIJnofWnv2CJnhG9Dhho3D9+I/KFHrweSuNSN
 3ewkVwRRQVM5Ec9SnAZdVJL/HPl8Q7rHHjQ/ZM7TGPV8NXmS2wSErPX3vemji329BR7cFClRGrK
 ha/c3T6xawLnIZ/1ONA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NSBTYWx0ZWRfX+d/P5jHsaYF2
 lqSdRG5stRAQ3mGhE3M8yAPUTXJvON9qxNhhlQpPSsm5ZJlzj3W9YQT+/rJLVPEGrbfru0pYweH
 k8wT9GffLxEUkBCZClWiOLanZZ3W4Jo=
X-Proofpoint-GUID: W00p5vLdLekvLxWY_3FMqCBOCEjg8WNm
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1c4ef6 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=emnlQE_A-X6lJ3RsaYsA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110075

On Thu, Dec 10, 2026 at 06:50:48PM +0200, Mike Rapoport wrote:
> Hi Heiko,
> 
> > Add an EXECMEM_KPROBES range with PAGE_KERNEL_ROX protection, so that
> > execmem_alloc(EXECMEM_KPROBES, ...) returns ROX memory. This makes the
> > s390 specific alloc_insn_page(), which calls set_memory_rox(),
> > obsolete. Remove it in favor of the generic implementation.
> > 
> > All supported machines support EDAT1. For hypervisors which do not
> > pass through EDAT1, EXECMEM_ROX_CACHE is disabled, and the direct-map
> > alias is left writable for the sake of simplicity.
> > 
> > This needs to be addressed probably in common code execmem.
> 
> I'm not sure I follow what exactly needs to be addressed in the common
> code.
...
> > -void *alloc_insn_page(void)
> > -{
> > -	void *page;
> > -
> > -	page = execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE);
> > -	if (!page)
> > -		return NULL;
> > -	if (set_memory_rox((unsigned long)page, 1)) {
> > -		execmem_free(page);
> > -		return NULL;
> > -	}
> > -	return page;
> > -}
...
> > +			[EXECMEM_KPROBES] = {
> > +				.pgprot	= PAGE_KERNEL_ROX,

The "problem" is that with EXECMEM_ROX_CACHE disabled, a call to
execmem_alloc(EXECMEM_KPROBES, ...) does not result in an implicit
set_memory_rox() call in execmem core code.

That set_memory_rox() call would change the direct map alias as a side
effect. Now the alias stays writable and non-executable. With
set_memory_rox() the alias would be read-only and non-executable.

Reason is that execmem_alloc() calls execmem_vmalloc() and then
__vmalloc_node_range(), which creates the PTEs with the requested pgprot.
But there is no set_memory_rox() call, so the direct map stays unchanged.

With EXECMEM_ROX_CACHE enabled however there is such a call in
execmem_vmalloc_rox(), which makes the alias read-only.

Just trying to say that there is an additional non-obvious change with this
patch, which I think should/could be addressed in commmon code. It probably
doesn't matter at all for s390, since all machines / hypervisors support
large mappings, and therefore EXECMEM_ROX_CACHE is enabled.

Hope that makes sense (and wasn't obvious anyway).

> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Thank you for taking the time to look at this series!
