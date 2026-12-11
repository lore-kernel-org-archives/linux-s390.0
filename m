Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017738;
	b=JRt3x2sefqBGUJK1rFpmM1GOcVnD2we8wky/+Lx7EYHxlvoPVvWGQmoYRNDiiWyK3yzU
	 qJTo1kMNUPb6bR/ScG+4VPHPDwvtBk/cmdOzl0OxuH5YJN70EtSbcZ2NUdfOZMBfnxpsP
	 gZn6rU4tZtSwILGt0ixtnKwOJ1T5pHijsX1EpMpZV5rx+jWhax1k07kyyI78KM6yDYgvn
	 0Ekvljht5xWpOhZ5uQ938zqWA+SFPKh8POjGa5eYmAAsvMgETfrFqhtpUM7uf2Af7yCsd
	 Zop0mqk3jdf6IK8U69jkBEllqmXf64ZP3XngZISGGQrbnn6P48KUJxqPxV5t8Tf8L+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kb0pXxwYQcMxxwiComgW6UQUci74XHe3zEiaRUMfI44=;
	b=p+N0qfAoELrYVE/5vH77504K913ZLrmjTenVyAYIsbkqRqjlVOj/kKNz+FSYHnmOqPLh
	 xTZDNZbkqej5rp9VBlpIGn1zYLoA2Vz80J6NxTok2v8tSGq/nxCuPUTRbMQ44iXoSO+Fo
	 FnkGYpi2cyWWfh7aA/WlQYNl0YL5e6IKH3ql/bYqffLvM+IQ8IcTbxYLzlbZk+nWnqxlr
	 oep0bg1Q0mJZfvoAwtmEhppfzh8hOCH6mpqi6vzQHhkYWENa/6tdnG+zEDKqSflmAPIi1
	 vPK6t4Z/OXjizVrxfxwdPSsSF/zq3LozqbdzKwhrWfzXzgtQ4LY8PcXLCzod9T0ftkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PXKE0G3a;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A33606A31A;
	Fri, 11 Dec 2026 19:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PXKE0G3a
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0G981933842;
	Fri, 11 Dec 2026 19:35:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=Kb0pXxwYQcMxxwiComgW6UQUci74XH
	e3zEiaRUMfI44=; b=PXKE0G3aj2JCMc/wrOeaWQM/it2o79fVFOSX/TuSHJ4mVd
	FHmSsX6LwRbdYTE5moZcqWNS1ZZ+M0SlvBAbk6W9ayY2xpQdkS/63rWmJsec6K1W
	XHQj3L38UI3D8nrtmrnOJ1pwpAVzJcd4qjJ2fe2PKjlxR2oxB4sCxhji1E+BH4Kb
	lCVdX4Un8SHkMXqjgfT3aXobOZZzYvwZBWEaCBJe3Edanjsm6mbg3+17P8OICPYu
	MnRs6yvKcAI0z+3dZkiw5lAD3h++nzOND9SNsyW1IJHJ9pSZU/sULMToz+P4mCqZ
	+qusY2Glvie0QazPRjSG6ARjGPSjLx2PGQu9XRiQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qw0hv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 19:35:08 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4FVN3861770;
	Fri, 11 Dec 2026 19:35:07 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jg8vb33xh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 19:35:07 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBJZ5Il3146646
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 19:35:05 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6D8EE58051;
	Fri, 11 Dec 2026 19:35:05 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8E1795805A;
	Fri, 11 Dec 2026 19:35:02 +0000 (GMT)
Received: from osiris (unknown [9.111.53.232])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri, 11 Dec 2026 19:35:02 +0000 (GMT)
Date: Fri, 11 Dec 2026 20:35:00 +0100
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
Message-ID: <20261211193500.17564Bed-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
 <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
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
In-Reply-To: <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: CQCtdeWXNGtbWBsoaMgO9dYR-tov2llo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX2OVI6yuOS54w
 f1TwTSNN4dZBxcedxuCXQTKyoN/27rl4YaFZlXT0FWkbNKl69BFajBW9okjR3Uj5WPGVwsZgNKp
 /N5gWBQ2givb1dDpNtI0kGhc+jFvPJyxWkcrMLxpd/cU5trrhJWmR8In3c1Ib5kb8Yq2amyCygi
 aZ3q9WpF3bjWacv1vx0ciWjI43lpZoEgc5lmArwKp8CFg5q/4lofCica/8KZucWyux+mN8SrfQj
 rOSwLOM21nlOT4gjS74+295Gqg+zObhS/YJ+hjlFMAEsmE72JKYAdYMN1bL2jp25QBd0Iv4n7xJ
 a91BIltNAGiHHsVQn03d8Gn0XfH2AMz3sLm6iquKIJwPJuFq1qXdNJGFSaLrAd4ViDs5f4gp3AH
 DmU5xFXbJ/yzfxcKQcdaHY4Le7CQqEr56Z4jfmFr+TE1aBswlkdkljAEsQ2Xtje4k3vLrZy4Chp
 H0gBXUmpDwCzGMkVDDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX8KMSs0pNypy/
 B1S+8spuuZzo+dEsniO+enVdGgde8HZA4Wt7o6aNQYQzljkOaaGdxgX+wbAi862uQogp/03aeQw
 RuD6eyBJT+ye6xWHg13bpAd5u7791eg=
X-Proofpoint-GUID: CQCtdeWXNGtbWBsoaMgO9dYR-tov2llo
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1c506c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=0wNg0oAOgrxNKFKyFL0A:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110077

On Fri, Dec 11, 2026 at 01:39:32PM +0800, Muchun Song wrote:
> > On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev> wrote:
> >> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
> >> mm selftests. Everything seems to work as expected.
> >> /sys/kernel/debug/kernel_page_tables also shows the expected 4k vmemmap
> >> mappings.
> > 
> > I performed similar tests:
> > 
> > - 1M run-time all mm selftests (HVO enabled & disabled)
> > - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for this
> 
> Thanks for your testing.
> 
> > 
> > All passed now, with the exception that I'm getting this new WARNING
> > even when HVO is disabled. It doesn't happen on mm-new w/o this series.
> 
> The warning comes from patch 4 ("s390/vmemmap: Use the generic vmemmap
> population").

...

> It is unrelated to HVO, which is why it also shows up with HVO
> disabled.
> 
> Minimal fix is to restore the check in vmemmap_populate():
> 
> int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
>                                struct vmem_altmap *altmap)
> {
> +       /* The vmemmap area ends below the absolute lowcore. */
> +       if (WARN_ON_ONCE(end > __abs_lowcore))
> +               return -EINVAL;
> +
> 
> This keeps populate and free in sync and restores the previous
> behavior (the out-of-range chunk is rejected at memremap time).
> 
> Please note that this will still trigger a warning, now at memremap
> time instead of memunmap time.

I believe this needs to be revisited when I'm back from vacation -
initially I though this would be just a trivial patch set, but.. :)

Thanks a lot to both of you for helping.
This is highly appreciated!
