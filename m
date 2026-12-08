Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736727;
	b=1V9sD7EaCouBWeBD6L6Vx3Ve+dHkmYjbDTFHYIseghXS4OLrYTou8m7y2F6iwstlTLpa
	 YxQcgG6Ibi7/PPohWBjLaj3BcKQ+A6uJTe+uHpqCWYcD+VbjKaPqjMJVI04P6ViW82ilf
	 2ozEp5e41yN8gbQhDvXS6fuYKonfevFpeUlk5ZgH4Mi68bR+Xbh5YTt+NCQQfJDPWe/DJ
	 3E706RMEaUxWz38KQQ5X0+vmPlE4eZ5gJDgrn466cc6RlhD+ZWF5eRpRAPItqf+zw3B9r
	 IseOFTTIzjq+fBU4fq4zZV+2MkJPNnotPp0A5+u/cq5ZZxtL1TEquO5Om7xWR9dlfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:Sender:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VqgtieLCUk42EIhbwtCpq6gubdK3ofP+2qQ3SUm9ye8=;
	b=GV9pFpwa+78gSxx9hsMxQVQRbLcR756RwfuljSE27ub+uZa5B8wjCVXtYQtS3KjETtmb
	 ma5Fhr2xGyofb7WXjPgKria/CYIwBMYIbVXpeavNvws8rVnqpdz4H1trXCAVin7g4reUw
	 9lWJSmnQ2pETduOGynvEsuSHmUzAFLbIglsD7MnMI3HyHJEKn1mylRVQBcEkFGZM5egel
	 t5cGpMENQsGzFiWjhLkSF9VNeOfKnQgmWJSLuHUqz69BSDx4vaLv9xTI1FIogTJfFPGXo
	 mg3ja9klTDEJ94vdFQQiI3884S4QKPT76RpaPCLBCOaxQ470FyexDKjl3JD7iIroXOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hpieEhVJ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968E3606A333;
	Tue,  8 Dec 2026 13:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968E3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hpieEhVJ
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CUEtb3395022;
	Tue, 8 Dec 2026 13:32:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:sender:subject:to; s=pp1; bh=VqgtieLCUk42EIhbwtCpq6g
	ubdK3ofP+2qQ3SUm9ye8=; b=hpieEhVJWOZuzv25BXYJ3WhHl0d2+fIv1+OJOg+
	Seat1tOPTdemKMKbnpbbdHTjAZK6iXaLaCRA6fvN8CyFCKBvEYi7cZtvYC51N85B
	5Lee5uRBh9LykCgl/Epk6UXoGEgVK0DiYp7R5TG3Cr7E2KocIoWhbJC+uEcoc84D
	/LQvx/+cJo8BwpEgLIegV6cj3admK3jU5liq/y9+FIzoglOLd/WVPx5UO6+kJxan
	0Cq5GzQnFvIFUpISC/yNiI4v0CzJ8wUUU3Ih66Rgol5p204S2SB7se+LBBpv6Of7
	ho43E4YXTat/F78tKzfooMRaYX/FLl6bSkyniWIDj116hgA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qp9gm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:05 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CYKDd4030369;
	Tue, 8 Dec 2026 13:32:04 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjgjet-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 13:32:04 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8DW3Zd12190458
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 13:32:03 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8DB4258052;
	Tue,  8 Dec 2026 13:32:03 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5A34058050;
	Tue,  8 Dec 2026 13:32:03 +0000 (GMT)
Received: from vela (unknown [9.68.1.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 13:32:03 +0000 (GMT)
Received: from brueckner by vela with local (Exim 4.100.1)
	(envelope-from <brueckner@linux.ibm.com>)
	id 1xavIX-0000000057a-1Tf0;
	Tue, 08 Dec 2026 14:32:01 +0100
Date: Tue, 8 Dec 2026 14:32:01 +0100
From: Hendrik Brueckner <brueckner@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: sashiko-reviews@lists.linux.dev, Andreas Grapentin <gra@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: Re: [PATCH 10/10] s390/perf: Recognize SAE guests
Message-ID: <axgG0adK5Dbww-uD@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-10-a8387ee8a380@linux.ibm.com>
 <sashiko-outbox-249794@kernel.org>
 <eeaf2694-e111-4fba-8705-132f2c545e9d@linux.ibm.com>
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
In-Reply-To: <eeaf2694-e111-4fba-8705-132f2c545e9d@linux.ibm.com>
Sender: Hendrik Brueckner <brueckner@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: auiP8TnDkmndkq1l32iYUPIEMxI9jUng
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfXz6ugWbsXa1g5
 iOQL2pZMwHEolcm5u1MNz5KjKs75hkcd62Xni19mKQNyl0ko7XydB3FWiis3xHAhZWwJoRAN0uo
 qRDatDQD8Se74xcGHmiZ1x40o1150NQ9fxBOXZegngtqAVtRIcK6qKBUBOcnsHS51vazH8rP3Ly
 lyhp6Wd9f9bCmQ/5BTbv5kM/vJtdz0VBHminMRQwGI7k5he+lvEA81t8uNVF866goAUwnyxyaeZ
 j3Wr5AuLRR4JnmOrzagVDjvOqLGmQ64r7KGrqgASuBiUpF7jEUOFlzY+XgICzS9R44CVgl9Buzu
 eN+fjlyy2GO5P5E+Obrau6GK83Ax1MlPOQTFFnEoRENcZZzN7QuGay5di+pQT0zXbqX1QkmE5ob
 MXXKFfcRrIQmAeoGgNqOgAfssMRERECvd3LSCGbU3E0ouqKRdKYhywxXyrQwRTs654zqM1OwCSD
 WlY1o2h5MFMnbrXPgiw==
X-Proofpoint-ORIG-GUID: auiP8TnDkmndkq1l32iYUPIEMxI9jUng
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX2NGoFEnV5Sxs
 K5I2LH/pybOMQ8LdMyVp9bYRs/uyhzwgNTaF3JCSteLFtBXzf8jlG/Ct+02Qwy6ZAB5bk/Fn5vR
 /FCotVaaaJzEB8pEI1DxBCZBlCkNc+M=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1806d5 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=7iSd5rv7hWu_QYWj16QA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1011 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

On Tue, Dec 08, 2026 at 01:25:51PM +0100, Christian Borntraeger wrote:
> Am 04.12.26 um 13:30 schrieb sashiko-bot@kernel.org:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] s390/perf: NULL dereference of sae_block() in
> >    perf_arch_instruction_pointer()
> > --
> > 
> > commit 4b5d91e0d26617e654b0c5cf570e3076efc5d4a8
> > Author: Andreas Grapentin <gra@linux.ibm.com>
> > 
> > s390/perf: Recognize SAE guests
> > 
> > This commit extends s390 perf guest detection to recognize ARM64 SAE
> > guests alongside SIE guests, retrieving the guest instruction pointer and
> > user/kernel mode from struct kvm_sae_block.
> > 
> > > diff --git a/arch/s390/kernel/perf_event.c b/arch/s390/kernel/perf_event.c
> > > index 606750bae508d..00464fbe33ead 100644
> > > --- a/arch/s390/kernel/perf_event.c
> > > +++ b/arch/s390/kernel/perf_event.c
> > 
> > [ ... ]
> > 
> > > @@ -33,31 +34,64 @@ static struct kvm_s390_sie_block *sie_block(struct pt_regs *regs)
> > >   	return (struct kvm_s390_sie_block *)stack->sie_control_block;
> > >   }
> > > -static bool is_in_guest(struct pt_regs *regs)
> > > +static struct kvm_sae_block *sae_block(struct pt_regs *regs)
> > >   {
> > > -	if (user_mode(regs))
> > > -		return false;
> > > -#if IS_ENABLED(CONFIG_KVM)
> > > -	return instruction_pointer(regs) == (unsigned long) &sie_exit;
> > > -#else
> > > -	return false;
> > > -#endif
> > > +	struct stack_frame *stack = (struct stack_frame *)regs->gprs[15];
> > > +
> > > +	if (!stack)
> > > +		return NULL;
> > > +
> > > +	return (struct kvm_sae_block *)stack->sae_block;
> > >   }
> > > -static unsigned long guest_is_user_mode(struct pt_regs *regs)
> > > +enum guest_type {
> > > +	GUEST_TYPE_NONE = 0,
> > > +	GUEST_TYPE_SIE,
> > > +	GUEST_TYPE_SAE,
> > > +};
> > > +
> > > +static enum guest_type is_in_guest(struct pt_regs *regs)
> > >   {
> > > -	return sie_block(regs)->gpsw.mask & PSW_MASK_PSTATE;
> > > +#if IS_ENABLED(CONFIG_KVM)
> > > +	if (user_mode(regs))
> > > +		return GUEST_TYPE_NONE;
> > > +	if (instruction_pointer(regs) == (unsigned long)&sie_exit)
> > > +		return GUEST_TYPE_SIE;
> > > +	if (instruction_pointer(regs) == (unsigned long)&sae_exit)
> > > +		return GUEST_TYPE_SAE;
> > > +#endif
> > > +	return GUEST_TYPE_NONE;
> > >   }
> > 
> > [ ... ]
> > 
> > >   unsigned long perf_arch_instruction_pointer(struct pt_regs *regs)
> > >   {
> > > -	return is_in_guest(regs) ? instruction_pointer_guest(regs)
> > > -				 : instruction_pointer(regs);
> > > +	switch (is_in_guest(regs)) {
> > > +	case GUEST_TYPE_SIE:
> > > +		return sie_block(regs)->gpsw.addr;
> > > +	case GUEST_TYPE_SAE:
> > > +		return sae_block(regs)->pc;
> > > +	default:
> > > +		return instruction_pointer(regs);
> > > +	}
> > >   }
> > 
> > [Severity: High]
> > Can sae_block(regs)->pc cause a NULL pointer dereference when called with
> > synthetic pt_regs from CPU-MF sampling?
> > 
> > In arch/s390/kernel/perf_cpum_sf.c, perf_push_sample() builds a
> > zero-initialized pt_regs (leaving regs.gprs[15] == 0) with the sampled
> > instruction address and pstate in regs.psw, then calls
> > perf_event_overflow() -> ... -> perf_arch_instruction_pointer().
> > 
> > Unlike perf_arch_misc_flags(), which checks !regs->gprs[15] before calling
> > is_in_guest(), neither is_in_guest() nor perf_arch_instruction_pointer()
> > guards against a zero stack pointer.
> > 
> > When a supervisor-mode hardware sample lands on sae_exit, is_in_guest()
> > returns GUEST_TYPE_SAE, sae_block() returns NULL, and sae_block(regs)->pc
> > dereferences a NULL pointer.  With relocated lowcore enabled, address 0 is
> > unmapped and this crashes the host in hardirq context.
> 
> I think this is the same for sie.
> 
> @Hendrik, can you have a look. I might sneak something like this
> in between patch9 and patch10
> 
> 
> 
> 
> Subject: [PATCH] s390/perf: Do not treat cpum_sf sample regs as guest regs
> 
> perf_push_sample() builds a pt_regs from a sample-data entry with only
> the PSW filled in; gprs[15] is zero. If the sampled instruction is
> sie_exit in host kernel mode, perf_prepare_sample() calls
> perf_arch_instruction_pointer(), is_in_guest() returns true and
> instruction_pointer_guest() reads sie_block(regs)->gpsw.addr with
> sie_block() returning NULL. That reads lowcore.per_address, or faults
> if address zero is not mapped.
> 
> perf_arch_misc_flags() already recognizes these regs and returns early.
> Move that check into a helper and let is_in_guest() use it as well.
> Whether a cpum_sf sample is a guest sample is already decided by the
> hardware sample entry; a host sample at sie_exit is host kernel code.
> 
> Fixes: 8c069ff4bd60 ("s390/perf: add support for the CPU-Measurement Sampling Facility")
> Assisted-by: LLM
> ---
>  arch/s390/kernel/perf_event.c | 19 +++++++++++++++----
>  1 file changed, 15 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/s390/kernel/perf_event.c b/arch/s390/kernel/perf_event.c
> index 606750bae508d..fe807ecfdf70a 100644
> --- a/arch/s390/kernel/perf_event.c
> +++ b/arch/s390/kernel/perf_event.c
> @@ -33,9 +33,21 @@ static struct kvm_s390_sie_block *sie_block(struct pt_regs *regs)
>         return (struct kvm_s390_sie_block *)stack->sie_control_block;
>  }
> 
> +/*
> + * pt_regs built by the cpum_sf PMU from a sample-data entry (see
> + * perf_push_sample()) only contain the PSW: gprs[15] is zero and there
> + * is no stack frame to look at. Guest or host is in sde_regs instead.
> + */
> +static bool is_sf_regs(struct pt_regs *regs)
> +{
> +       return regs->int_code == 0x1407 &&
> +              regs->int_parm == CPU_MF_INT_SF_PRA &&
> +              !regs->gprs[15];
> +}
> +
>  static bool is_in_guest(struct pt_regs *regs)
>  {
> -       if (user_mode(regs))
> +       if (user_mode(regs) || is_sf_regs(regs))
>                 return false;
>  #if IS_ENABLED(CONFIG_KVM)
>         return instruction_pointer(regs) == (unsigned long) &sie_exit;
> @@ -87,9 +99,8 @@ unsigned long perf_arch_misc_flags(struct pt_regs *regs)
>          * In this case, perf misc flags can be easily extracted.  Otherwise,
>          * do regular checks on the pt_regs content.
>          */
> -       if (regs->int_code == 0x1407 && regs->int_parm == CPU_MF_INT_SF_PRA)
> -               if (!regs->gprs[15])
> -                       return perf_misc_flags_sf(regs);
> +       if (is_sf_regs(regs))
> +               return perf_misc_flags_sf(regs);
> 
>         if (is_in_guest(regs))
>                 return perf_misc_guest_flags(regs);

Reviewed-by: Hendrik Brueckner <brueckner@linux.ibm.com>
