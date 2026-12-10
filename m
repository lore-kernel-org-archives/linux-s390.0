Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906148;
	b=oHthZc6z4rLegiB9EmTXHTf0dBYEDSCClkXPvf/jrNRHYV/x61puH1zyMV5UwXB5IqIj
	 5Kb7ygFbtRANs0K2bqRVSnjzFFnkZ1rLf9nN02zBrqqGSGAijDrm4fRhkkD8YIrAnnIGt
	 tkzXgOQX1744d95yXNecsavHfrF04CvdZMYh5sOaFKtwJEoZrqIp4JHYZGFGrNx7ckydh
	 oDbTYP2aFDC56YgU9/hq8N/XmhthsyDROFE7o17ZxGjd5MytatxgZSRJ0TP4DSTIHqw5p
	 pcqCaelFesTDb3otdZTkc3ftr7zz9xoekrNJZzomfCteFvj/cWoeVI704MHSswhjwYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zzHji6U+3GqnKG6zyomIB3CgrN5JW+8C7qiXfWXGlzg=;
	b=a2R1GeAMNRgr95Zckv3mdnqEsV9Gz5CxdgCKchVA1uxDJL7i1wUeZQ86A8IIorIxpLVu
	 q5r8s2+IGkXlMGRzubNE1CmkQ61EWPd2L9WqBehWsulQygwBpp9ebWVt4vgVkuL603xKH
	 31MLQDJUagPR0hZhcHz/C53vMlroAsDVSVnmOCgDlTXEYTLh5lCRn5LA9VhL6QPpm6Ecz
	 xuKSaiAy5h656NqF6NULLL3Lfijv0lWCUJtawo1FRQ9eeILirRjjeZ0FJfBSK6cixuH8P
	 AkSjhJgCk/vNNpQV4O3weDgqdECCPdYd4sGKZElRxCpr0HIZNPAtqpu2saZfTLrGZJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T1n+tUDl;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEE2606A682
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 12:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEE2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=T1n+tUDl
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NLNPp1844539;
	Thu, 10 Dec 2026 12:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=zzHji6U+3GqnKG6zyomIB3CgrN5JW+
	8C7qiXfWXGlzg=; b=T1n+tUDl4uJuv5l0BoH7t8R+zxtbt4SlUxvJgkWCrxVB8I
	9LdWLWg9OEaIEZrUUoLNHo++tAExCVvRmEn8G56QlPvHsTdoS3y23CFEz5434AJT
	6TsCZJ2tNcr3Ek6vkUc+OME8ArvaDLDaABUbwn/YXn9hUPBG5/J0MotWDeqOhMau
	o1RWQYfpyyow7XHlghlXcbOSUQ4pBINfhHdZ5cUcVZGPNTi+ZR6tlMAgB2e71+/J
	j8ynib8t2d4gnhQvCmc9h6uHowPIhSx5M5eCIqvbR/dDM0KjvLWG+KUgF/kvkFFf
	UKExv5wY8cTqRQn/+w3YS+5hEzTWwjjQKmqWa38w==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9r159t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:34:58 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAC2OIS656057;
	Thu, 10 Dec 2026 12:34:58 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84q31m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:34:58 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BACYuBf5112582
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 12:34:56 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 331055805E;
	Thu, 10 Dec 2026 12:34:56 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EE17A58052;
	Thu, 10 Dec 2026 12:34:52 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 12:34:52 +0000 (GMT)
Date: Thu, 10 Dec 2026 13:34:50 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Luiz Capitulino <luizcap@redhat.com>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH 3/3] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Message-ID: <20261210123450.101196A45-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-4-hca@linux.ibm.com>
 <sashiko-outbox-257885@kernel.org>
 <FDFB8B59-A65B-43F4-872F-3E8958F0C5CF@linux.dev>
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
In-Reply-To: <FDFB8B59-A65B-43F4-872F-3E8958F0C5CF@linux.dev>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: N54Lz0dsM3qFm07HKsQiecQ3ObmcW6hx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX9+YRdc/MmRom
 SknKXKgAVYYDd2C62bb4qunVHgHqyvz0LI2So55gbg9Nb5P2poiV0m+tpy3NTh/vXhziZF8UJnE
 w1Q6SYByh1ORAOCoQkg6l0vRsyUJIqUv53hfqDv79AggJ3SJOVY1D9L/Ois+SIvrHarvuVOyh/d
 lazyCRuszBzMFc++Id1f0Hf8nLR88foWwT1aeNfKObKDv5pP4SBZrDqrgA4shSGTyLr+odGslRf
 SGYXs8GUQpOkrovT2zFEYRAkxqTIPOIXPQr86yCZo4XZYNIIUxJLGAGPUrVqwNmL0CbPfU7xQnk
 Vx+zQYrVTY2j/JeT5ycB+MEaWIJUFqaFFapATwSykrqdmc0xAQl4uosz5/X2qi7hW2FQ/OtAeg/
 61HFrQiTxmhKSa5HnV/hbiM5s1JgDQHHFu1JmosHaUJFs7otayX2eWTnTOdMFsnsq2vp3bje29M
 JVxkMtgX4J2lFCB2Mnw==
X-Proofpoint-ORIG-GUID: N54Lz0dsM3qFm07HKsQiecQ3ObmcW6hx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX2jAW1x8hDWzu
 2HesZ3kk5fRA1H3KtHqQmX++U8vRG1EzjXvt0EwZmvkNDws7VDJPbP/mdRVlMr7Ls7U5ks+GoG2
 8DxYepFH6KUudK5q0QtmRddOQ5SzelY=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1a9c72 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=cyt0fFKWK1w9gjXltucA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

On Wed, Dec 09, 2026 at 11:53:05AM +0800, Muchun Song wrote:
> > On Dec 9, 2026, at 10:27, sashiko-bot@kernel.org wrote:
> >> +#define arch_vmemmap_replace_pmd arch_vmemmap_replace_pmd
> >> +static inline void arch_vmemmap_replace_pmd(struct mm_struct *mm, unsigned long addr,
> >> +					   pmd_t *pmdp, pte_t *ptep)
> >> +{
> >> + 	pmd_t pmd = __pmd(_SEGMENT_ENTRY | __pa(ptep));
> >> +
> >> + 	pmdp_replace_kernel(pmdp, pmd, addr);
> >> +}
> >> +
> >> #endif /* _S390_PAGE_H */
> > 
> > [Severity: Medium]
> > Do the generic HVO paths trigger redundant global kernel TLB flushes
> > after arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?
> 
> I think we should run some performance tests. If the impact turns out to
> be minor, I'd rather leave the code as is to keep it clean, unless there's
> a significant performance hit.

FWIW: I was aware of this before sending v1, but decided to accept the
extra tlb flush to avoid adding even more ifdef'ery to common code.
