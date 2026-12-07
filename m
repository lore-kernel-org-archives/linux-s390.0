Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641698;
	b=07taS/PB5/H8luLZve1uAh68uzfC5IZ4iTfroI0x6SY4YGcW4dhaYiWdpZ72VnYcmP6t
	 SaM+cvH8UyvvVpH1QwuXKyNrLXcfh9KLsHkkjsdq4o+csEODUo4tqjWSYD5pFf6Vaddr9
	 WUyfyfQ3Bixvb3LsqZriN2wIzAMqcHi1yol4VxN5jjeKR6C0UH04uj1bTN00sVl6noKU+
	 SJaxvjwRbbz4mM5tgx7hZeK5AMrxZV1ZEAWkPqFXQ2D87faYH74vxIoWacq6djPvJn3Sg
	 jZHNf+geJWAe+lFiLwve4FjZcshGH32DmXP4N1WG7xVjy5yokhdF6eraJyyMYxEfiqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G9Gb9owhZ4B41x6mpTL7RIrTUd7JHH1i/SsVI6JcalI=;
	b=eheFOPCCijZBbcebCJHWpe7o/InKvCSX890puNcqDsRhzDdrQ/YTMVchSWNuEcnhKAOB
	 4dOEcdbd40kCIinOd8H/KBVPaJajw2F0yY8K/6EHjwlW9B/NOTH74Oz0XaMmBINzVDFn0
	 zdfPYrUAyAYNC47zcj7BwOw2CUMIkN0aLwfdWn8r+A7DYdFJpcTjDZj/zPVR76fPQC9Bw
	 BNcc/0EDKkTDfy5f3GhdRGHY0mtwolBpqRDXl6nMfNKHzP2PYSnDtDpg7ZOTsd8nCjGyg
	 YYG90OoDkDuGanb9DN5qw4Fs6qqJs4z1xLqKBdJS5WN5ax9ce/lWRBJdRYTR/5Pp4BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rOR2qH6Z;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EA6606A322;
	Mon,  7 Dec 2026 11:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EA6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rOR2qH6Z
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUUDd1898832;
	Mon, 7 Dec 2026 11:08:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=G9Gb9owhZ4B41x6mpTL7RIrTUd7JHH
	1i/SsVI6JcalI=; b=rOR2qH6ZplyZNjZij+aMTEZh/tOpMp5WOO2jRirM+JTm6N
	1eadct9CH/OVlesgdJtn6HgvkSwG6gJAAmc/QR3GCb5pbONhLo2LEW5OQ1at/jkF
	i+jI4fMzhkZ3+eIINBNeKp3Qxe5L9IQ6TlgmqBTbR9urQnc/h7FNtDQ/FkA6Y63+
	9Uqm8YWXfk/OYRyThHMKtjxY0I9wA9057IiDzLlM/6FuPURLwQoAYDoZUwcwldnC
	YYFKQrRAT/wC/0G5nV6bE/YMDU2hmY5g8zd+fxzOuMTyQSb2ulfT2leOT4yJnHxO
	oxqy0er/98UYE3dId6ML47bCwPfrIOwoPG22vtGg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c8d0r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:08:00 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYMsX2278323;
	Mon, 7 Dec 2026 11:07:59 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpmxuv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 11:07:59 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7B7w0833817204
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 11:07:58 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 64C655806A;
	Mon,  7 Dec 2026 11:07:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E57D358054;
	Mon,  7 Dec 2026 11:07:53 +0000 (GMT)
Received: from osiris (unknown [9.87.150.138])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 11:07:53 +0000 (GMT)
Date: Mon, 7 Dec 2026 12:07:51 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Andreas Grapentin <gra@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark <james.clark@linaro.org>, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/10] s390/irq: Add kvm_exit callback for arm-on-s390
Message-ID: <20261207110751.27838B6d-hca@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-4-a8387ee8a380@linux.ibm.com>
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
In-Reply-To: <20261204-host-irq-v1-4-a8387ee8a380@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b169390 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=bR5ME-Y4Ihnn1xjIlVkA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: nrm5hulePsZrk1ZcNmL-ZC2niE65CGKr
X-Proofpoint-GUID: gOvc5nAahCSgqdQsb2g0ip8a4an2SgLB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX+W++UC20pUvP
 vfmBF0hFq4qfohNUI4SpTaS2JPtuwVG1yIEtSli0+URoD9sCiFjnKEDAad4gB00gfsIEakeuZvA
 xAXiYNZ2xbXaAdhEmYzJ0oshHyLAhGY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX9sAlUj5gfFTi
 gHe/cLSMx18K5Bz1pcu2qfXXugeOD4Qci+1y21luA3XT9bZ0MUKRW7bv1v0/aVoyy+0PPGtHe9b
 dF4rGHBYiPvZM+NysKS69RPKmA3kwaUqFIvva+WznjddEF34uuPSGuuoY9yFELjs+BDlpaRzCc+
 yZtdhTPbMvRsLSM91+vq4hmaz1ymRrnNQLpxGsfp1VNKW+d297UhmPO3MGjsMSIcnABiWmsOBC6
 gomKyNPFwksiffq1Unf1z1ih69CMS0VsU4pt2D4/JiP1LFYrsrBQvs+1j82OapRvKxyDsnQkMf4
 aMZPxQ/MS4GvBfa45h/cGKJCd0Mkxujzy4KtvlAl2wE3PYt3R2N7/KBIgtxCRQ9SivOZEtvBf5b
 Q2TUK2aLKsMhXwdudUWmptt4oSftGGxm98C1FkI+1p0qZoP2riU4VwfVVCoI/qdHWIlYvmMy3pr
 JlG0kc/uZeQtKtIquUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1011 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

On Fri, Dec 04, 2026 at 01:09:16PM +0100, Andreas Grapentin wrote:
> From: Sven Schnelle <svens@linux.ibm.com>
> 
> Detect host interrupts occurring during SAE execution, fix up the return
> address to sae_exit, and extract the interrupted vCPU pointer from the
> stack frame. Pass the vCPU pointer to the interrupt handlers to invoke
> the new kvm_s390_arm64_vcpu_exit callback. This notifies KVM ARM64 of
> guest exits caused by external or I/O interrupts.
> 
> Co-developed-by: Steffen Eiden <seiden@linux.ibm.com>
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
> Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
> ---
>  arch/s390/include/asm/irq.h         |  2 ++
>  arch/s390/include/asm/ptrace.h      |  3 +++
>  arch/s390/include/asm/thread_info.h |  8 +++++++-
>  arch/s390/kernel/asm-offsets.c      |  3 ++-
>  arch/s390/kernel/entry.S            | 37 +++++++++++++++++++++++++++++--------
>  arch/s390/kernel/irq.c              |  9 +++++++++
>  6 files changed, 52 insertions(+), 10 deletions(-)

Acked-by: Heiko Carstens <hca@linux.ibm.com>

FWIW, feel free to ignore the Sashiko report about bisectability -
please do not add a pointless NULL pointer check in the hot path :)
