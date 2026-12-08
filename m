Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734253;
	b=IAn4TXHHSS5Kri8gVvm+cbPkKX6FgmCoetVHfdabmPBPz7VfaYoQ+MYI8PVGJNFUJpQl
	 RHhHyrp/oW6Jrs4zcNwVOfNKe5ZPbZ3O8ifXtU3nS9vWVgyDeVvYOIiLQHOA+jxh/fb8E
	 uCLvkpwQEzylraXaZb8i/VhBElL7sN+h8VpqcePMlP+QpsmWpsoYZ9BK7IMmDYX+7WG4q
	 pTn5bh/ZWUCr80ZK2iygS6hLgYUuHAcHsBNt0WQ7If2El1AOkYddEodikaZPt9u3Q84/G
	 L0P83Sfs8yBFmQM483HBhzhWgQ0xfVhXVajWV8bdL08r7SLd7RqIBZndkdCTk9/yH2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734253;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b65RgylKplCIkiIgvB1Y1QQPf/CLo637GwXn0m7GhOw=;
	b=3UV6cmyWJ1Fx+TtX23NV6M1AiHcBls3qDnCHUxiKVoz5xrQhGBgWRkU9Ij8a0Iul7AWP
	 D39RlxmQ3sOiQA8slPwRm3m16YB1aMhqfTO198ASM5SnuDz5w0m6T2Sw2kDIVFXowXqzK
	 aap9UQbkuLT1yDb7OpAbCbPxk2tdorT2IFf7uBvlgA4PqR1u9GjYCCRzik3+j5rWy+LmL
	 jbekHpUxreM1ue/7Wvw35HooPQNR8bup75+c4arhwqbQcmoeGmwwH8wcivE/NmcAIrGi2
	 Xc9APWyk03h3HLKCbdX5XKWuy5mHAgzJGt+gJhpag4YeWT91/lPWM+xWGK84f4Quf5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="LxdO/CQN";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC087606A31D;
	Tue,  8 Dec 2026 12:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC087606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LxdO/CQN
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CU88q3394827;
	Tue, 8 Dec 2026 12:50:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=b65Rgy
	lKplCIkiIgvB1Y1QQPf/CLo637GwXn0m7GhOw=; b=LxdO/CQNlHwnU7pWHJr7iT
	wwvQGtUqQLiFOkr3WdlNNTwVVDh+/rXlEEfwVrs7obYw4/4aC0zqMYjReAAonMbQ
	S7iY7Ip6iddjivyyLCzvrl79AaGWhw+7HEImDYNgabaENUo/AWCq0N9BcMWiKhvY
	Oq/3WgPQVv1OlRqG+EH9U8HdCRS7csqQvK+vCiI2ElqgtXMD5yxPrtOJgVIzM3kI
	E4oVdLt5XaFwP+uaEzxjlRQFBWiqBYbeKgeyIDax9OX2JbH/5o4okBtmvnnG3Haj
	blkztI/yGrKH/fuWU20j5WotqsJO4Kb8XQkSLPTex8iJhH6+0LfjBUBvQWjdMF2g
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qp4a9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 12:50:29 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYSoM1365738;
	Tue, 8 Dec 2026 12:50:28 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee280tvd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 12:50:28 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8CoRQK24642100
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 12:50:27 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5CBC458063;
	Tue,  8 Dec 2026 12:50:27 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D474158062;
	Tue,  8 Dec 2026 12:50:22 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 12:50:22 +0000 (GMT)
Message-ID: <beabb0bd-d139-41d3-95a6-cbb3d3d9b05a@linux.ibm.com>
Date: Tue, 8 Dec 2026 13:50:21 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/10] s390/sae: Prepare handling host interrupts during
 SAE execution
To: Andreas Grapentin <gra@linux.ibm.com>,
        Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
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
        James Clark <james.clark@linaro.org>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-1-a8387ee8a380@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-1-a8387ee8a380@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: fCkks0MhYJCIVwC59egkrIjk7aNZsgUK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX80e4LQ+MCJwm
 h+zNzFG0EgNr3u7HHdXXlLNQXO/Ekwod28ZYxbPCXEk4YxgMGztAgndxmDY9uOUZw9EriHS65z4
 R/idkQopgONM0ty2u3uoPgSOonkxxzmv8uTNaowJh3QrEwyTrVRHRn1onTDtSUR6l3KAjWL/oRo
 l6YqNk+J99LwP3yBd1qF6B6AxfzGlpkzz59a8XMdlJeHTIQqgBl2zl7+vQZdN0/KsD1YpB7omTy
 62WViOhaL4GEN8xIhRvjfrGV7HOObvvYpv9T5HKovKypBIr1q+DgCGx7sljftmVo7OCWQ7J+kqP
 OJsA9QA9o/69Fwxl/HuYgDD6O7B/yfWZTHuvtwPo/ZB2El9Z00VS/EdlmN9nQ0rqZfgQ+9oUoSs
 XVT1IR3YaFLcK42wU+M8lmvSQGP22psbDqybyx4c4igCwJHceaxFogCe3Ps3A0EtfDNLCdvwRPR
 m2PwetVsq1zJ5SCt+6g==
X-Proofpoint-ORIG-GUID: eu4c9qXs_S4odpisxX68bviT9V7NEgFP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX4ih927RYmEHn
 T+yABNphFlkR6n2ZyGWWmPCPAM337uPuwhd0d7PwvDfxhEl5monVJF1YXhqTmylPeF9ZMvebu/P
 wuyhi52OIDkyJnrtpKKMWdK2MDD6pTw=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17fd16 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=017TaHLX2jB1E5_-2WYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080042

Am 04.12.26 um 13:09 schrieb Andreas Grapentin:
> From: Steffen Eiden <seiden@linux.ibm.com>
> 
> Manage the host interrupt mask directly in assembly. Remove the
> temporary raw_local_irq enable/ disable workaround from C code to
> prepare to eliminate entry/exit races later.
> 
> Add a pointer to the current vCPU, SAE control block, and an IRQ state
> slot to the SAE stack frame. The vCPU pointer can be used by s390 kernel
> handlers to forward work to the arm on s390 module. The control block
> can be used for correctly handling perf events for SAE guests. The IRQ
> stack slot is used by the stosm/stnsm instructions to enable and disable
> interrupts around SAE execution like SIE does.
> 
> Co-developed-by: Sven Schnelle <svens@linux.ibm.com>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
> Acked-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>   arch/s390/include/asm/sae.h        |  2 +-
>   arch/s390/include/asm/stacktrace.h |  3 +++
>   arch/s390/kernel/asm-offsets.c     |  3 +++
>   arch/s390/kernel/entry.S           | 11 ++++++++++-
>   arch/s390/kvm/arm64/arm.c          | 18 ++++--------------
>   5 files changed, 21 insertions(+), 16 deletions(-)
> 
> diff --git a/arch/s390/include/asm/sae.h b/arch/s390/include/asm/sae.h
> index d1b9af770108..fd3f042fb497 100644
> --- a/arch/s390/include/asm/sae.h
> +++ b/arch/s390/include/asm/sae.h
> @@ -9,7 +9,7 @@
>   #ifndef __ASSEMBLER__
>   
>   /* defined in arch/s390/kernel/entry.S */
> -asmlinkage void sae(phys_addr_t sae_block_phys);
> +asmlinkage void sae(phys_addr_t sae_block_phys, void *sae_block, void *vcpu);

Nit: both new parameters are void *. struct kvm_sae_block * and
struct kvm_vcpu * (forward declared) would let the compiler check the callers
but I think we fully  control the call sites.

So
Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>


