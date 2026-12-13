Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184058;
	b=1eU4MvEkAnX0eaB0nUOUETxuqVidEJGfcgdfL1JwVnky2VrgAbJDKlEXFsNV1DX3gI6w
	 ZFwqPA4JdYAmBGE+TvaiWk6d3AzWNZtZLMCJ8V/jFSPInFBi0uDc7VC0zTQBlVr7OEJlJ
	 L7wBpPJnittxjV1rpfVZoBg4721UNfvAbxkNfAe5WxvxxyWJ71/1EsnxQ8qnPwmjcI9bb
	 XQLVyGgDqf32SaXZYLqthlM7Ud4mTP5C4hy7GmKwJ3eTme6MshgUBo+LHQL2n0BQ1myMq
	 iVSDHP364a7sNqNRMg4w6NrxiER3kYkq7h5Nt3V8VVDD2IFsoNuxMW6sZSwSTYiXQ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5MafzTMYRbV+Y5O1a6PVoRTms4H3p33D4tNAiZ66VHw=;
	b=bqTgjF8V1bohO4XQV2UGcfI+A1uMiqQw7iIGp3WVXHcGNOqMolgoulu+1/n1JTIQtuPG
	 mJt+eIHtGx0+eqqN2GFKXoOkf/N31NF0EjQZyY5q1xIKeMYsGw2cAweE+tkjVc4Np8zn/
	 /Oo3zTU0xronEEROcHSHgwfKLY+JoZwMKcCPzbQeBYRkuu4zFqTEDqA7l9tO8v9z9yfFz
	 +c72/pHMzmD9WPclv3iIK1TyMZWvfphMbmm0yUnkVXO5gX3/77nO5xCHMn7sWlB9S/cgC
	 pO5qPpDpI9BW63alikgKqHJePgdUT70ws+7B/u6MlIdQq7UM64Ltm5CmnKnP7d85+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rMSg0RUs;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B4E606A327;
	Sun, 13 Dec 2026 17:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B4E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rMSg0RUs
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDAjZ1A2570629;
	Sun, 13 Dec 2026 17:47:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=5MafzTMYRbV+Y5O1a6PVoRTms4H3p3
	3D4tNAiZ66VHw=; b=rMSg0RUsnxqqVFK41XgUbo4JB2tA2jGql6acVNSYkHW4AA
	k8WKfdnGM78/usXrUzpBh9fZ/UaXsv9ya+BB74G5myVQIiOpGt7mXq67ST1ACcKK
	h339PexzRQ0XeNF4JpEZKoDx2CAVYFD2OigEXMWUOzpmH4gc1SypuCy70m8C2KAP
	joLFb1LG6g9ybJjzIxk2CFAw8WmD/dnzyqjJYXC4um/wfZHGQRnxxxh/dvaNWsk0
	Gm88marip+OMhFCENRZ9duVTeyYz3VO5XZ9IsDXmV2YFCk4nvretRdO3iar85ZD9
	ELqUACK2z5AHf7TUlXZjLw7IBXR/x8hnuW4BeKfA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb5dqn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 17:47:21 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDH3CdJ3004815;
	Sun, 13 Dec 2026 17:47:20 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9y9vkh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 17:47:20 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BDHlJIt9372194
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 17:47:19 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6646E5805A;
	Sun, 13 Dec 2026 17:47:19 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B82AC5805C;
	Sun, 13 Dec 2026 17:47:16 +0000 (GMT)
Received: from osiris (unknown [9.87.154.80])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Sun, 13 Dec 2026 17:47:16 +0000 (GMT)
Date: Sun, 13 Dec 2026 18:47:14 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-mm@kvack.org,
        Luiz Capitulino <luiz.capitulino@linux.dev>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        stable@vger.kernel.org, muchun.song@linux.dev
Subject: Re: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Message-ID: <20261213174714.10198B51-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261213033405.3936029-1-songmuchun@bytedance.com>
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
In-Reply-To: <20261213033405.3936029-1-songmuchun@bytedance.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: q8-aMlHLzoR8Ht7rHWY5oGDmNm-vHKBu
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b1eda29 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=968KyxNXAAAA:8 a=fPAfGLMX9kPZK12MvWIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA2OCBTYWx0ZWRfX8oRO1klB4bJ2
 1SOkC+Gs4LZiljJPjjlbRT5qg7Sx0G/mWPKj1ljP8h9iHOnPFIhy3M8ZEpLO7Y4gywCgAbzynd2
 2xxR+dvHB4miq91OEjI83p2Q9PzTOzhPKwbALn67/573tcQkFwGPSyBQ6UAw3uvMPdmwFujJpg6
 1n1xXFA1NevRnFz/cC7ePX4WB3BQBGpRKmQhSHRnlrAJ5RPi+1/+gOkfWvsYRDstjMuT/UeSuI0
 OjNYfoKkX1+GGNA7jkm+yI/YedRB+ULRYoJ2H0u+n3INmpANwCnussVfOxrSJ/eyLkTaurpeNrL
 uCyfV/D7U7P7ZPhtg9+fS209sdiEZSKX2U/67BnwzNKeiZExjOZJUgUrVv+rMv/KBytYbBl+G2D
 FwfAoIB5gEofsLhPs6EXcQ0vQEluvjQ1yrm/+S43GphGjLdtXzCCy8/uLm603Df40FUzaYI1uuW
 XKvlV8984yNeLl02fCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA2OCBTYWx0ZWRfX5SjGuhTdgjRS
 VtS8NQ65x2V3f5taqDSK9yK1CKSw+bgW82Qk2unncGeKjqmQDIeYUdSBaMGIJU+qGhRTwBgw8bL
 T3S2cW7ksKkm3HzS4hSsE24WQhmzCuc=
X-Proofpoint-GUID: q8-aMlHLzoR8Ht7rHWY5oGDmNm-vHKBu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130068

On Sun, Dec 13, 2026 at 11:34:05AM +0800, Muchun Song wrote:
> The identity mapping and the vmemmap only cover ident_map_size.  Since
> s390 does not define DIRECT_MAP_PHYSMEM_END, the generic fallback of
> (1ULL << MAX_PHYSMEM_BITS) - 1 is used instead.  That limit can exceed
> ident_map_size, so mhp_range_allowed() may accept and
> request_free_mem_region() may allocate physical ranges above it.
> vmemmap_populate() and vmemmap_free() then operate on vmemmap addresses
> outside the vmemmap area.
> 
> Define DIRECT_MAP_PHYSMEM_END as ident_map_size - 1, the highest
> physical address for which the kernel can create struct pages, so that
> the pluggable range stays within the area covered by the vmemmap.
> 
> Fixes: 4ef589dc9b10 ("mm/hmm/devmem: device memory hotplug using ZONE_DEVICE")
> Cc: <stable@vger.kernel.org> # afe789b7367a: kaslr: rename physmem_end and PHYSMEM_END to direct_map_physmem_end
> Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>  arch/s390/include/asm/page.h | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> index 56da819a79e6..32a13d6d4358 100644
> --- a/arch/s390/include/asm/page.h
> +++ b/arch/s390/include/asm/page.h
> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
>  #endif
>  #define ident_map_size		vm_layout.identity_size
>  
> +/*
> + * The identity mapping and the vmemmap only cover ident_map_size.  This is
> + * the maximum physical address for which the kernel can create struct pages.
> + */
> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
> +

Ah, just replied to the other thread. But I think this should be
max_mappable instead. Guess Alexander can adjust this.
