Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670987;
	b=YX+Cr30QliYzLwd4APhKYTtco1gv47BBRelwpmFEmenY4Q82lXuhpI+FOByN4yKgLGUu
	 q45mxyItOVzmeNyiURbeWEsHsaPD3a0F5nTo3U9iGcfhnblRms4ArPHkz2I/ryWXZJqKD
	 tq6mJOcRnMtPYU5TY+zTeIPlHCLzSLfBal/xrqvnBVTl9Ge0AtZgODxzpBQjbsawPBPPp
	 R9HuaWLrr5Ux66BdTuFGrlVv3s4DKUZT4hx+YJcJd6gz327MEK6oqovTgko0/0lepSH4k
	 sud16i6w0th5y62f+hHfaV1qm54MbQgGFDPp1JKZS4b+z/aQSHvZcAosF9yW6RfTkig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gTjYJz/LY9RI/KDxf9pyV1vPwV7zC0gamb9bnLclD7Q=;
	b=yFYYsg9eJ38KGZuvOFsXiP/SEy7rACM27F9OSNbXtGRTwZaFhg7GvWLSskFZnLBOOfuK
	 KpJIXh8brUCqzd6bCOqZIsgL12N/Zu7QtYfwNeJ1RS57ZxcKfOTJJuBblUnSs7lr0L2YV
	 2PKAvwKoysd7ebSCYbHPFjJn5nBVhQ8z2hoRg9W2c3Q/L8H2OnUXjDRt6nGJ/zY8MgtRQ
	 bc/ZHR4dTk+dWhkBt7Q5BkSPsglgn0TP3zoCjKHzbW3xirFRtqb6l5ZTYiHAH4eNROrqc
	 YE7hYSmA7Vnc1sJ/mggVQ4l1goL/EblHLK8RsWYxpplvG51fSKSAUNa2nbMyWuwq1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U6ZFHZ8X;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362CB606A31D;
	Mon,  7 Dec 2026 19:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=U6ZFHZ8X
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUv2l1381739;
	Mon, 7 Dec 2026 19:16:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=gTjYJz/LY9RI/KDxf9pyV1vPwV7zC0
	gamb9bnLclD7Q=; b=U6ZFHZ8XJvXPG5aoWXr6sSrTkP5UY4QxBS9p/1WMr5vebg
	YWFuQ5UvxqDOJ8A6BFHTbA/GLBQq+LTxj159H0nAFVbk2KBUTmExOUqwQFrFxv6/
	nnn13D5+5fiwh1JqfIhO50MEfa/w3EXITxxrYEr+sA9sdRnB0cmOs5cxOx87zQtQ
	XMCni0Viut8Oj2iUFw0XYeN70ipZ9YCKh7h/rGv9rijmSxacFSpZDTf+XqV+wV1x
	oRZ6waT6EONenQFFIxa3Rr948otDG8Ygx6ivzRKYKc/f3odXqgrhC0OeUu1s3g7c
	Ac5JwH2HfmtsXNSYQNKNUyl0F72WZU4/ZX54KfYg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7fjkf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 19:16:13 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JDg8S1649542;
	Mon, 7 Dec 2026 19:16:13 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gxr0v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 19:16:13 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7JGBHf20579026
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 19:16:11 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6282D5805A;
	Mon,  7 Dec 2026 19:16:11 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8E91758056;
	Mon,  7 Dec 2026 19:16:09 +0000 (GMT)
Received: from osiris (unknown [9.111.68.44])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 19:16:09 +0000 (GMT)
Date: Mon, 7 Dec 2026 20:16:07 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Andrey Ryabinin <ryabinin.a.a@gmail.com>,
        Muhammad Usama Anjum <usama.anjum@arm.com>, linux-s390@vger.kernel.org,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org,
        kasan-dev@googlegroups.com
Subject: Re: [PATCH v8 11/15] s390: Distinguish hardware and software PTEs
Message-ID: <20261207191607.40922Dde-hca@linux.ibm.com>
References: <cover.1791365932.git.agordeev@linux.ibm.com>
 <c22ed0a2d9ff0f4fff69a17332a377c460d993dc.1791365932.git.agordeev@linux.ibm.com>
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
In-Reply-To: <c22ed0a2d9ff0f4fff69a17332a377c460d993dc.1791365932.git.agordeev@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX+xrttb/iDeP0
 7p9RD13IhN9Bntiqs+t4Nb1W0SCkulFNSvBWnsmuPX9ddLYD1/GPWb0iJs6OSLIDvQahuU6mfbY
 fLFwhfEz8VVuQn6YLk+za2cFQOmiPLQ/dDNYe8aczvnQEMfPZjCXef0DMcnK/p8lhedHIw2byO4
 aRVFBlPnrDGFVRO9boM3+aL4OV2Mw3tm0zMZA3WO+FfhVd6kl3wGAGJ4SPcu/X/StTQX/hIWqyG
 +RI7w1bYHBl8sBEtJFWI1pHii6CYh563dpuRakEk3PVbZPYYk5xu5IAlBoMyR6crJO5QmKbJJJE
 3mpsxhFdTsOuz1d/B6DuGXsIOi+3KaEiH9nC3t7dRMbi6VFuf+zPLWI92biLeJqDERFW6592NYX
 WdOLcFVnRtrYREyRC9RjXkxWL3Sbr6q6w7/vjJzA1zYAGPI81GKmFGGGuqEwgeuPb5nxhlNQw1c
 oOnyM/IFjLVY+tfxmMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX5JUmysFcE/sS
 4PaKCWDCY7EJ17asT/UxcxkqHdBEe/I0a1ot2KRO+HRSAkG19bF74yIWaphRooeBJvNG82er0i/
 jAJzuKt/MOSWRPGXkxP5vD1on+UOcOY=
X-Proofpoint-GUID: uNDEdPr3Of7IcP04ulVnW5yZfR0qMgMH
X-Proofpoint-ORIG-GUID: 2ydca_LE9_d4fd8Fqhn7fHJP81-Sapmf
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1705fe cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=hb9I6o-M548R8r6-sdEA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070065

On Wed, Oct 07, 2026 at 01:41:54PM +0200, Alexander Gordeev wrote:
> This is s390 version of ARM64 commit XXXXXXXXXXXX ("arm64:
> distinguish HW PTE pointers from SW PTE value pointers").
> 
> It distinguishes hardware and software PTEs, introduces hw_pte_t
> type for hardware PTEs, while software PTEs still use pte_t type
> and enables ARCH_HAS_HW_PTE_T configuration for s390.
> 
> Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
> ---
>  arch/s390/Kconfig                    |  1 +
>  arch/s390/boot/startup.c             |  2 +-
>  arch/s390/boot/vmem.c                | 17 ++++-----
>  arch/s390/include/asm/gmap_helpers.h |  2 +-
>  arch/s390/include/asm/hugetlb.h      | 18 +++++-----
>  arch/s390/include/asm/maccess.h      |  2 +-
>  arch/s390/include/asm/page.h         |  3 +-
>  arch/s390/include/asm/pgalloc.h      |  6 ++--
>  arch/s390/include/asm/pgtable.h      | 54 +++++++++++++++-------------
>  arch/s390/kernel/uv.c                |  4 +--
>  arch/s390/kvm/s390/pv.c              |  2 +-
>  arch/s390/mm/gmap_helpers.c          | 18 +++++-----
>  arch/s390/mm/hugetlbpage.c           | 20 +++++------
>  arch/s390/mm/maccess.c               |  2 +-
>  arch/s390/mm/pageattr.c              | 10 +++---
>  arch/s390/mm/pgtable.c               | 26 +++++++-------
>  arch/s390/mm/vmem.c                  | 26 +++++++-------
>  17 files changed, 112 insertions(+), 101 deletions(-)

...

> -static inline void set_pte(pte_t *ptep, pte_t pte)
> +static inline void set_pte(hw_pte_t *ptep, pte_t pte)
>  {
> +	hw_pte_t hwpte = (hw_pte_t) { (pte) };
> +
>  	if (pte_present(pte))
>  		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
> -	WRITE_ONCE(*ptep, pte);
> +	WRITE_ONCE(*ptep, hwpte);
>  }

This looks odd to me: with this we end up with a hw_pte_t on the stack
(and it is the only one tree-wide). Shouldn't this rather be something
like this:

static inline void set_pte(hw_pte_t *ptep, pte_t pte)
{
	if (pte_present(pte))
		pte = clear_pte_bit(pte, __pgprot(_PAGE_UNUSED));
	WRITE_ONCE(ptep->__pte, pte);
}

...which would avoid that? I guess this sort of layering violation
should be ok for the only primitive which actually does write to
hw_pte_t pointer.
