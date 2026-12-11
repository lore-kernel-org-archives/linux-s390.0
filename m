Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994757;
	b=UuDMRInXHuxc8KS7X/h0ow0MfVpCOiq9Ipgi0NquyfiQN7yXH3D+adlKVnG9/9Ng57E/
	 mPPSSM0YgPxzSBxEqq9V3ccIYSJbkZTfA3OtSXl4yR0aKrA8VhSQ4cv2Ht52mS6M17DjJ
	 972UyC/d1aSydDOIJVC9C6sv4GCcdcCAttQngt7C8AyPW+xjdvzqL0fiASwCw2Au6iodT
	 iKXOK73XAguZYneCdAxRxJvR+jqIdR2ZF0EsnjoSzCDxgO7odQ6YyuqNF8zpqkEuHGrnp
	 S9Q4NmjJ3Yn69U/We72/25swPqyJXcdCLhreAS2jRUjC6dd5jK0GFutCxVrscYHGV+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B/gR5fLC+4FYJaGdil6CKho/NiQREbzuNL8MzNqgnIM=;
	b=sCO8dwq5/fQUmMx4zE8DT5sF8tmx7Z3Wt12AnF97pns5pxFqTDkOixmZCW4CFmxNMUF4
	 ULlxazeoPWwCg5GTAyZy7BKR6/bym21MWJEoVCV5q73zbXAFZPSBOdcBw5nWmIoh8ynqs
	 cmq9LCSRlmYAK1c2QLW0Bhot5x4ye3jWZqBnnbn5uJ+vz6Xw/zgObGq2m+6MiQJAZk3O+
	 egviyjDTaal/NC3AxQiYiHjVMiZylM1MKiB98n+etJzegICN3MRh7M9vlGgVl/tL7uezi
	 kwgGKcEYlv+gYmhacsLTLa/RmjHMdHa4VmJuv1BmLPpllC+m3YCm4lXEdDNKxPVCjcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mLr7vS+D;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6809F606A338;
	Fri, 11 Dec 2026 13:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6809F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mLr7vS+D
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90CBv925658;
	Fri, 11 Dec 2026 13:11:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=B/gR5fLC+4FYJaGdil6CKho/NiQREb
	zuNL8MzNqgnIM=; b=mLr7vS+DL1kvQGH1MLOtwL1oO/9llvr1d9FfFBXZu73t0i
	vl0ZSzQESV5jJ48hxm1qmiuSR5t7/MUV8LlJMWMT5lqwMzr7w7cVwLz3QxTkSiNc
	KWGtkBss+6Ldr5wUsg+cRajPzIENwva90jk2XHrJAeFN884+pN+l6z+SraDWXehw
	aUpE3XiBWoL1iRtQoQrb6yzyKjSSL/ycFdLq+zl2jYaH7x5rwvUEW+NpMf/7VA+D
	KnzZAjgBgMH0G7iSkIu2tNr2bza9FDygjLWzeEaHshAwYdiBlyJTo2yYai1C2vnu
	/9IHzzOTVdTRtaVWhACnkjJJ065StbNg433oURFQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4f4k6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 13:11:07 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nY7E147300;
	Fri, 11 Dec 2026 13:11:06 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxndvg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 13:11:06 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBDB5ME18678482
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 13:11:05 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 53B0658057;
	Fri, 11 Dec 2026 13:11:05 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8419C58062;
	Fri, 11 Dec 2026 13:10:59 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri, 11 Dec 2026 13:10:59 +0000 (GMT)
Date: Fri, 11 Dec 2026 14:10:57 +0100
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
Subject: Re: [PATCH v3 05/10] s390/mm: always clear _SEGMENT_ENTRY_READ in
 pmdp_invalidate()
Message-ID: <2f6b4d86-7ae8-49f4-92b8-350e8b5a144e-agordeev@linux.ibm.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
 <20261207-anon_vma_uaf_fix-v3-5-1f2bc85c5583@nvidia.com>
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
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-5-1f2bc85c5583@nvidia.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX/X0kIP4VkiX1
 GiSG6wBm9SRd6L7ReWrPfYtR9trBnAGFDCWdWeGmxRTTBSFawZzlIcodyWHGPckuu2UT7bAUa6N
 Jnm9UeYcgESAqE73R85SHudx9Z9itW9A4tVfnIfnAorbhSUAVb0bTw7ywpkYAwJGzyZWSeweS9B
 ZspbM8Ls7sH+o5496hmCsXbVlgKy+f4wmGrzAz0ATyxRlJDuwVWRVF2lHa6oikQiabQoXtHToyZ
 QC1/WJXVe/nz1eu3+v/Rw6xC3Lj0YZZZS1xEHd/tAWaC03JqTNG9WsCGfShizgaKUBQvce5/ITw
 na2lFITHAjzgw3M8C0HaJA9OTDaWkr5Wbc60bA7O53WbCvPgTOygcdvP2XH7e+l540ZDKe48++d
 Nq2oJijwy2/l1Pd4ZaD6uf291mQ4nLyhc1+U334aC0BD7ybPfMmp5HJCVzMvP9S22rG0urYSZqn
 p3i/ypkLDMn25RE2Acg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXyRQ/+rMYhSOA
 tYTo4Nm5DUQ6eLfNPN/IVkDU2PbHnPMs9WTphY4OSt64AkjLVFYfFxq9zfArrD1eCmbzDZhrH4O
 RaY8fWzZarBiL7nbqbDMIja8X3yoH+I=
X-Proofpoint-GUID: V-g1aAOWwOy21T5ihSA2AKgRAvO1QDb5
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1bf66b cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=Ikd4Dj_1AAAA:8 a=20KFwNOVAAAA:8 a=VwQbUJbxAAAA:8 a=lPEmKpTIdCjOw--0eMcA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: gzIukcAguuKqeoX4eIiVUqoJKfl7N33G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On Mon, Dec 07, 2026 at 04:38:06PM -0500, Zi Yan wrote:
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
> Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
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

As the whole series is not making it into 7.4, I pick this one for s390.

Applied, thank you!
