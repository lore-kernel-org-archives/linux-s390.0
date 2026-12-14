Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233448;
	b=jlY41hTxcA2BVOSUc1aoCmBXf0MJBwaHG2PzFP3hLEzr67XQ+0RtE2DqLZP7OVqnDC+C
	 mqMNnCmC8H8RIvlBm6QAAsPFY3wh1BTvCWa/SpOkGPIYpG4b4egj8cMEkMnHxutwY7jcG
	 igl+fCQ/UM+xflirXRFHiULFhkp5sp/0hiM/P9Hvxs3Lao5HtXcy8c3w4UdaGRkmPH/Q8
	 ykIWaxUWXSN6gccaiAGDo/VJHRFGnzS6fgeUmr54+wqzG3sCSpcqF/bgoNnSejLKW0xKQ
	 ZMVyo6cM6H+pfgjpv/nigDXZxXAVCvKJDCJMU/zKeINNedKEW6LbmhHqDtcMGucIBPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yi8+LalM+OMeL8nAYxRh0GTnHM44ZHWrRMhemYsu2XE=;
	b=3vSg7bWJ1Ft8A058Lpy0lpamr7e7qbNci3aaY4Hbl1mDbg7Ls5eTGde/clRVxhHEH9pv
	 QdZ3Mm9iIHVHi8hBL638POYiI6dri3aN8c/RwFT2jJBj/Nkade0Cwd/QPTUlTvIvrzenk
	 H9XEjHmeO0oXlT2uhe+D935XVUJEQ3VqC9+tMHRMYql4gkmxfy7DMM+j1TAC2vBtAcfxp
	 UMfCuHYzOnWr/OQbG0vx6dxYyiqoM1ClqBosWuwUsNmakMqlRy7KxdUjURmvUc81bvmXS
	 6qo7wsXEEwPoW01zAFjI9gx8FeXMJiRudlWcU9LMQwtWMgTGgI2bg565ES3xgYCytIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y+wgGY93;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461C0606A329
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 07:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 461C0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y+wgGY93
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UZS1901026
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 07:30:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=yi8+LalM+OMeL8nAYxRh0GTnHM44ZH
	WrRMhemYsu2XE=; b=Y+wgGY93PkXqQyYt4dqyvZwMNSrRNsEOBqSDyUCD899Loz
	2EvKrdid0N/fUbrBuaMdJ8NFSvalZFutuMJJortNTEFL6df0TW7IUJpy3ADCUWrm
	iOnHa0OjjDn5isg+E9CD4NkEUqc1uOzwESDzUC9CIA/kE+zgNKdcJVOLsB7EMVTH
	N2Dxj9+l8FG+nAymt3v5KaWODA3joyjcav06kVWDYaIB5hXSgxZ/eoMgqKdcMvWv
	2p1a8e2EVFc36imtmxjboGS7yyOsrwFQluu7odljhAPgCodYEezGV5Rx5lrrb99C
	eZ3AJ5Ke8wr9w3FY4xhpcsjQLuJz4OClko4kz6NQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw01hv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 07:30:46 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3nIbj3788219
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 07:30:45 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvc292-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 07:30:45 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE7Uifq28246536
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 07:30:44 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 45B3E58060;
	Mon, 14 Dec 2026 07:30:44 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D7F1158056;
	Mon, 14 Dec 2026 07:30:42 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.155.67])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 07:30:42 +0000 (GMT)
Date: Mon, 14 Dec 2026 08:30:37 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Ilya Leoshkevich <iii@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        linux-s390@vger.kernel.org
Subject: Re: [PATCH v2 1/2] s390/alternative: Define ALT_INSTR_MAX_LEN
Message-ID: <c2ef5490-d373-45b6-a153-2f1f9a61d317-agordeev@linux.ibm.com>
References: <20261210172735.355391-1-hca@linux.ibm.com>
 <20261210172735.355391-2-hca@linux.ibm.com>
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
In-Reply-To: <20261210172735.355391-2-hca@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1f9b26 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=vZ5s7cKhAAAA:8 a=uU0IEU0G95CocksjamYA:9 a=CjuIK1q_8ugA:10
 a=WfmVMqrgnnUGLONijafx:22
X-Proofpoint-ORIG-GUID: e3ELOuWMxgmaxeshSDFqUAIQzRpt33zT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOSBTYWx0ZWRfX/F7Wonsz3Vsc
 yI8qIkwbRJ817gJPAZj8blEy/j8Nliqj4KS74OBE4Zfm47XTPxVPtSMJKuNrVsn5TD9pDI/l55z
 0yruhr4QKFPYzWla+ClwzvWbkBXJ6NU=
X-Proofpoint-GUID: e3ELOuWMxgmaxeshSDFqUAIQzRpt33zT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOSBTYWx0ZWRfXwscsLbxVSJfa
 hRexu459PLr7aY5z+2j5ZVktGS5g4gALqxDoknQD4qVo+MGhO4H5RbChz6aBe6Yl5MltqJUoj1u
 or06d6g1KUlg6aVF9v+RxjVGNFU5gwzuxMm4KlwDLioj3zEKscgr+ATUCvELlYfH691WG28KPPf
 JF1xz3tmYhUqfUUDgj0v4UpuZDmlucSk/H4aDPKD0MT+tiPbJ4L7ORMz3w0nzScf5iREhioDIkw
 CH7F0xN8KF1SWoBkrL1AcGXEY837IGHRgrJz3c1Rh5FceaMqv3i0iit/g9bSi0LUmlhU5q8eHxH
 g9KuG3pM9h3WxlN795BMaqwkSkS6f25yvTZW87V6v86xNpjMczAF8ZhkXnP4Bf8fERjaPmx/6li
 8ZZ83mShSH4Kx16S93Dwx5Lo7gg+66ml4GwGIxBa6WTbhknnx2TAnlWe79xozuFZCIygaDOG8f4
 JW3uQuIaWMe9cGuIDqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140029

On Thu, Dec 10, 2026 at 06:27:34PM +0100, Heiko Carstens wrote:
> Define ALT_INSTR_MAX_LEN as 32, which is slightly more than the length
> of the longest existing alternative, and enforce it at assembly time.
> 
> This allows to use fixed size buffers when alternatives are modified
> before patching, which a subsequent patch needs.
> 
> Use it for alternative_dump() as well, and fix the loop guard so that
> the last byte of a maximum-length alternative is not omitted from the
> output.
> 
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>  arch/s390/include/asm/alternative.h | 6 +++++-
>  arch/s390/kernel/alternative.c      | 6 +++---
>  2 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/s390/include/asm/alternative.h b/arch/s390/include/asm/alternative.h
> index 1c56480def9e..448397991b11 100644
> --- a/arch/s390/include/asm/alternative.h
> +++ b/arch/s390/include/asm/alternative.h
> @@ -51,6 +51,8 @@
>  					 ALT_TYPE_SPEC << ALT_TYPE_SHIFT	| \
>  					 (facility) << ALT_DATA_SHIFT)
>  
> +#define ALT_INSTR_MAX_LEN		32
> +
>  #ifndef __ASSEMBLER__
>  
>  #include <linux/types.h>
> @@ -122,7 +124,8 @@ static inline void apply_alternatives(struct alt_instr *start, struct alt_instr
>  	"\t.byte " oldinstr_len "\n"		/* instruction len */	\
>  	"\t.org . - (" oldinstr_len ") & 1\n"				\
>  	"\t.org . - (" oldinstr_len ") + (" altinstr_len(num) ")\n"	\
> -	"\t.org . - (" altinstr_len(num) ") + (" oldinstr_len ")\n"
> +	"\t.org . - (" altinstr_len(num) ") + (" oldinstr_len ")\n"	\
> +	"\t.org . + (" oldinstr_len " > " __stringify(ALT_INSTR_MAX_LEN) ")\n"
>  
>  #define ALTINSTR_REPLACEMENT(altinstr, num)	/* replacement */	\
>  	b_altinstr(num)":\n\t" altinstr "\n" e_altinstr(num) ":\n"
> @@ -199,6 +202,7 @@ static inline void apply_alternatives(struct alt_instr *start, struct alt_instr
>  	.org	. - ( \orig_end - \orig_start ) & 1
>  	.org	. - ( \orig_end - \orig_start ) + ( \alt_end - \alt_start )
>  	.org	. - ( \alt_end - \alt_start ) + ( \orig_end - \orig_start )
> +	.org	. + ((\orig_end - \orig_start) > ALT_INSTR_MAX_LEN)
>  .endm
>  
>  /*
> diff --git a/arch/s390/kernel/alternative.c b/arch/s390/kernel/alternative.c
> index 8efd2165692b..8d1271abdaa1 100644
> --- a/arch/s390/kernel/alternative.c
> +++ b/arch/s390/kernel/alternative.c
> @@ -35,14 +35,14 @@ static struct alt_debug __bootdata_preserved(alt_debug);
>  
>  static void alternative_dump(u8 *old, u8 *new, unsigned int len, unsigned int type, unsigned int data)
>  {
> -	char oinsn[33], ninsn[33];
> +	char oinsn[2 * ALT_INSTR_MAX_LEN + 1], ninsn[2 * ALT_INSTR_MAX_LEN + 1];
>  	unsigned long kptr;
>  	unsigned int pos;
>  
> -	for (pos = 0; pos < len && 2 * pos < sizeof(oinsn) - 3; pos++)
> +	for (pos = 0; pos < len && 2 * pos < sizeof(oinsn) - 2; pos++)
>  		hex_byte_pack(&oinsn[2 * pos], old[pos]);
>  	oinsn[2 * pos] = 0;
> -	for (pos = 0; pos < len && 2 * pos < sizeof(ninsn) - 3; pos++)
> +	for (pos = 0; pos < len && 2 * pos < sizeof(ninsn) - 2; pos++)
>  		hex_byte_pack(&ninsn[2 * pos], new[pos]);
>  	ninsn[2 * pos] = 0;
>  	kptr = (unsigned long)__kernel_va(old);

Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
