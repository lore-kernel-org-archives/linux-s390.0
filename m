Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388052;
	b=sHV3JwNoh3eggNDDm8cD/+vEY0TgNqCNZAknIcbG2ABZ61nliphuxtWvDhjqAvv3uwiz
	 Z9IZDfrnM+XmXKN8L00Y6IUvnEdLMPS5HbP40mjNScyu0tmICjUged0MNsQ3h2BpqE7o9
	 m5ZDOr2rx9wDwHfgz8oQ1fZZYdqgLd77NOJop0MJ2Ge3sSBHSE4pw+8H8WqAK3KOqwwaR
	 ZefLaLO929+2pQnkwmVlVt3aqtqNYoddZ+uCQkmHg+8k3yiI1gkuW5mZL9hGCv7a9NmBf
	 rA4JFOCe6SXD9r7I2iR3dfY67nwlylgpZuS3L/o98kX5XrGE2piMIbSklsdpMRmPm+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PoUzVEKrZxUzftdV5r8wtHIcXzt4P/bPv3pfYLBU84A=;
	b=StfyHawhlvrGSniBsEY2ZnrQNaUQLJlcPsuP7e+IX6H93y2Zq/6D3wLz3CD8A0HX0jJ8
	 GCNYsd5cO62CvsVI8VWZ98aRkTWcVWFLltwnfqHVqrBiGyX0D2GZw5yKU4tUpU88SJwJg
	 cxzo4nJFJnqxwQ7FbdS9CmNKO4VIKEoA4keaWAhA1VFlX+qM663DybBG8GREKyMXH+ilQ
	 ZdPf7aabPXeKm3Z6VqYoQNgx9yCN/5jpS50JsOBGCMDoltNQJCr7jeaIDsuCYd0QaDi8N
	 fGuNzqjYrfmdSQQl79V7CO6glKm+xJOM48JXF9zHyi3nnps6vulWQJ8WwJSjQdYpEuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSoe13JF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242C5606A322;
	Fri,  4 Dec 2026 12:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSoe13JF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48DBF1F00934;
	Fri,  4 Dec 2026 12:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388051;
	bh=PoUzVEKrZxUzftdV5r8wtHIcXzt4P/bPv3pfYLBU84A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SSoe13JFxdgInrdpxrf1Q9httmUuWYJavHgTOCiEwFLnLBlugPLiewt7+wfiEaS9p
	 YKA9tgLflvVyWW8GMoFy2HXd6Qm13dnK+alSVjsk7c2Uz9oVJvie7SsBBcjCnNP+ik
	 xyycRRNVWm7JsNVuGGStPqpuw6wcNXZrH6tNV6RlrtPIuRSaHP/nq7ImJd3zRqhNbJ
	 1QVkCqTJZl/0v6Hz3Ab+cSMp6wUa+t1qj/ejYiwmK4WZV2p4Atlmeye9t5dRft60mo
	 vqegTSPgFelbE/D4fvlWNUSUHUiMEYAN3KKsh+HZ0HWJ0WXCasAghPjVUPcJ4a3/nz
	 nLAy78PCtCccg==
Message-ID: <sashiko-outbox-249824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/10] s390/irq: Add kvm_exit callback for arm-on-s390
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Grapentin" <gra@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-4-a8387ee8a380@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-4-a8387ee8a380@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:40:49 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] s390/irq: unchecked NULL callback call in do_io_irq() and
  do_ext_irq()
--

commit e528519193b93752293d4af6e726617d00f21faf
Author: Sven Schnelle <svens@linux.ibm.com>

s390/irq: Add kvm_exit callback for arm-on-s390

This commit tracks SAE guest execution in thread_info.guest, redirects
host external and I/O interrupts during SAE to sae_exit, and invokes a
new kvm_s390_arm64_vcpu_exit callback from do_io_irq() and do_ext_irq().

> diff --git a/arch/s390/kernel/irq.c b/arch/s390/kernel/irq.c
> index 8f21bea349a65..4cc30ae637943 100644
> --- a/arch/s390/kernel/irq.c
> +++ b/arch/s390/kernel/irq.c
> @@ -142,6 +142,9 @@ static int irq_pending(struct pt_regs *regs)
>  	return CC_TRANSFORM(cc);
>  }
> =20
> +void (*kvm_s390_arm64_vcpu_exit)(unsigned long vcpu);
> +EXPORT_SYMBOL_FOR_MODULES(kvm_s390_arm64_vcpu_exit, "kvm_arm64");
> +
>  void noinstr do_io_irq(struct pt_regs *regs)
>  {
>  	struct pt_regs *old_regs;
> @@ -163,6 +166,9 @@ void noinstr do_io_irq(struct pt_regs *regs)
>  			current->thread.last_break =3D regs->last_break;
>  	}
> =20
> +	if (test_pt_regs_flag(regs, PIF_GUEST_SAE))
> +		kvm_s390_arm64_vcpu_exit(regs->sae_vcpu);
> +
>  	if (from_idle)
>  		account_idle_time_irq();
> =20
> @@ -204,6 +210,9 @@ void noinstr do_ext_irq(struct pt_regs *regs)
>  			current->thread.last_break =3D regs->last_break;
>  	}
> =20
> +	if (test_pt_regs_flag(regs, PIF_GUEST_SAE))
> +		kvm_s390_arm64_vcpu_exit(regs->sae_vcpu);
> +
>  	regs->int_code =3D get_lowcore()->ext_int_code_addr;
>  	regs->int_parm =3D get_lowcore()->ext_params;
>  	regs->int_parm_long =3D get_lowcore()->ext_params2;

[Severity: Medium]
Can do_io_irq() and do_ext_irq() call kvm_s390_arm64_vcpu_exit while it
is still NULL at this commit?

arm_vcpu_enter_exit() already invokes sae(), and this patch sets
TI_GUEST_SAE and _PIF_GUEST_SAE before anything assigns
kvm_s390_arm64_vcpu_exit.  A host timer or I/O interrupt during SAE
execution will dereference NULL in hardirq context and break git bisect.

Commit "KVM: s390: arm64: Enable host irq" registers the callback later
in the series, so checking kvm_s390_arm64_vcpu_exit for NULL here would
keep this commit bisectable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-host-irq-v=
1-0-a8387ee8a380@linux.ibm.com?part=3D4
