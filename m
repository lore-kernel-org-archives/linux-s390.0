Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116843;
	b=WcoxRvZGpuXn24wz2LDwMaPqRs/3oqp0ibRNjIpISKRr/oeL19aDUGwtWrcLNzLOAxGC
	 E/WdJQlHt6pXs9PfnegcHLhFW3S4rVZHX1JlpJhUcA+iJZOY7ucGlzRnG4HHmVUPsoWlL
	 QhKzGVYZ2ZazJzjjZW7xlLS0B21PVLMgNhJ4+x0rdhg2R+skV0/AU3hocr65SdXogCU+e
	 hLkMh0w3vCRVuB+ZZ3beb0ovs9+yTXdz5W6UUG3cpiOsImC+rtoshLQjvod84LK6hltsm
	 TbvEbonnqDWkSPs1zcLDDQBpv8In9nXVSchMYNQeK0tZ58wqtGGf/wBTOepG8W77Zsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=C1j0F4aqsR9gfThYDFmiy8P7I7+mw1wIQKiovIhX7a8=;
	b=hd6MrVP+rE+Asue4Udrw2al08ko0dMSsFE5/5T5x0zl9s60rgndOhFbAWr/5TuJGDvx6
	 IuqVr6k91RRxmmch1wUeLP4+rQ2RZPXqQAAW6wLIy8ojSkYmVxc+FjfN7VFUn2hQYyda/
	 emxozWjuGiL2DXzcTqGeOs13KJqEkI2RWmcVfrMxZGJyF6zmvBrDyrHrRI5ln22e3WZvF
	 JzZyh9WBoIp9ElEn2DntpI8c3upVAwndrxBIBkQ1vL76Pdw+CgBBoU8r54Cc1qg0Cd5eT
	 J8rgYFJ1x5klveSP1YjUkXu8OB7R+/Y8CyPxfCaXOVRuoiG1h2EejT+y1yvNAbqNJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O7WfWn5G;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DC6606A31A;
	Tue,  1 Dec 2026 09:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O7WfWn5G
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12ZpAR645844;
	Tue, 1 Dec 2026 09:20:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=C1j0F4aqsR9gfThYDFmiy8P7I7+mw1
	wIQKiovIhX7a8=; b=O7WfWn5Gm/1KfbOwHTGTGLpXpPIUyL5UUoxODkyUvWToAz
	/SwgW4/IT1mJo5zfPbHyGAoGYLPQ8ktWF+4tHypLDgQxoTI89H2sHaDuwGjW1SiP
	/IIXw5LzCSEVca9YD4us1M+EQxyAkqGXUOwo7i/hkPMaH5MIjkB8GmTQDMhf7sOH
	62Uyp6JzlcUo/JppnXG9IURM6R3y4qjtOFAt7m00pamk3BjvcAN2sxp0/b7DZNBK
	B8Ivblb9X0nHn76/v9BZ0IqjwFyuErbqP5RAWv6D8i8va2lUv0jzBLMqf83nUSPU
	580tUYE17Ydupx45JC8Q086sRVqzVdKOXNa/l1Eg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5uxgv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 09:20:09 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17cafu822083;
	Tue, 1 Dec 2026 09:20:09 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j899s8qxt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 09:20:08 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B19K5l348038250
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 09:20:05 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4506420043;
	Tue,  1 Dec 2026 09:20:05 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 40C992004B;
	Tue,  1 Dec 2026 09:20:04 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.159.116])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  1 Dec 2026 09:20:04 +0000 (GMT)
Date: Tue, 1 Dec 2026 10:20:02 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
        Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
        Kyle Zeng <kylebot@openai.com>,
        Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
        linux-s390@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH for 7.4-rc2+ 4/7] s390/mm: always clear
 _SEGMENT_ENTRY_READ in pmdp_invalidate()
Message-ID: <ecaafbe5-f02f-4dba-8200-c66c26e5710c-agordeev@linux.ibm.com>
References: <20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com>
 <20261015-anon_vma_uaf_fix-v1-4-7b977303b42b@nvidia.com>
 <0dcaca2f-7669-4b20-9204-68ed13d77ffb-agordeev@linux.ibm.com>
 <6EB52D7C-F253-4698-9A4C-B649E87AC603@nvidia.com>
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
In-Reply-To: <6EB52D7C-F253-4698-9A4C-B649E87AC603@nvidia.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: W0YXVIVNT5NmzrHKwrxwWXMpLYFRjkIi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX0xW1j+R73feU
 kvfSfI3vQEfXDVeEgRVuYXMYV2UCMCXB4ipzN9nSt9jKUDV2aQM7ZhGbWjpcm48swcRfZERJ/Wt
 K1mKIpTXADitQ8kx+lSqT2byZw+fkcI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfXwIql/38/U56P
 DvQaVTo72aG7ZX0sDnjayzEs9smGDJ0N80QHrXr9XKn2d65a3DgiJOt12KnOH5vJdBO+yOBrkFW
 iBqnWV6k8w1UdPlkCvXxrYPpJka00hhNr8cJ+QKiZ+mDb2wqwKXN2uZUVExLbzGN2qDAtX/HI0x
 frxdBx8+rABUhEhKeCZkvB0jl1bX3D+P4FXqoScNkmBmARCMQ2qzQi547rW9mj3qoZ3zlo8G/KB
 1YgeEnxgNGEY5lDx+fnu+YX8O0tXG8LyGuRTrKs0XFETGJH327i+rwqwmEe6u9mf43bRbOuU9zi
 EGEeu34cRnTE2g/qbpDq7u434GySdzGy1Yo5jxuL8NkIwoein4NaX7ZBasoXNbzLcnVGTVG/BLI
 jiVkEn7tCVND48Z7QWhBPbdx/5gX2WBAGkWB+IANt75ZJSV1KuJ5mufd4gX5YZJn1vEEUHrnGtm
 PlQnYYL2l/SO4tQ1cjw==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0e914a cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=Ikd4Dj_1AAAA:8
 a=VnNF1IyMAAAA:8 a=20KFwNOVAAAA:8 a=VwQbUJbxAAAA:8 a=RUFbmduM1cyUVCy_E9UA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: JEWsPg6tbrx_6V3SlJ-wy318w54yP5l-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010036

On Mon, Nov 30, 2026 at 11:06:11PM -0500, Zi Yan wrote:
> On 16 Nov 2026, at 3:06, Alexander Gordeev wrote:
> 
> > On Thu, Oct 15, 2026 at 02:13:04PM -0400, Zi Yan wrote:
> >> pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but on s390 that bit
> >> alone also marks an old (not young) PMD, which is still a valid mapping
> >> that GUP-fast follows. Without CONFIG_PAGE_TABLE_CHECK, an invalidated
> >> PMD is therefore not pmd_protnone(), so GUP-fast can grab a reference on
> >> the folio and, as the PMD value doesn't change until the caller
> >> finishes, the recheck after taking the reference passes too.
> >
> > I do not quite get how where pmd_young() (or whatever) participates in
> > the scenarios you described. If you meant something else, then the
> > wording is rather confusing.
> >
> > In my reading it is the notion of pmd_protnone() decisive for GUP, not
> > old/young.
> 
> How about:
> 
> pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but that bit alone does
> not make the entry pmd_protnone(). Also clear the _SEGMENT_ENTRY_READ
> bit to achieve it, so that GUP-fast can no longer grab a reference on the
> folio mapped by the invalidated pmd.
> 
> Code can invalidate a PMD and then based on folio refcount decides
> whether it may drop the mapping. That relies on GUP-fast backing off
> from an invalidated PMD, as it does on x86, arm64, and powerpc.
> For example, lazyfree THP discard is about to use pmdp_invalidate() to
> prevent GUP-fast before dropping a lazyfree folio.
> 
> 
> 
> >
> >> Code that invalidates a PMD and then decides, from the folio refcount,
> >> whether it may drop the mapping relies on GUP-fast backing off from an
> >> invalidated PMD, like it does from a cleared one. x86, arm64 and powerpc
> >> already make GUP-fast reject invalidated PMDs.
> >
> > Why the code change itself looks fine, I would love the commit message
> > to provide bit more details.
> 
> See the second paragraph above.
> 
> >
> >> With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears
> >> _SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fast
> >> does not follow it. Do that unconditionally. As noted in commit
> >> 7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"),
> >> an invalidated PMD that is pmd_protnone() is fine for the remaining
> >> pmd_protnone() users, which run under the page table lock or are
> >> lockless walkers that should not follow it anyway.
> >>
> >> Assisted-by: LLM
> >> Signed-off-by: Zi Yan <ziy@nvidia.com>
> >> To: Alexander Gordeev <agordeev@linux.ibm.com>
> >> To: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> >> To: Heiko Carstens <hca@linux.ibm.com>
> >> To: Vasily Gorbik <gor@linux.ibm.com>
> >> Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
> >> Cc: Sven Schnelle <svens@linux.ibm.com>
> >> Cc: Jason Gunthorpe <jgg@nvidia.com>
> >> Cc: John Hubbard <jhubbard@nvidia.com>
> >> Cc: Peter Xu <peterx@redhat.com>
> >> Cc: linux-s390@vger.kernel.org
> >> Cc: linux-kernel@vger.kernel.org
> >> ---
> >>  arch/s390/include/asm/pgtable.h | 8 ++++++--
> >>  1 file changed, 6 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
> >> index 2d5c2ab06de98..fe1ba746203ab 100644
> >> --- a/arch/s390/include/asm/pgtable.h
> >> +++ b/arch/s390/include/asm/pgtable.h
> >> @@ -1781,10 +1781,14 @@ static inline pmd_t pmdp_invalidate(struct vm_area_struct *vma,
> >>  	pmd_t pmd = *pmdp;
> >>
> >>  	VM_WARN_ON_ONCE(!pmd_present(pmd));
> >> +	/*
> >> +	 * _SEGMENT_ENTRY_INVALID alone also marks an old (not young) entry,
> >> +	 * which lockless walkers like GUP-fast may follow. Clear
> >> +	 * _SEGMENT_ENTRY_READ too, so the invalidated entry is pmd_protnone()
> >> +	 * and is not followed, and page table check does not count it.
> >> +	 */
> >
> > Could you please remove this comment in favour of more descriptive
> > commit message?
> 
> How about putting the comment below right above clear_pmd_bit()?
> If you still does not like it, I can remove it.

No worries, please ignore this request.
I am going to pick this patch for in a couple of days.
I will adjust the commit message.

> Clearing _SEGMENT_ENTRY_READ makes the invalidated entry pmd_protnone(),
> so GUP-fast rejects it.
> >
> >>  	pmd = set_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_INVALID));
> >> -#ifdef CONFIG_PAGE_TABLE_CHECK
> >>  	pmd = clear_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_READ));
> >> -#endif
> >>  	page_table_check_pmd_set(vma->vm_mm, addr, pmdp, pmd);
> >>  	pmd = pmdp_xchg_direct(vma->vm_mm, addr, pmdp, pmd);
> >>  	return pmd;
> >
> > Thanks!

Thank you!

> Best Regards,
> Yan, Zi
