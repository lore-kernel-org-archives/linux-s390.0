Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183937;
	b=35eY8mTJk9bkCoTMqqwnHvFPJ81JxtCg9/q+dOkvfFMSH1EHCYCuwwBEfmzWHmShQ12v
	 aTRs4y+KTRHvQVfgNDcvVjHPhD+c/3Oy3Il3EIjVejuleVwxQ6gpPm31e7xDJO7+fYae0
	 pONxhAt/GX8D+wtLUPciYh/wXgGE7DWNPr32l+FqMEBpZEk2HNUB2HwEqK+ittOL/3VqM
	 qazgaq6J7FXScQkcXJ8WRjVGiyuwdMLcMakTYvNWlD21YXkXXjG9GSNFy5Hul4WRO/JO+
	 CBdscR1+FcJU8AuWG/0Qjl1PqvqhTYyh9ZalXFosvJz9fwbmLsXZmDSNpYlH+Jrpalw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6GgE+LB4m6bZq30roixk4F3jgwiqDza70DvpkWZnxjk=;
	b=dQ25j/FFdHkyEmok2TPrCm27lCk6w9Q1z1nvrZjvrTd1UsrW+bFL/wGtoys2rkR4d6p3
	 6+bfapGBaCQz2kv8z4RA2xmc5dvjGPFcXXw2gpgrNRmmtARH+4CwFL3OikCAjLvtG72/l
	 0KRB3OmkAq5oSdDtt5iqMiqvp4mCQKznsURbdrIt6NcVX4u9RV4rJxqHFP9njYBjxdpNd
	 7b3xM3gZCSeGuKrQ2tOliQ/Ceht217EsRkkze0ybYWBYNaFxKiRtP3mAUO9QkesugLB5K
	 gHl48iBtM2pT0fCigXbU79k46VvJ7rcU6SD37w8tzOpoHdZ4Vyjr69BmXb4ErQ9pCaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dPq3+rxp;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4712B606A31D;
	Sun, 13 Dec 2026 17:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4712B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dPq3+rxp
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDGmLs23263706;
	Sun, 13 Dec 2026 17:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=6GgE+LB4m6bZq30roixk4F3jgwiqDz
	a70DvpkWZnxjk=; b=dPq3+rxpntTRxn3u0FKcl/pkq4Nw1iHf6pv4ZKClkba9bV
	/iVDnWsybvmv63lcai7UcNcT2WriIukmLsPD1mlpn5xInl2IeSGAC6d57SIkC5Z4
	TMf8QjyPBjdkjeSETX0sJGtdrHQxZCgKm6HGq7RfLCJoTmylw6MlWOMAe4tR59ie
	47WMHaUlsKlZ4/4hJq/P2J53+8JUw2Zynhp/2OTnLD1m24kx7+IFpDqzIPKlelA5
	UqIX/He3Uk2hMP/AhuWCqGsmyReRGFTtoiRQoCrEMCP8hunhTWjS6DsAtqj5fw/L
	JQmuhL/yk74Oq4BoMwKa24lFUek8kNHJDHhwIxmQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfvwrvn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 17:45:12 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDFDs0f116914;
	Sun, 13 Dec 2026 17:45:11 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjj4d2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 17:45:11 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BDHjAVF25559632
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 17:45:10 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 396055805D;
	Sun, 13 Dec 2026 17:45:10 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AC15758054;
	Sun, 13 Dec 2026 17:45:06 +0000 (GMT)
Received: from osiris (unknown [9.87.154.80])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Sun, 13 Dec 2026 17:45:06 +0000 (GMT)
Date: Sun, 13 Dec 2026 18:45:04 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
Message-ID: <20261213174504.10198Ac4-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
 <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
 <20261211193500.17564Bed-hca@linux.ibm.com>
 <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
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
In-Reply-To: <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1ed9a8 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=JZ_KryRM19yHjymyrDQA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: d0Vd6T_iHsI7TbYUAMmBNdhW3vdMUhdQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA2OCBTYWx0ZWRfX/AixWoTxutfR
 /XnbEDFOCFjIG9YSE/IT1MbnDmbNtzElFlKbLfzJwwEd0YSM3Qw6y75jvS8ftYdNLmTv0gfFon9
 AypBkK1Ryjwuc7J1j6Vq0hfozakUcoA=
X-Proofpoint-GUID: d0Vd6T_iHsI7TbYUAMmBNdhW3vdMUhdQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA2OCBTYWx0ZWRfX2HTr63M6lWwz
 3QEsCHItM60ZmgwuHqDvgSYBNftCEICck1Z/B3j1weaViocjamh5wGk9N8yJiO0alV/S/8weVQ5
 dHKgFu/OQDiEa/BMc9o7VjiBJpyL6JdsFcy8xD6EaghzJb9kj0tFn20Sd5nf0Zh7aYnDuEJWu5n
 suESQIlL6wyrHKKPdQtPDFszZaQdFHXzKOz3mJJfj1csTzBeAovypysr2D3EV8jXxGZ2PcAG58U
 rfmr8wTgGC9tEAI8NyX4Yuks5iHE6Gjh8V8zIPNyGsm49hHUhi6TV709fQercHdA1cl/jBc66e2
 S3yzVfOQ/HC53mQE7r2sriCzdVS11r74Er97LqEm070imGDgjfN3KuEkGk+EjJh3FagRTizfTlk
 sPz+u/M8sLXrwwtMK10pNTJAkyS74xBUOE/JGp2bLJPIp/UJpG6ybbmOaw4KBfyssTLSQ+9NBM1
 tLC3dDbzb0/UFMkPNfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130068

On Sat, Dec 12, 2026 at 09:09:40AM +0800, Muchun Song wrote:
> > On Dec 12, 2026, at 03:35, Heiko Carstens <hca@linux.ibm.com> wrote:
> > 
> > On Fri, Dec 11, 2026 at 01:39:32PM +0800, Muchun Song wrote:
> >>> On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev> wrote:
> >>>> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
> >>>> mm selftests. Everything seems to work as expected.
> >>>> /sys/kernel/debug/kernel_page_tables also shows the expected 4k vmemmap
> >>>> mappings.
> >>> 
> >>> I performed similar tests:
> >>> 
> >>> - 1M run-time all mm selftests (HVO enabled & disabled)
> >>> - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for this
> >> 
> >> Thanks for your testing.
> >> 
> >>> 
> >>> All passed now, with the exception that I'm getting this new WARNING
> >>> even when HVO is disabled. It doesn't happen on mm-new w/o this series.
> >> 
> >> The warning comes from patch 4 ("s390/vmemmap: Use the generic vmemmap
> >> population").
> > 
> > ...
> > 
> >> It is unrelated to HVO, which is why it also shows up with HVO
> >> disabled.

Yes, I was curious why I haven't seen any warning, but that is completely
unrelated to the HVO series. I just didn't had enough config options enabled
to see this - otherwise we would have seen the (original) warning a long time
ago.

> >> 
> >> Minimal fix is to restore the check in vmemmap_populate():
> >> 
> >> int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
> >>                               struct vmem_altmap *altmap)
> >> {
> >> +       /* The vmemmap area ends below the absolute lowcore. */
> >> +       if (WARN_ON_ONCE(end > __abs_lowcore))
> >> +               return -EINVAL;
> >> +
> >> 
> >> This keeps populate and free in sync and restores the previous
> >> behavior (the out-of-range chunk is rejected at memremap time).
> >> 
> >> Please note that this will still trigger a warning, now at memremap
> >> time instead of memunmap time.

Andrew picked the series already up, and I don't want to cause more curn. So I
guess this can be addressed later, since "this should never happen", besides
that it does :) But that's a bug that needs to be fixed anyway.

> The diff below makes request_free_mem_region() and mhp_range_allowed()
> avoid or reject ranges above ident_map_size, so vmemmap_populate() and
> vmemmap_free() never see an out-of-range range.  It matches other
> architectures: riscv defines it as the vmemmap-covered range ("Needed
> to limit get_free_mem_region()"), and arm64/loongarch/x86 define it to
> their actual direct map limit.
> 
> I haven't tested it, but I think this should fix the issue. I don't have
> an S390 machine to test on.
> 
> diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> index 56da819a79e6..b497d06351b1 100644
> --- a/arch/s390/include/asm/page.h
> +++ b/arch/s390/include/asm/page.h
> @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
>  #endif
>  #define ident_map_size         vm_layout.identity_size
> 
> +/*
> + * The identity mapping and the vmemmap only cover ident_map_size.  This is
> + * the maximum physical address for which the kernel can create struct pages.
> + */
> +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)

That seems to be incorrect. It should be max_mappable instead of
ident_map_size. max_mappable is at least 512GB, even if there is less
physical memory (ident_map_size) present.

Only if there is more than 512GB potential physical memory the two are
identical.
