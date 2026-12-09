Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826211;
	b=U6MrkYHTC3G5+Vod30lZpsenrSGiNL1+aTtTqheEZa3j+MUqQsgXlfPt9ukqLS9DterC
	 lnrWekCxxQN/RhIWpRsje69N4kxzds6wGjDEdjN/haIb5NstSTu+kY6/Xd2DPNlm2B2bd
	 Rkz9qM9fzNGy9aZuczMh2L1q4SvB+/X0/p+fBcGczz1bUhB/GfklfgnHR0GBupbqxaGw9
	 yiRzkgH1E6zmdzS8PKbyw69XllwPt4Dl+vE1AR307ylg9PKkeCQbidH2zqA8/srAna3Sz
	 OUpVsHIN0QroAGFkJSwY9KDpz33ixfs5cIjqlMz9VoNGGQKwGT6JMxwK75V4Qz7ZVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oAYlDzhQbIde3llCKb8pVClJLF/uodTtnX+cBthlqd4=;
	b=yuQDaA8V4nuN9JR7QMIqk0DWqAOBS+a/RQah79hhFmy7tnqJO3IWlZnMzEZw80+bmeB9
	 C7EaN4XbVv5srjq4KfCivJIzu1CjrRDzDWbDxKIZeCEkUMtWfDwpatw2dgkGMA217Gpp1
	 J89fH0Cvqm9qtDqV2bN+lAeUkaULiD3Rz6hmYoySoEYUNtDzuLWjoFAxmGSZ+wDi9GS7F
	 hULrulz5mVWe1C2kbJBejVyswoy3qwEXdKfH+yAuZGUHwqtzs7HQN3nUdAK4HfmLede5O
	 KOOo2H1MUzK0kCd9GocZT9yak+G9tHa6EeXDlexgWREobeuu73SFZmCPPhkF9E3PWfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A1lfyGz+;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248BF606A688;
	Wed,  9 Dec 2026 14:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 248BF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A1lfyGz+
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AU9gc1844317;
	Wed, 9 Dec 2026 14:23:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=oAYlDz
	hQbIde3llCKb8pVClJLF/uodTtnX+cBthlqd4=; b=A1lfyGz+v95Pioy8COjTCo
	dvu/32Hx/+A0XaRu4TTj+apGGT5B4HV5cheZAosBunj2JvZ34ahc1+Ua+kEsxWJV
	Ecw/gdGjMXjC/A+h4kE7GMkXbGGfdzpUvuRdDymIN6YpRuttVK5gb8Vq7O+fApAU
	8E0FUA+2VgSH2wQZJg9Ya/s8jSuAhzpMpfgRksXA7eiMe/CNws3wKZue4zpS9b5r
	5VFYUTTEwHtxqOtYA4OYg6s6Px0qXnwy/vaQft0hkh1wPTpkQG0vqot1l44jujmX
	AmJwjvQJVxqRc4BCJDOKY4LKOeVnPoyAI1R9jD5bE0L4Lk7OqZ+HYrFbXDUbJzuw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qv24m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:23:28 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYHMp1284973;
	Wed, 9 Dec 2026 14:23:28 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjn8e0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 14:23:28 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9ENRnJ30868038
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 14:23:27 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1688F58059;
	Wed,  9 Dec 2026 14:23:27 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D2B5B58057;
	Wed,  9 Dec 2026 14:23:25 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 14:23:25 +0000 (GMT)
Message-ID: <64d48b8c-9b0a-4b84-bbb3-a19b4d03c069@de.ibm.com>
Date: Wed, 9 Dec 2026 15:23:24 +0100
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
Subject: Re: [PATCH v3 2/5] KVM: s390: Fix race in handle_essa()
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
 <20261207170946.56593-3-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261207170946.56593-3-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: vu-jf8-HzFLU9uoR05W5SVBXhcf08Fi7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfXwvlRzcGmMoIU
 7MfR5ddd5Aa0uSHyJSN4ttO97+wtaljdx7e0qeAowvd2WBGTgC+S/ayUQT28nFiuDgyxmESgnXV
 Ck9HeKnZcU0JW82I1sxJH8RMbdx1tJ6DNNT6N/cucluR6B8J4TuTQejBKDnlODqcGodhBaXAxfP
 SLZ62RFg1Hk+QGm93IplYXE/58MNY+aob7gDMfCtupMB5lPwtYN1NVViUbIhfjIG/lqydGvYLy5
 dfsOAheetmtLsR6NX/PIvwXmu/IrD1720CnIK8SUS6nCo28/gLRXzVyNxXi9OfVN+Va4Xq7Vct6
 zlQX1pyrgZtA8WfPwJY08ilApTMgIdZQl1qkgW7R5qcSvUF0cfo3KgxhYtcGZ+8LvqEEr18WZjr
 TkQ5SyEEFSg3U6libDyj+UarfWxx9crXxVWG/KguCxVBwgi6ekdEFK0Tyee2DONN3e4cztpXSzi
 Ek7YRVAxqwtXwIfDXGg==
X-Proofpoint-ORIG-GUID: vu-jf8-HzFLU9uoR05W5SVBXhcf08Fi7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MiBTYWx0ZWRfX9jh71qHTBXT8
 khnudMGAKsYFSPkR+ZGx9X5cB3VRx45FxRvoIIrSCaGZvcUkevhrA1xMlvKiIXO2hb5O1/0HHms
 x8GoJf7aQGnmScUNcTlrx5z49/5Iouo=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b196460 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=a9EfErbYQTevImo9HxkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090052

Am 07.12.26 um 18:09 schrieb Claudio Imbrenda:
> The check for migration mode was performed without locks. This can
> obviously lead to races.
> 
> Fix the races by checking for migration mode again after taking the
> appropriate lock.
> 
> Fixes: 6cfd47f91f6a ("KVM: s390: Fix cmma dirty tracking")
> Cc: stable@vger.kernel.org # depends on "KVM: s390: Small miscellaneous CMMA fixes"
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> ---
>   arch/s390/kvm/s390/priv.c | 34 ++++++++++++++++++----------------
>   1 file changed, 18 insertions(+), 16 deletions(-)
> 
> diff --git a/arch/s390/kvm/s390/priv.c b/arch/s390/kvm/s390/priv.c
> index 4b590c09240c..4bde27555a87 100644
> --- a/arch/s390/kvm/s390/priv.c
> +++ b/arch/s390/kvm/s390/priv.c
> @@ -1240,31 +1240,33 @@ static int handle_essa(struct kvm_vcpu *vcpu)
>   						: ESSA_SET_STABLE_IF_RESIDENT))
>   		return kvm_s390_inject_program_int(vcpu, PGM_SPECIFICATION);
>   
> +	if (!uses_cmm(vcpu->arch.gmap))
> +		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
> +
> +	/* Racy best-effort check, needs to be checked again properly with the lock */
>   	if (!READ_ONCE(vcpu->kvm->arch.migration_mode)) {
>   		/*
>   		 * CMMA is enabled in the KVM settings, but is disabled in
> -		 * the SIE block and in the gmap, and we are not doing a
> -		 * migration. Enable CMMA in the gmap.
> -		 */
> -		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
> -		/*
> -		 * If we are here, we are supposed to have CMMA enabled in
> -		 * the SIE block. Enabling CMMA works on a per-CPU basis,
> -		 * while the GMAP_FLAG_USES_CMM flag is per gmap.
> -		 * It's possible that the gmap flag is enabled and the
> -		 * SIE flag is not, so we set the flag always; if it was
> -		 * already set, nothing changes, otherwise we enable it
> -		 * on this CPU too.
> +		 * the SIE block. Enable CMMA in the SIE block if not in
> +		 * migration mode. In case of races, the ECB2_CMMA bit will
> +		 * be cleared again when KVM_REQ_START_MIGRATION is
> +		 * processed, before entering SIE again.
>   		 */
> -		vcpu->arch.sie_block->ecb2 |= ECB2_CMMA;
> +		if (!(vcpu->arch.sie_block->ecb2 & ECB2_CMMA))
> +			vcpu->arch.sie_block->ecb2 |= ECB2_CMMA;
> +


The if is not strictly necessary?
In any case
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>



