Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651990;
	b=XXpc+Gcfo/KHExqGUeWLo4pSuq92iH6TL5Hzp2u1NMGUCoJ+MlXRBj5W0DQxRDuyl6Lx
	 IpYsRxL0a3MpWpKymfF/l+UBa8iQNUpeumlKNtpNbe6knI/BrKxrJEy8q28bRLsX8zEte
	 axsDQ2uDwJHLE0lZ5qjU1Gybb7vUpoIjRAs4nstgnPuzug6GZkpPuqAgQZOfMPcWVKNNw
	 pc/810h2qTO1B3wDiIriN/HlaPQuuhXqdy3Jh1MgMnHvk8yW20JY/bvu7tZz0xSCthmJV
	 T8Qe53Q1ARc3KtqN3EeAGyRK4ixWg1ESy8V11i1N+7zG0t8rBJm6T8ohMM4HyTxcKzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QGYnnk/mULz7ou8uaKoBGYaFlAg7dNtt0A3/rH/gxww=;
	b=QMnw3sHFKj/1stsyvvOtUwIZb4VP2jA53liRQKaeDt+UVX6oMQFyWh4wIjGeZoT7bV6c
	 z3WnQ82A/tzHIfQFeozHtnhjfDt2eEOXUrndrrohMCOKIt4PI2QCJ8PwyKL0UuChUZzGS
	 ne5y27C0/r+wQvzrV0NAWqjccSUehj0smd0yD2fUMvYrwA51AanzciQa5jrKs9VDzFLuH
	 RHol630Xt18oi6Gp8jmZQPDpAmN+gAY9ivZ470f+K2zSleTpcUQJyePu4uF7oZcEfA2lf
	 jOrTcT9dsYiQrosCLYx2FRPOMdYbiINkVQ6z187jZBH/oD4/1UkOaNsop+zHlNQg5dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuNQWQEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B48606A31F;
	Mon,  7 Dec 2026 13:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuNQWQEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC7D91F00936;
	Mon,  7 Dec 2026 13:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651990;
	bh=QGYnnk/mULz7ou8uaKoBGYaFlAg7dNtt0A3/rH/gxww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IuNQWQEp/7YknRT6WZ8aelJV9oxyQ5ZMPuDOYlo4WYxQPOhxDbpBn6Nf1G+u/Zytg
	 o9/g6zDEje4HHWLCrLmwKT0bsieS69CRl1JZm9wdE6Lp+zs4ZrZnjcXMuWm+EixyOx
	 ikBZrQVPRUvR38w7lwf/ShBH0CVxK7TdiEZuXrVZVwUa1rqPvwJp62cQRXFDyY9Aox
	 srplNtsasii0hqMBPMilHICfEZPvqrbxvtFeCTAjCg46e2+u200KjX+igE0rJRkehs
	 2NghdYNCdETjve/1dCd2HH7FC6zB1Ag1A4YMRvH4zevwSQ3Ej6/Y8EfUYIiqIYtbHe
	 agy1gP2vs6FBw==
Message-ID: <sashiko-outbox-254191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: s390: arm64: Make __ctxt_sys_reg not evaluate to
 NULL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Grapentin" <gra@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261207-ctxt_fix-v1-1-4d72aad0c127@linux.ibm.com>
References: <20261207-ctxt_fix-v1-1-4d72aad0c127@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:59:49 +0000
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
- [Medium] KVM: s390: arm64: __ctxt_sys_reg() aliases spsr_abt and masks
  -EINVAL
--

commit 39fde125579531771eedb15eea88f63e03ba4486
Author: Andreas Grapentin <gra@linux.ibm.com>

KVM: s390: arm64: Make __ctxt_sys_reg not evaluate to NULL

This commit changes the s390 __ctxt_sys_reg() stub in
arch/s390/include/asm/kvm_host_arm64.h from NULL to (&(ctx)->spsr_abt).

> diff --git a/arch/s390/include/asm/kvm_host_arm64.h b/arch/s390/include/a=
sm/kvm_host_arm64.h
> index 3e69724f17c90..38d5080974193 100644
> --- a/arch/s390/include/asm/kvm_host_arm64.h
> +++ b/arch/s390/include/asm/kvm_host_arm64.h
> @@ -28,7 +28,7 @@ enum vcpu_sysreg;
>  #define KVM_IRQCHIP_NUM_PINS 1
>  #define irqchip_in_kernel(_k) false
> =20
> -#define __ctxt_sys_reg(ctx, reg) NULL
> +#define __ctxt_sys_reg(ctx, reg) (&(ctx)->spsr_abt)
>  struct kvm_cpu_context {
>  	/*
>  	 * These are just for 32 bit, which we don't have, making them RES0.

[Severity: Medium]
Does pointing __ctxt_sys_reg() at spsr_abt alias elr_el1,
spsr[KVM_SPSR_EL1], and spsr[KVM_SPSR_ABT] to the same userspace-visible
field?

spsr_abt is exposed to userspace via core_reg_addr() (extracted from
arch/arm64/kvm/guest.c into arch/s390/kvm/arm64/generated/guest.inc) and
reset in kvm_reset_vcpu_core():

arch/arm64/kvm/guest.c:core_reg_addr() {
    ...
	case KVM_REG_ARM_CORE_REG(elr_el1):
		return __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);

	case KVM_REG_ARM_CORE_REG(spsr[KVM_SPSR_EL1]):
		return __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);

	case KVM_REG_ARM_CORE_REG(spsr[KVM_SPSR_ABT]):
		return &vcpu->arch.ctxt.spsr_abt;
    ...
}

Previously, get_core_reg() and set_core_reg() checked for a NULL return
from core_reg_addr() and rejected the unbacked elr_el1 and
spsr[KVM_SPSR_EL1] registers with -EINVAL.

With this change, KVM_GET_ONE_REG and KVM_SET_ONE_REG return 0 for those
registers instead, and writing any of elr_el1, spsr[KVM_SPSR_EL1], or
spsr[KVM_SPSR_ABT] silently overwrites the other two.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-ctxt_fix-v=
1-1-4d72aad0c127@linux.ibm.com?part=3D1
