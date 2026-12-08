Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731002;
	b=fFGYNzqtP16GD57utXJ49g45naXsxVFXRVs4yOE00Ze8V+V5zdAN7Eb7UPercsLmryNl
	 wS4YzkYaz5kyygT4pXyCe2yLsDc9rPRmj/EqfxR9hJ0d2gvINB86ZlZM2IlvhaZLCL7hK
	 Nd3mmjcUG1LOPdmNIpcRjl6IjIcuI6Z3NQ7mbjv9sKmW/ugAxGgVNwfZgzNZMnTIlU62U
	 3GoDdzSAAyAarM2HWWjVdCInnYbFm66M5GBHoA6E0Vc8o7OczlF0cSnf8lnJfKJ3sAn58
	 H2HwCsxsaZvOcIZ7x3Cu6FSQ0EBAjncM8d86m1H5iil1e5iA9hP8O4XBgbIE6ZTAQUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731002;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5onv3NLf7Fzf7kYSoezFXLTPu7bqhiKHUOxfqXEWQV0=;
	b=c2OhfB2a+7LSsQq51vYEVo55p0Y0rx8agi+eG/5V+MglPfUcINZ7pTHlRcG5tDADGUzr
	 09CCgULwt5/3HgohZOaRo+zZB67I95oU3XyPpZr4hWZjrjXt2yMQO0BlVzMCL9muPRx1I
	 GURUah9s7ZZbyK5dbZF+RmuJn/H2O7R+t7oBo7J3L6om59VFpSxyaWDqraA4Toew22lw5
	 vvy0djs5JGeWeIry/jM2Jw7F91TuwKgf3+AxwmhP27hNJK/iPreQAkd7p9F8NZtH122Q0
	 VfBXYZfQmBk4IemxraSqxudAUSJkmiLg39hLDP0Fcc7wWRXygcAn+mLbJ75JQMChLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eNJpHRmz;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D04606A32D;
	Tue,  8 Dec 2026 11:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eNJpHRmz
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BUBgN3274835;
	Tue, 8 Dec 2026 11:56:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=5onv3N
	Lf7Fzf7kYSoezFXLTPu7bqhiKHUOxfqXEWQV0=; b=eNJpHRmzKRBp396ne1fHLQ
	i63OKWjhqmn2RF4BW4cxmEiYtOap+EI+1SXZbm4WIGZxHrsiKwpNZ7POgzxwBYgr
	F58VM2MuKhEp+Ms9F7xJMmjl0DC5X9in4+9kXnJenf3ri2BFuCjbjoi88hAA9IJc
	CqYlbPEQUUllAFt2M2vH1SC9/rJI1ogJ2BYXaBAQGW0/0rsFUhapC3BReBakZh2u
	8WAH+4m/m4FSrXLmt/PVwO3WsVVQ7Kqni7EPHpDgHmFI8WR7dg8NyUW7bXF0c5X/
	EfxG46EtOupSl2dzSk3e/U8R6S8GGNONot26BMLNtTYg5AuJOkuJ/J/xcdaVXHew
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qnxeb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:56:24 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BYLx7979475;
	Tue, 8 Dec 2026 11:56:23 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeha5a8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 11:56:23 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8BuM8216712446
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 11:56:22 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0796458058;
	Tue,  8 Dec 2026 11:56:22 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5C76C58065;
	Tue,  8 Dec 2026 11:56:17 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 11:56:17 +0000 (GMT)
Message-ID: <12dd66c0-ab40-49f2-9670-6fbcce88a3c9@linux.ibm.com>
Date: Tue, 8 Dec 2026 12:56:16 +0100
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
Subject: Re: [PATCH 02/10] s390/sae: Add sae_entry and sae_exit symbols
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
 <20261204-host-irq-v1-2-a8387ee8a380@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-2-a8387ee8a380@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: zj_KkdH3rgbm4BKGaBjeYrhljBYhoR-p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX9A79mU4ALFjT
 mNkx5EN8VaUJryGfPGvmNMA8go24MURXVA3rhNc2ksSj8YFJuGKexPMjajmMrI+DIwBsHDY0Ang
 iFiHP8RCynwYhvcM7mGGx/5rpJiWTGsibcTbXi7Fo2PXHLexXQp0COecfHqMsBIgC1FmDRcnEOZ
 u83EURx7hUP1aUZx9eoA9Bk9/AZHo/AyiTtQTrnui3qiVtbQY7qqdFMyO73ZEeqNU9ftP3b/tAr
 d6GSukeyY92UUhwDf/u5ImqvI51kXTYSMhAS9wrekhx6jz0u5DPs46qrOAxXtoem6iDdGP7zDc7
 U9DvEqS2HlDgf+NdfFOENJz6QgK/Zdq8N5tmJv2vpovsdepKOyYsbhtq2BTh2D2kpgsmSkbT1Ac
 nQ/JbhNZMUn9vnxhbn1YWyzyEHCNW8G9qyalEsc9bAIVaMZTXpE1wkg3LM923YwtmN26Z3/9UaL
 rKt7qhmbxuxnHhw3Ytw==
X-Proofpoint-ORIG-GUID: YLWsV5OZ1Jbj3rUb0IeGbYbP7AAYuT0Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX3Yj7uBhF2zP2
 vYUE62O+uAtE90QgiVngWtf0OBe7pPFEKSLz5c7teG2JVSibzeQBC2sv+e2laAw0LwGQPe1q+kU
 VlZaEKWnxp+sXrkwa4tMXHS/JpXD6Sc=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17f068 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=f9P3V-sUuf8GtaFlG8AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1011 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038



Am 04.12.26 um 13:09 schrieb Andreas Grapentin:
> From: Steffen Eiden <seiden@linux.ibm.com>
> 
> Define sae_entry and sae_exit boundary labels in entry.S around the SAE
> instruction and declare sae_exit in asm/kvm_host.h alongside sie_exit.
> This allows interrupt handlers, machine checks, and perf to identify
> when the CPU was interrupted during SAE guest execution.
> 
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
> Acked-by: Heiko Carstens <hca@linux.ibm.com>

Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>


> ---
>   arch/s390/include/asm/kvm_host.h      | 3 +++
>   arch/s390/include/asm/kvm_host_s390.h | 2 --
>   arch/s390/kernel/entry.S              | 3 +++
>   3 files changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/s390/include/asm/kvm_host.h b/arch/s390/include/asm/kvm_host.h
> index ac3440a617c1..e689abac5b32 100644
> --- a/arch/s390/include/asm/kvm_host.h
> +++ b/arch/s390/include/asm/kvm_host.h
> @@ -9,6 +9,9 @@
>   #include <asm/kvm_host_s390.h>
>   #endif
>   
> +extern char sie_exit;
> +extern char sae_exit;
> +
>   #define PGM_OPERATION			0x01
>   #define PGM_PRIVILEGED_OP		0x02
>   #define PGM_EXECUTE			0x03
> diff --git a/arch/s390/include/asm/kvm_host_s390.h b/arch/s390/include/asm/kvm_host_s390.h
> index f7802600b3fb..6fc38813bac5 100644
> --- a/arch/s390/include/asm/kvm_host_s390.h
> +++ b/arch/s390/include/asm/kvm_host_s390.h
> @@ -701,8 +701,6 @@ static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, unsigne
>   	return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
>   }
>   
> -extern char sie_exit;
> -
>   bool kvm_s390_pv_is_protected(struct kvm *kvm);
>   bool kvm_s390_pv_cpu_is_protected(struct kvm_vcpu *vcpu);
>   
> diff --git a/arch/s390/kernel/entry.S b/arch/s390/kernel/entry.S
> index 14dea207b30e..8ef6fc13fc08 100644
> --- a/arch/s390/kernel/entry.S
> +++ b/arch/s390/kernel/entry.S
> @@ -258,10 +258,12 @@ SYM_FUNC_START(sae)
>   	stg	%r3,__SF_SAE_BLOCK(%r15)	# save sae block for perf
>   	stg	%r4,__SF_SAE_VCPU(%r15)		# save vcpu ptr for interrupt handling
>   	stosm	__SF_SAE_IRQ(%r15),0x03
> +SYM_INNER_LABEL(sae_entry, SYM_L_LOCAL)
>   	.insn	rre,0xb9a50000,%r2,0		# Start Arm Execution
>   # Let the next instruction be NOP to avoid triggering a machine check
>   # and handling it in a guest as result of the instruction execution.
>   	nopr	7
> +SYM_INNER_LABEL(sae_exit, SYM_L_GLOBAL)
>   	stnsm	__SF_SAE_IRQ(%r15),0xfc
>   	LBEAR	__SF_SAE_BEAR(%r15)		# restore breaking event address register
>   	lmg	%r6,%r14,__SF_GPRS(%r15)	# restore kernel registers
> @@ -274,6 +276,7 @@ SYM_FUNC_START(sae)
>   	BR_EX	%r14
>   SYM_FUNC_END(sae)
>   EXPORT_SYMBOL(sae)
> +EXPORT_SYMBOL(sae_exit)
>   #endif
>   
>   /*
> 

