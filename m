Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019058;
	b=UJcTC9746M+QQZpflJXSglmp1D/rFxEkRSsuGy+7VO2ibP3Zc93NuKevoxtsy0jB2T8y
	 O3hAKbNDehPNIY+ySIQS3pmLk6S6UNGJ0mkSUcdfPZPy0M+N1rYxVJnrO2Fj3pnbUhW7P
	 oD8o5cvySjWGXa65kuHluFIsXvAbj1sstxeg7yNGK1lbuJmoMnqz9KlgYDGzSROF1LSSN
	 5oqp0+Wov59u6AvfoWCAEuOjJQFQAl393MWM5gkhgL4WVMrv7YGP90KJdHEpbjtetnFv9
	 rclZjbD2JhZ/t2neKhhTypyGIX3PHUJZ8PvwJGu5oEHnyOBjy3/567x2nAjSLwyAD1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pRYkkuxBXnpg1YchwKodGSt8fWaTBkpCKFryP0T6GI0=;
	b=vgxOs2hJeW980KtZlbnmyfTKNy/j/D1j5UYl6/9nnQODdCvp5C1+3iiOsgcgXrLVvjzt
	 yTnMPeR+mhnyw/GKl3os3tlWFQE83jmdfHQlZCNQbS25GuJnPbGZa8Eh+ItTzV1a3JPCU
	 WMkptENUegMqu5G4nMjZUx4ASlzuv6Ic9opEHqRYQW/AwaaO9NO0rhcTeUn+lmwH61cR3
	 lE+HXNzDEee7XQINT8f0mJ58yUbM0yNUywSyGi1/mtN+9jy3a6xsBnu8r8+JQh8lrGkw0
	 uK3168DoBDvdGp7c7ovbabdrim3+Jjrwq9DIMoLXLziUy/180+WFIh02wyR9/5r6mfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RzD6hxhM;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D207606A32F;
	Fri, 11 Dec 2026 19:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D207606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RzD6hxhM
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH0MeW1908391;
	Fri, 11 Dec 2026 19:57:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=pRYkkuxBXnpg1YchwKodGSt8fWaTBk
	pCKFryP0T6GI0=; b=RzD6hxhMvy7DJutnZwR2aJIR7h7zZUstiSAmP8412CYClp
	4h3rzJZ8QFgPe1M/sWSw6HR2NMOolLCNX/4sdYS7j25mFyYK0K8srzWR3wwVExXI
	AdCkcQ9HoIvcZ+1NaXAY8V0YMa8nz857J3rkuXJZ/6oJNYeKGkP+rTwZeEcJB8GR
	hbnduL9548OfLN3e2ua+ZUa4IEGqrAcPkJWsEKwYAyi+ZenMYjlAu8EbYs/x9d0M
	2nNAmYU4M4dk9DZhU6WDyM2TuwYMGT7Ls/H68ojbLkMENnNaWGoznWOIAF5nS1Iz
	5mTrPOwXTlu4L34WP0qIxtitEpOpH9mPaqFlByJQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4gt26-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 19:57:24 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4QQk2232820;
	Fri, 11 Dec 2026 19:57:24 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj71e5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 19:57:24 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBJvMJP50790890
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 19:57:22 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ACB015805B;
	Fri, 11 Dec 2026 19:57:22 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 722E758059;
	Fri, 11 Dec 2026 19:57:19 +0000 (GMT)
Received: from osiris (unknown [9.111.53.232])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Fri, 11 Dec 2026 19:57:19 +0000 (GMT)
Date: Fri, 11 Dec 2026 20:57:12 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Mikhail Zaslonko <zaslonko@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Ilya Leoshkevich <iii@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>, Jiri Bohac <jbohac@suse.cz>,
        Jonathan Corbet <corbet@lwn.net>, Usama Arif <usama.arif@linux.dev>,
        linux-s390@vger.kernel.org, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/8] s390/kdump: Add crashkernel CMA support
Message-ID: <20261211195712.17564C8f-hca@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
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
In-Reply-To: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX2ALTfPoGjlva
 5xlOKSwxvLrUw1ElE2JZ5oWxKGSKRtoW5o7gNiiEYcg/J7Gp1sJ/NqfhCu0q8V7Py0K9i1V+7Qp
 Trl1IsHYLr2ymaG3UKeXrr0+BaimM4S1OMMCcz/b1tkcG+K+IZSv5GjL5xl6QHSscRR1EO98xfP
 7sgR+wz8P0xpBeBC7M0ofan4v5NKyFV+GjVEGeVc67AnOqJjihnJklxs51tkrrxK9bDdP1v115q
 leiI/Kqr+y/56sV3DlHeqqQO5pl3z916aBum4L1v8ltzNs7/KVfUKbtYACug8R4EI6RZ/9RIFsV
 sipXVGnv5K9rq+lub2oy3z/HSKfuZ8lvzxd32bNy4xVdC5ONk5GVg3Du9bcgONY8CN+UWGglAG1
 KHOX+qloSviAip18ZpzrnccpKiberS03OTMhlg66IGfKHBIA2zE5aIan70bOaDA2pwONPC+5/xL
 7UPekChj1Q4M8bh5wfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX0dN21vW6TuL7
 wD80xtetTATZoFeU5+dHrSOkuALnKWrscGeYPLB3lyKfkgomj+nZzPUMOjMZc0xSSI5P9qMJ1V/
 Lbzs7xePgjkrjaRm0ubEZ+60I/wzfak=
X-Proofpoint-GUID: exRtonrxWdcIOPILW1xeKLxalYBTHW7U
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1c55a4 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=3xL1xWIZOhgxzRb9o0EA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: exRtonrxWdcIOPILW1xeKLxalYBTHW7U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110077

On Mon, Dec 07, 2026 at 06:54:16PM +0100, Mikhail Zaslonko wrote:
> This series adds support for crashkernel=size,cma on s390, as already
> available on x86, arm64, riscv and powerpc. In addition to the regular
> crashkernel reservation, CMA memory is reserved. The production kernel
> uses it for movable allocations, and the kdump kernel uses it as
> additional memory. The regular reservation then only needs to hold the
> kdump kernel and its initrd.
> 
> On s390 the kdump kernel runs in the crashkernel memory, which is
> swapped to address 0, and its decompressor limits usable memory to the
> crashkernel size. All other memory belongs to the crashed kernel and
> makes up the dump. To use the CMA memory, the kdump kernel has to know
> where it is, and the decompressor has to handle usable memory above
> that limit.

...

> Mikhail Zaslonko (8):
>   s390/kdump: Enable crashkernel CMA infrastructure
>   s390/kdump: Reserve crashkernel CMA memory
>   s390/kexec: Pass crashkernel CMA ranges to the kdump kernel
>   s390/boot: Allow additional usable memory ranges
>   s390/kdump: Exclude crashkernel CMA memory from vmcore
>   s390/kdump: Use crashkernel CMA memory in the kdump kernel
>   s390/kdump: Skip the crashkernel CMA DMA wait
>   Documentation: kdump: Add s390 to crashkernel CMA

Thanks a lot, this became a bit :) more complicated than thought, but
looks very good now!

Acked-by: Heiko Carstens <hca@linux.ibm.com>
