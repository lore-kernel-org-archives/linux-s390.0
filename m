Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995786;
	b=QxtvhpK9eMKeiTl0lF9suioikji0/WXQy00cWNH9sGS387CZ5ZglxqB/uoTLYR47YGe9
	 2/unkaamg0EbnBGFVQJJ7EPQKoZncMRTiVIvUJrZrVR34eDWw9Eb6OP+UKg6eDhO7oGdy
	 ceAgqp3i83KGt9CTwWxyNV4i/BJg+PYMd2IPUiwRcUwuhUsvHOAbbHgTEoX7AmQDWJtgd
	 pfDu5HwvYw5Wwln4Ebd+3kkg6mo9jJWZRHThIvuKs/rpM5UTNrZa2oGZ9UsAqM8mszSxn
	 /BaGsfh5mx3N54mbKJL/LsLcRO8Y9DHMojuhtGKFf/AS+DSZU2YSDHXQgRL52NChd6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yb3OiCB9x8jXKVI2zyJrg3sWgXk6HQdcvZcwJn6pPk8=;
	b=4VPnywN2pEGxbhP9NjhCww+LsQiLa2rPwwMeU7LXzZBKHYcVDGAn32FUjx4M2a+/jV+o
	 cjIgm9aS7gwVlNmSbZ8OeZaMr1VmU/5HXY38RTPSRfNIZZ0xNxcZLQ1djCOuaJ6DCv0Zb
	 WmsSlw+i/HT60vNtyOQ7IeWz4gvscmmLtUVmxzhiNwRWc5z1bbxRAZFmsci5gEPoWC8pB
	 L4YBJieRvplXv/J4NRQ4NttfyMsdoxGlB3zxiKj8Ldtru3uojFzYn5KV5R2d2mpxVAhkE
	 5OCLvaHKUEfccGGllec5ZwSAdeZiqwVKPISlGeGNtOWQvz9jGfvpx/1jTpOuJXf7yzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hnIrVQWH;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A62606A31A;
	Fri, 11 Dec 2026 13:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hnIrVQWH
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90ER1925699;
	Fri, 11 Dec 2026 13:29:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=yb3OiCB9x8jXKVI2zyJrg3sWgXk6HQ
	dcvZcwJn6pPk8=; b=hnIrVQWH3CdP163tgZCcrfpehKV4iKjRc5BVUDnQ/Tweft
	xHgGwxASvtHB4i0rpgZQUe3BiX2I1SHKWQBinDLj4U2oYI91rSb1Vptkh7WdY4lt
	Io3XmuPMR3L0wobjYBblcmgFp2CTdzlLmuvIeqgzwGTxhTEgfX95XkTugPHy7F7s
	P7RvW3Le/e5w7sQb+j7d/jOqEQEcHpuBRdX5QpTjDqWTYWDZjNtIsx3Xm+JLh0PK
	CjRMG1IquXjF+26O3qA8TalOIvOF5aDq7LMLFuYNoA9vbxRfQ62ghHWPwZYACU3h
	Gn9F7CVMqlWzHDCsKNgJfROc1wzHL+CelLs6rzvA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4f6f8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 13:29:43 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nIXX3318956;
	Fri, 11 Dec 2026 13:29:42 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jg8vb1tku-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 13:29:42 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBDTfr914090790
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 13:29:41 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3184E5805D;
	Fri, 11 Dec 2026 13:29:41 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3ADC35805A;
	Fri, 11 Dec 2026 13:29:39 +0000 (GMT)
Received: from osiris (unknown [9.111.26.166])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Fri, 11 Dec 2026 13:29:39 +0000 (GMT)
Date: Fri, 11 Dec 2026 14:29:36 +0100
From: Steffen Eiden <seiden@linux.ibm.com>
To: Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, david@kernel.org,
        frankja@linux.ibm.com, borntraeger@de.ibm.com, nrb@linux.ibm.com,
        gra@linux.ibm.com, schlameuss@linux.ibm.com
Subject: Re: [PATCH v1 7/7] KVM: s390: Fix noinstr for sie64a()
Message-ID: <20261211132936.1087845-B-seiden@linux.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
 <20261210165233.277957-8-imbrenda@linux.ibm.com>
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
In-Reply-To: <20261210165233.277957-8-imbrenda@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX+3AxhTBIDYG4
 9LEpjyPGnEDp8WNl4zl+f6/1SBQIth6PQG+SRFVtJ4gK+hrtHptMwkYZI7RwDMJcb9tMjnAdIgh
 QmUdg+UCM/o0FpU4/P43MjlEl/AYBgcgSNUukdP0D5LsWtrtYTb6TYfcEFxsPN9sVGspcAp6W2/
 84GoHBDHEZ4Q4t81l6gxfjO0cJtK1jwGTzb+3GtU2siO9DnI5LvTGjtdgvjknSDS5vtcXb9rto+
 GEycRN9KXb4X5lfaZUBqFBX5zxrC4oxnUtiH8gC1t/2EvxQHHD19AlQ/fbEtB/ov2h4cLS0+GiB
 rnE/4SB90MQhy2ekc7GDSehjbQsWB6dEGVRdTy3NRLv02akswBvqyre6R0JcYnBbnP3Xf6IWN0O
 Hbby8GrMD61Ln1pRoKAbh80Zg6p+p+eEfpUZbZvk4HM5wWBtCsH23+/WdGHTsVlhMHV3HDe8kJH
 E4q5xzsKWZTRqFMJ4DA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX3I3o8fCCbumT
 7+zt33qu0KhIkB7qng0oewuhTNGT+1xo8lvPnzXbVOIr+MoovSs7nc6YFa9P4DlyyIE9WMPY0lZ
 DtokHJQSgKugKLJMAJwbadDiAAFaokA=
X-Proofpoint-GUID: 8Pk6yAEYqiE5D61oZ0H_LqZvrp6EsabJ
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1bfac7 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=XBooYQPg_2egw_3BfyAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: 8Pk6yAEYqiE5D61oZ0H_LqZvrp6EsabJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On Thu, Dec 10, 2026 at 05:52:33PM +0100, Claudio Imbrenda wrote:
> The sie64a() wrapper for __sie64a() converts the virtual address of the
> state description to a physical address using virt_to_phys(), and is
> called by kvm_s390_enter_exit_sie(), which is marked noinstr.
> 
> But virt_to_phys() is not inline, is not marked noinstr, and calls
> common code that is not marked noinstr.

FWIW: If I read the code correctly the later is only the case for if 
CONFIG_DEBUG_VIRTUAL=y

> 
> Fix by passing the physical address to kvm_s390_enter_exit_sie() as
> parameter, so it can be evaluated with instrumentation.
> 
> The wrapper is now useless and can be removed, since __sie64a() is now
> called directly.
> 
> Fixes: 57d88f02eb44 ("KVM: s390: Rework guest entry logic")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>

Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>

> ---
>  arch/s390/include/asm/kvm_host_s390.h | 7 +------
>  arch/s390/kvm/s390/s390.c             | 7 ++++---
>  arch/s390/kvm/s390/vsie.c             | 3 ++-
>  3 files changed, 7 insertions(+), 10 deletions(-)
> 
> diff --git a/arch/s390/include/asm/kvm_host_s390.h b/arch/s390/include/asm/kvm_host_s390.h
> index f7802600b3fb..c439bea102b1 100644
> --- a/arch/s390/include/asm/kvm_host_s390.h
> +++ b/arch/s390/include/asm/kvm_host_s390.h
> @@ -696,17 +696,12 @@ void kvm_arch_crypto_set_masks(struct kvm *kvm, unsigned long *apm,
>  int __sie64a(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *sie_block, u64 *rsa,
>  	     unsigned long gasce);
>  
> -static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, unsigned long gasce)
> -{
> -	return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
> -}
> -

This would be a good time to rename the asm function to sie() (or sie64a
if you really want to)

	Steffen

