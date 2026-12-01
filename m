Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128911;
	b=ObsO5nobUzdDGlZMdtAw2j8FY5zYdPp35YP+Pm57NN5AT63nf7I9+wlpjWg12RPwVCtI
	 WBt11dLfZLCJB+3SvwEunGf1AdcHlnCh+4lGYL1Y5wbQCFUbDIKk/8+miuqKMErRDtxwk
	 57wCkz2/CYOJFE2yt/e4ZyPRh2AB4iuoXuCrsfse5PQvSvt0ua9MbrYTsP6p9W1HpAvjZ
	 jqmM51rjm9+qXwK0vvu25GbYPeQM50mRH6SmUZWeCvcPRmznOTE/ZWifHxHZamYvEyvdV
	 8a5YM+q+8OIed5taaaUEgzyeaRUGtfg/6D2WHDiRN4WzfoSshr5JrjRH4zHsgVn5xwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kfolHwWl7F5LTfGnKNQvbx6UJFWhwNNa8ezCEou2pTQ=;
	b=tdsvQ+YeQq0wYoyvjGtcpg60AzkADa1L1EdHqyhzV/nX8a0A5cV5H3u/I4CetrGQwFt6
	 mO/0nV9DA0ph7rfN3NgIJ3X2h0NnZCLnznaIjtp22k07T2MIcdloY/4el9OWTOrvrveAN
	 DaUQ+WVDtQjMebHD6tORtbMYdaHnW4rY6hHk3jEJpfup024k1ckycDxwF3gNTUx4pVf70
	 AqfDYVzIIN122NXyDH7Jo65wuyHYWfrRdFlESDFxCIW2OUKfAZK3V+wqo54vA6Q5PRZXC
	 nFTGneJnW/fa/gvl/z98Pukk8k4Ry+jHGy6+RFTSDuEC3YaNPrKqSSBnmgG0t4pihmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kCINkdDJ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894D2606A320;
	Tue,  1 Dec 2026 12:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 894D2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kCINkdDJ
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYfiA316736;
	Tue, 1 Dec 2026 12:41:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=kfolHwWl7F5LTfGnKNQvbx6UJFWhwN
	Na8ezCEou2pTQ=; b=kCINkdDJMXuVkhMSlcq/jImCvmhkkkCZxDRll4au0lafud
	HXgQsn7Ug1JXUlYw/kxYpqbmqGcUBxwGglQtzbJos4mM+exbN3l5TstRjaQs5UUl
	i8DFd2efhbTFVaLTW/YDi+MxXCdOfRg5nLcSA858llFyiD091J206nS1k23ZhKQS
	w0Y4qV6CA06Ahjf9UQ1PCH/Zn2sQxpPTuNdgMYF4A2t5YQdLL6nGn1Lx0Lvg3kNp
	e0QRyoNFNLNjh8CTb02BiZQqLfiaPojv13OGS7PQomp6zCarreGkqzu5r/kyOasm
	2vdQEHEiaO3NitBIIi/LUP/GyNz5zi8VWxa+r9ZA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchm4sw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:41:36 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYRJ71352481;
	Tue, 1 Dec 2026 12:41:36 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujngjqp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:41:36 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1CfWaD52625666
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 12:41:32 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7675B20043;
	Tue,  1 Dec 2026 12:41:32 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 28F0820040;
	Tue,  1 Dec 2026 12:41:32 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.159.116])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  1 Dec 2026 12:41:32 +0000 (GMT)
Date: Tue, 1 Dec 2026 13:41:30 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Mike Rapoport <rppt@kernel.org>, linux-kernel@vger.kernel.org,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH] s390/mm: Skip holes in identity mapping in set_memory()
Message-ID: <67fbc518-b455-461e-9afd-c75dd91d7742-agordeev@linux.ibm.com>
References: <20261129165327.1188117-1-hca@linux.ibm.com>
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
In-Reply-To: <20261129165327.1188117-1-hca@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX6KhfLH/WRLFe
 24UqZHmAofZE0cSqomDDaS6MbMJ9QBVGdalrkcg1RNqP8T93Pzqc9WGZvnEYpRnmGCxQMKwsdHV
 WqSeI1RZpKf6/1GdaNfYRKEeZshBpOeCaJ9Loq0KuLMuAxpxd3Eag9aXujEQYTqquEmh7xpwsXB
 ZGlv+NJJQwoGR1Nch8eptCs/ByAw5ry8w/GIHauF7yWvz+OveamikXyVnHhJ6tYCkF17aWPwZcY
 kRf2mrckVeutvpLu1/SdBZC53T6J4FoGeOuvfWh3jG4ca428V/ET3lqIgJfSZ5VRWPib2yFnw05
 Hkq7Z6YKGG0RERVpkdOkbnf/FYrsoWG9LyGoAPc94Eip9U+gx2wn3hTluvVHyJAn7XOxvHI/0MD
 5OlDuxJwpHF5TmZR8NEdyFWANor6sfIfgb2+Zrcm10Bp0LnzADy1i1E1YTjzqH8XInQjunBb/1b
 coIW7RzEiF9L5DeS/yg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0ec081 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=0WVp0Hqc5IHGOSeAkI0A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: Js3u3qAHhrCDvh1QKmbTCCIrFE0mS-wq
X-Proofpoint-GUID: Js3u3qAHhrCDvh1QKmbTCCIrFE0mS-wq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5rjW5DjmSlJY
 2GcDosnfYdssj4Q7jLpdI7fVGDhw1ZvimtaCfT69srwUO340I8yhAIHoO7CZtG4dAHPCi6dMHjg
 rE8tYbgwMKhWz1g7O1ANZEafONhmDdY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On Sun, Nov 29, 2026 at 05:53:27PM +0100, Heiko Carstens wrote:
> With debug_pagealloc=on, vmem_map_init() panics with "Failed to set
> kernel mapping permissions" if the identity mapping contains holes, e.g.
> standby memory. __set_memory_4k() is called for [0, ident_map_size),
> which may include holes, and change_page_attr() returns -EINVAL for the
> first empty page table entry, which was silently ignored before [1].
> 
> Fix this by skipping empty entries if the range is within the identity
> mapping, similar to x86.
> 
> Note: the fixes tag points to the commit which reveals this bug, but it
> exists since much longer. Nobody noticed so far, since hardly anybody
> uses debug_pagealloc, and also hardly anybody has configurations with
> holes within the identity mapping.
> 
> Fixes: 4634f260683b ("s390/mm: Add error handling to vmem_map_init()") [1]
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>  arch/s390/mm/pageattr.c | 53 +++++++++++++++++++++++++++++++----------
>  1 file changed, 41 insertions(+), 12 deletions(-)

Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
