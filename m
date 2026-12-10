Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906583;
	b=rcEGwmj5fuFPVi7TKmkylhH4qZJFu6QWA09o8Nk8SBH10VOKqni+WC1k7xq/ptUr+dXK
	 eU1yFt+hJtuH15nPGHEQExtX5X7EjMm7d79zg6F3M3e8daX3zFvQUmnNUKVjPwMGfDetw
	 5eLZQplS+hkeTn60z/25gZjE/q00ej30uMXWlbFddnoS8jYw1mvBBPthg2ZMAZE/4T+hq
	 ecTakthlddXRDN5lGrPVGIPCSsw6KBhieSI7JElo6mO5HGEtUvTlB7uG+nVuVy98HpA/P
	 afa7zP+O0gkA5BP3Up+k5VTLaPxH52LUx8ubuJCfzc03WxJ0AoUKXg7qmUidjVICGqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JHjVMkswrin8B/SVEMiVhw7UHyL3pi+v5KoNZ7qbWqs=;
	b=R5mlUUdYIZu4QzgAbG4lHsUAr8jSo0C5P5A8l3FaEDOJsEdRp3StAU+aLgHi5ZXwXuJU
	 IQyVXbjDlPEvPNOkQ+fiTGKAlIkUguT8RNq2trxJeU3B07sk/o1HrU85ScgUd5Kkox5tG
	 rAPxflhTHJi1jY5rv5QGsjegeCj9/4/ThNAmFHtHeLG6NSngjyoYHl9IAyJV2JFgmGNpU
	 lzuMyCP1TVsaAxcND2ayJpWqB/XAnweiIdNA09EgtRmPG+PCiQjzktIc28DjXQEb4PuNM
	 QkSir3hVQJEiUYWSEYwVbXP89a4514qbwC1oRhxDAPFMYGYFDvUu5nO3QTrdttfKrXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Fx9V5lF5;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8154D606A31A
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 12:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8154D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Fx9V5lF5
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LM8bs3495326;
	Thu, 10 Dec 2026 12:42:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=JHjVMkswrin8B/SVEMiVhw7UHyL3pi
	+v5KoNZ7qbWqs=; b=Fx9V5lF5rkrW0jTgc7f80Q6mbEIzbGLAEn8d8zFGaJCpz0
	x2oE8VLdEYImDfUBiHG5GM+CHX7YvboHTCQ1y5vQhtlR7iqojMosuldvqdZTUqIt
	y19d1jVmlzCaweX9P3kQSuHqFcUqGs2MQpM1BHETfKYakgpL3lQcReo7/OZl8LCn
	vJpj3UIL34FJlNOUUqj/goStfBIGqk8TeiHjwnHq/2+/Ro3A5VI+bAkNIYbPVLdB
	XWNuYij/GjgSpeFR9vhTInibmqo9slf8dMr1oI8zg8aGi+w0YMcgyPjy+4NHkF3i
	gWbf94enAdjC2/dSqjLg7Gd3Klf+eS27baL3Gh5g==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qnmm0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:42:34 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAC9Rum3523662;
	Thu, 10 Dec 2026 12:42:34 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxusv3q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 12:42:34 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BACgWBJ18154178
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 12:42:33 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 875E358061;
	Thu, 10 Dec 2026 12:42:32 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ECDEF5805A;
	Thu, 10 Dec 2026 12:42:28 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 12:42:28 +0000 (GMT)
Date: Thu, 10 Dec 2026 13:42:26 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Luiz Capitulino <luizcap@redhat.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH v2 7/7] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
Message-ID: <20261210124226.101196B24-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-8-hca@linux.ibm.com>
 <sashiko-outbox-261060@kernel.org>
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
In-Reply-To: <sashiko-outbox-261060@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: j1qGKCmJtHwrCNPIcIXBTN8mIJHk_yL1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX+YFDBc1/J/Tl
 2UMebTG3yxGcTR5F0SCmJZbQPppMSk1VzMvDt8tHLm6A16vy4qV7JyJ+dAWdJP1hbk9WyTr8adJ
 kdAOGPa2GIvRyUA+abT5pZl/Eps4M+HV6rzaBKvURZyX4HZMQYiR8aeDueU7HT5WUqCtf3m1uMS
 7oaKL0f9//zTfBEl0vbzPd3Voi4/8uWlPvYM7TCvHpL9lPyJ37ZHiXfZYzEmghZY3GPp2h7rN14
 IpzDVuKJnx0q+UcphZbyueuzDhjps4zlaBIRf64AwjZhPkNK696bV8YjWR162Z9nhLCzqjbFGf5
 oIm68XYYKwzbbSkkeMPDHmUDw/c4zdTeMv6w1Q3w+nUh+kRl/sbZcGhPvmJpSnDhgplAHJf/Yh0
 xX+w/3c80HIpgqL0Yk3UtU8+Mvbh3lgoXhvmIrN45p5s6OGlWsctXEqh4bt1CPFPg75KWGyHI3I
 ROrITGv4bBM80cGFyCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX9kDq3iJuREky
 z4JuvOlF60PJhKMX7Xu9mtAH61iP+AuqPVjOld9VRKtR1P04fSQrKvskYKjQWXNU+PJUZv3w57k
 gC3XvD89QNoLhjeKGWCO5i6kr2LxPss=
X-Proofpoint-GUID: j1qGKCmJtHwrCNPIcIXBTN8mIJHk_yL1
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a9e3a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=QpjGfEcHD4Vtl20kbVcA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100049

On Thu, Dec 10, 2026 at 12:36:50PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] s390/mm: redundant flush_tlb_kernel_range() calls in HVO
>   after crdte/cspg
> --
> 
> commit c91886297d70d1f258d3938885b0f8c74d74a0f5
> Author: Heiko Carstens <hca@linux.ibm.com>
> 
> s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
> 
> This commit re-enables ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP on s390 and
> implements vmemmap_update_pte() and vmemmap_update_pmd() using
> ptep_replace_kernel() and pmdp_replace_kernel().
...
> [Severity: Medium]
> Does this leave redundant flush_tlb_kernel_range() calls in generic HVO?

It does, but this is accepted in order to keep the code clean.
