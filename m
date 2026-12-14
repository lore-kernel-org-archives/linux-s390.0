Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273226;
	b=Mbhp2TyI7U5zEAz3F0sODlNHt1KtQXn+6cB835i+iDaMpJV1cK0HOuoVmnGdrId+EgLu
	 WZZ72jHPYKJXgTQxfpggQSW1vUTqPKWRtcq27rwkaQlBUVNa6unf0n4ZMhq/Y4Az5gDNn
	 sf8kZZzUTctQ/ARg72j3tWJw5VTY9I0+UQfnKX0XIhLR5w9/4p3neiK68c2AQGfEbfCT0
	 JvZZiEQTvKo+jhiW6oSkclAxRxYB3ylLgPBzIZjhkfAgPJN2a72MLtvaGN6eJbNwtr4Og
	 dTRi3Byqh7yWPb3Qohrx/n0IFMEDMQRcL2HeK3t+lgbkhAk7lhx5UaCenjdRHy9pByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iTNrPdk+BGtd0XFZQ34tgHGY8iR51KmaX/gET7iHJKU=;
	b=M5EjaRPNm8vPOAMK1Qd+0iZMccWpQzDIdgXk6psdcschRvZINrnIITiHqSCrpUggwdkM
	 S+p0gjiM4jU6DWhgSxCCL5mbkm1XZ1Zs3jryf7Zo4JQd3JHllf0h/8VQj4lZP9WnNLpx+
	 okUqw7934CvzFGc+knxg1r5FtOo1cy6E+4dxYMle2c9ju/4ai0VzPXCPAT/RJdvgWOFxa
	 pzY1alEZ3mEvSnWGL5BqobcWCcp5qPULymMkuCpCDX+p8TOtQyRti9w3Gh7UEojPLzQ0S
	 pJts2R8OiBSpqt7yg7VhpkkmUOkfx1/wR/gAdaMTuYnqitAyfVxtsrKLcbJKAdWYSdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lzOaOG+e;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD800606A329;
	Mon, 14 Dec 2026 18:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD800606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lzOaOG+e
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGUJD8860117;
	Mon, 14 Dec 2026 18:33:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=iTNrPdk+BGtd0XFZQ34tgHGY8iR51K
	maX/gET7iHJKU=; b=lzOaOG+ewv1Ugau0NWtq0JjFD8gWsPRi3fHofJnuniGe2p
	ST1F6PFKpKemHwSlbhcUlZ9w2pY6Xgnc103GliCquww40A8yp2vUt6aJ/hKUFBey
	S5O+ia7PcQBVsBwL9H0R0pPXG5SYtafELPBJt2YBZXHpGd5gDwQz947/GXmRSojq
	3CjFvSjucJRJfRPfPpThfcG6QnICvsRv7lslk5wBoL0DKVKoaX9knydmIeJyvOy8
	F/HpVLds/5WDD+p4DwgPSmlLY5w3pcYjwK0JCr6E2hdLiKeVAko//t1Fnz7uLFQQ
	Wh/85v5AcLyMTVDjFIeYrwSEBDRygTAMxTT6jNVg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfjc1a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 18:33:35 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGJYoh2587903;
	Mon, 14 Dec 2026 18:33:35 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjp51a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 18:33:35 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEIXXOp30409378
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 18:33:34 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DCF315805D;
	Mon, 14 Dec 2026 18:33:33 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1747758057;
	Mon, 14 Dec 2026 18:33:32 +0000 (GMT)
Received: from osiris (unknown [9.111.82.64])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 18:33:31 +0000 (GMT)
Date: Mon, 14 Dec 2026 19:33:29 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>,
        Uladzislau Rezki <urezki@gmail.com>, Mike Rapoport <rppt@kernel.org>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH] mm/vmalloc: Acquire init_mm write lock in vread_iter()
Message-ID: <20261214183329.13377B7a-hca@linux.ibm.com>
References: <20261207103311.3071224-1-hca@linux.ibm.com>
 <ax_YMWOA9qWFuaB2@gremlin>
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
In-Reply-To: <ax_YMWOA9qWFuaB2@gremlin>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: zes99qj94JdwuGLdgur2CNniCKOymM_9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfX3wJlVyedZzlp
 DGo3OyNKWe9EAGEfFuxmBsQPyTj3bcf10GHyldcCRHq2Fz2I58J/pnOFaVwmPATtu/QYMN2tavq
 /aAeqUJHgGexSVHUMbVy+JXjgyYxpzE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MyBTYWx0ZWRfX9FDd2SCbhWOq
 ZDokxXoJ9lybPgHcJYf0bq2QGcMxHPEMYDNrIZzqscFIRlCjIzDXp69NictEXEDfyFLf9afhKsk
 N2QnHj9QaG7XDhGTQp3wR+Vt4MBp+6uv28178DdO6j8eiuBT3ZfAB4dWX7b6zy/thX5JfRzyfBh
 ZIRxiNpaudJSV0xrbMmvzsQ+VuYg9Ba4ZCSOGGJKUxDbWivcNCEOQeUBklDc7613TKb2y3NHbde
 yFsTTCrILJKD1AKoXpRB4uKdrNWqUVcMlNUgJiKQoRVs9iBQ9gjAIB7CB0FSn5w+hL5OAU+a5Am
 ZL+9LFcRVBL1atlaOeT0jMJzcydn3u8j6TjupiePTKqUsJdFxcDRs8B4z9KGAS96EAJl0TUGZOY
 u09s82I4A0D6gQsMb6/3t5Du0lgrKcs92Comw0DphEFO+O2NrsKZqmbckOotd8a4UBfXHZN9w5K
 +VBxjBEJ6PPPyuClVnA==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b203680 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=kfp7skU0hB_CW_0KSGQA:9
 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: tSTCXNiBPp2_H-TLkjGqLo26ATNdHhv_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140073

On Mon, Dec 14, 2026 at 11:53:17AM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 07, 2026 at 11:33:11AM +0100, Heiko Carstens wrote:
> > Reading /proc/kcore calls vread_iter(), which walks kernel page tables
> > via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.
> >
> > Concurrent page table modifications, e.g. via set_memory(), can lead to
> > use-after-free races when page tables are collapsed / freed.
...
> > Fixes: 26444eb71465 ("mm/vmalloc: acquire init_mm lock on huge vmap to avoid ptdump UAF")
> 
> What Mike said :) 41d88484c71c please.

Ok.

> > +	/*
> > +	 * Avoid use-after-free by concurrent kernel page table
> > +	 * modifications, e.g. page table collapsing.
> > +	 */
> > +	guard(mmap_write_lock)(&init_mm);
> 
> You don't need a write lock here, a read lock suffices.

I'll send a v2. Andrew also asked to change this to a read lock.

Mike, given the locking change, I won't add your Reviewed-by tag.
