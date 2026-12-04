Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387510;
	b=ydxp64c/O6mvySmDQ4fV/0G3KWOBT1tlQky4vZR7q1lRm88L40TY4cKnBSGvZrDSiXsw
	 NHz9n4hLqP6utNNCb5gOB1TGzoiFVJ9iK4eKcydNBWdR8i5Y2S8jvMITT+2cic+Gz6nir
	 wi+r/5eQwcrbr5kzNziDgcgjJNSYMha3+u2hqnOoQFXxBFa8b1O6dK1R0dk+T6rUGAn3e
	 nIvN/r27y0uKoMMg8EmdM4hNro5chcdwlDT7FEvlo3tZvIIq2lTkMQ8bJpTAHaKAx6Hbb
	 3Ovsef/xpP0RG7+cTfbIPYSaaHPtEMFFFABqzdYqZjJQKNjq1Q+1yB+v9ZVZz57gNOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Py83fvlaykgSbj2+Xcd2EPEbxF6LHh4WeUt89xHDlrY=;
	b=Koq/gkLdi2C0Dl1RwNpXJ4uIClzzmoDPXAh156zycVR1+z8oXQj4lqzMQ8jfQyl2mjOH
	 xA7ipAKocopq9r/Ox7fSNwOJYWY/+f1PAFYMhIGtXKpTmeBeqPB+gs+Hv427qvV4ybgx4
	 +e4iSzQ10akcteQMDBGfN5OUXjgcoailYBRvhGuhAvxBeiWLnQkqCgxrksIxAAGy88dYP
	 NjEEvMQIWvWdbRWbhDrw5StJxc+HUcBnalgD8g6B0XDQwGkQIc36shBsXUKw6c2xu/th8
	 /fM8aoi7IFpTMQZobBvijc1zjWx5CMsuZDLOF9kq1QPpAiEmLbRSM1QrAHkCUppobrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W2+mtp6W;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F51E606A322;
	Fri,  4 Dec 2026 12:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F51E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=W2+mtp6W
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYobr1973938;
	Fri, 4 Dec 2026 12:31:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=Py83fvlaykgSbj2+Xcd2EPEbxF6LHh
	4WeUt89xHDlrY=; b=W2+mtp6WCTK29/9v2yILFN3m+o62BWi+hRGpsCpFOftAkX
	pJVVZgZWpUi+cxoBZL9/fx1pXUf9Z72uDV3cbaSnn+gVgMJP6D9q2SCDg4PwRUE+
	sv9I9uneqGDZC8d71qiWxS6+P8bAPOBRoKloOI7gq0df4xBFSMOc3aq5rI5jd6Qm
	KNiF++xvGQry0aik/8mH//rbYIrIBFEM/baihOCQoyFeQf7dxwxjL8AdrH5t7koO
	lmzqFftv+JDkSH92/0SrWY4Qq5TjSJaybDXNsD4sdWMEDR0DF+sJI/iFaSQubC4N
	zXsGHr05HdRciMxk4eMbr8Tp3fkQAk2QlI36m/uw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghhg64-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:31:21 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJa3m3436444;
	Fri, 4 Dec 2026 12:31:20 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa5v66-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:31:20 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CVFGL47710578
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:31:16 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DECA520043;
	Fri,  4 Dec 2026 12:31:15 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8B5F520040;
	Fri,  4 Dec 2026 12:31:15 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 12:31:15 +0000 (GMT)
Date: Fri, 4 Dec 2026 13:31:14 +0100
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
Subject: Re: [PATCH v2 5/9] s390/mm: always clear _SEGMENT_ENTRY_READ in
 pmdp_invalidate()
Message-ID: <b62a9090-a334-46ef-9c85-ca461fe98535-agordeev@linux.ibm.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-5-3d4c746e8839@nvidia.com>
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
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-5-3d4c746e8839@nvidia.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: vTWOGHJNVyib4U3sIGlNLgnjcyNX8s3-
X-Proofpoint-GUID: 9vCKGi9k2IfNPtVFqTX6tVvBjdzwtg-z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX7vYhRNWuRz2f
 Gai0rESYpNuJeYPf1GdscuPMEqxSnG1qrZe19AhTgjZlvxDv9CtxTwXMe1NQwa9JBOm6QDXC4mx
 h+EGbtrtkR1hBLSqeEyxToJwjzp5Qz+AempLTF7wWNWr25laPN07dYtRceOhGtccXtKLyq8gZMq
 Dj+fRK4J6ZrAwduS5sojQYUWHlumbL5ajtIcpVo8ureyqOffuYDbVID3EEXmVg+CQmUHgGE3GUp
 9cUGIEgoUfGPd1a1XMJMDGp/gMbzS5kTucWpbjZL7tMzahkESaVvLo2RRu10mzVRmNj94b2Shgy
 ecBHWt4L0sEB/7fb6lfQ5+PzUGP7kIE6oaiED3GWXfKWHsU3A5nQVsQ2lhzTIDbFtAKFIxYELtv
 /sDPLJoCNwomudSeuvVyH0g3BR1saYXEHmAyIjDafaNaDPKgrupfF91UzQgiBWna5xI1bhU+jW6
 wHLZRCZl/PEQPDtZrHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfXxJNNaglx7Eci
 QhKsKvGhZs8+LhjUOEgMYg6Aps4iqJf/X9p8cbEBeFPanpTWhyTRzrHirohqUzVDIhtxgsOaV8C
 hR2gHuRTFmMcLSEZKV3QB1YQ84Q1VDM=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b12b299 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=Ikd4Dj_1AAAA:8 a=20KFwNOVAAAA:8 a=VwQbUJbxAAAA:8 a=lPEmKpTIdCjOw--0eMcA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040048

On Thu, Dec 03, 2026 at 11:17:53PM -0500, Zi Yan wrote:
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
> With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears
> _SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fast
> does not follow it. Do that unconditionally. As noted in commit
> 7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"),
> an invalidated PMD that is pmd_protnone() is fine for the remaining
> pmd_protnone() users, which run under the page table lock or are
> lockless walkers that should not follow it anyway.
> 
> To: Alexander Gordeev <agordeev@linux.ibm.com>
> To: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> To: Heiko Carstens <hca@linux.ibm.com>
> To: Vasily Gorbik <gor@linux.ibm.com>
> Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
> Cc: Sven Schnelle <svens@linux.ibm.com>
> Cc: Jason Gunthorpe <jgg@nvidia.com>
> Cc: John Hubbard <jhubbard@nvidia.com>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: linux-s390@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Reviewed-by: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> ---
>  arch/s390/include/asm/pgtable.h | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
> index 2d5c2ab06de98..fe1ba746203ab 100644
> --- a/arch/s390/include/asm/pgtable.h
> +++ b/arch/s390/include/asm/pgtable.h
> @@ -1781,10 +1781,14 @@ static inline pmd_t pmdp_invalidate(struct vm_area_struct *vma,
>  	pmd_t pmd = *pmdp;
>  
>  	VM_WARN_ON_ONCE(!pmd_present(pmd));
> +	/*
> +	 * _SEGMENT_ENTRY_INVALID alone also marks an old (not young) entry,
> +	 * which lockless walkers like GUP-fast may follow. Clear
> +	 * _SEGMENT_ENTRY_READ too, so the invalidated entry is pmd_protnone()
> +	 * and is not followed, and page table check does not count it.
> +	 */
>  	pmd = set_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_INVALID));
> -#ifdef CONFIG_PAGE_TABLE_CHECK
>  	pmd = clear_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_READ));
> -#endif
>  	page_table_check_pmd_set(vma->vm_mm, addr, pmdp, pmd);
>  	pmd = pmdp_xchg_direct(vma->vm_mm, addr, pmdp, pmd);
>  	return pmd;

Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
