Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388028;
	b=SDPcEjdj+Ivofen5EsfnYJ56g2wxRUEoDspmhnf3FLyac/v72SNPWYITiTES68PMdTnk
	 RmypNvvipHtTGbM5l6L4IMGLfCJa2nVZ2wlOmfs4iJOdoTchntzswrR7hNWGriNLiS8uc
	 26qvLKRUXIbsbk9AJezF+ki/Uvgu9Fm1x64d7THu/GZNjVVP0+Bn95GEQYdF/f7BP2mG7
	 o4IIcYG5t8z1KD0x728Ggx8e6uwBinE72vqH/g2cQJ85kL6Kk/0qQTl9tzvSXQCbShjGr
	 GRM7v3GAlXfEDQ2bV1C2uFmwMwnfVBgf5FkY4k79nmzwR9yRPczR/ag1DP3xT5R60Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sABM9uiNZdN8U44BC6kqIXEOwo+gsf5ze5eKLX5XEA0=;
	b=etfGrDP7Alil5wit3tyAlNpT4FQspY/rXjHkRzXLBE3+HLyGo9dtkMbON9yhugkmeOlb
	 zN1MqBFXrlFColhP07IhbUCJk3u/qZexVoDqUHWA/PUYaRQi2s/a968WEUK21LdmRoyw3
	 jQLHGvYRE3LdHFSAo/0FDeQZpj6h8QC+q6mDjwSIyaTnHbwe1L1L09wjAmQJ3+DlkFts8
	 lO9ca+bBcKAJhV1mCTRB+0lXQNOhBv9ujZ4+m5e3eNIlaAH2UN5+lckTuoe9kfx3QbUt3
	 RLzKnsbxHdFmklRoFvAOT9sxUcWBIUqdsv8x8Y3CP//aMXYmJ1Yql1QdCdbbioSJgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Fax/aKrb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FB4606A322;
	Fri,  4 Dec 2026 12:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fax/aKrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F074E1F000C2;
	Fri,  4 Dec 2026 12:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388028;
	bh=sABM9uiNZdN8U44BC6kqIXEOwo+gsf5ze5eKLX5XEA0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fax/aKrbqqOIXNKtJ8TnFN1nYlWrMigtK9NbVZMZQTO1iBPn67RnvnMIe+xPL8kYC
	 gLIcqF+jjxTzxbBOZxkpuayMW2ZEK2EjbF4RlUrMxr0Brg4hmbq7TNInvkYSmwuWwq
	 Z4wdu/yhtZO4CMVPwouTSqUnQgkqEKEnJrrITKMhoaCsJ+D5Z6RUNTGbD80iE3tcci
	 yHjQbAgfh7DjPALoTcFYvUd6KKEcg+75rNM8XHQLE5LBzA0twh+u3d3SigaA71F05N
	 esMHtT2mIkHf+CdwJkJFFECqrXf/r14sXkmbItLnktoBc4a1hM1EJoC+gE7ArAgsx+
	 NOtrsKImOfTWg==
Message-ID: <sashiko-outbox-249822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/10] s390/nmi: Handle MCCKs for SAE guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Grapentin" <gra@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, linux-perf-users@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-7-a8387ee8a380@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
 <20261204-host-irq-v1-7-a8387ee8a380@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:40:27 +0000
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
- [Low] s390/nmi: kvm_sae_backup_mci lacks const, NMI docs, and naming
  consistency
--

commit ea1da7bd08ff16877c0f02eb0a0733ca402a0fd8
Author: Steffen Eiden <seiden@linux.ibm.com>

s390/nmi: Handle MCCKs for SAE guests

This commit detects machine checks during SAE guest execution, redirects
the return address to sae_exit, and forwards guest-relevant machine check
information to KVM ARM64 through a new kvm_sae_backup_mci callback.

> diff --git a/arch/s390/kernel/nmi.c b/arch/s390/kernel/nmi.c
> index 5ff85bb01d946..5cc0bfe221eda 100644
> --- a/arch/s390/kernel/nmi.c
> +++ b/arch/s390/kernel/nmi.c
[ ... ]
> @@ -327,6 +334,31 @@ static bool notrace nmi_registers_valid(union mci mc=
i)
>  }
>  NOKPROBE_SYMBOL(nmi_registers_valid);
> =20
> +void (*kvm_sae_backup_mci)(void *vcpu, struct mcck_volatile_info *mcck_i=
nfo);
> +EXPORT_SYMBOL_FOR_MODULES(kvm_sae_backup_mci, "kvm_arm64");
> +
> +/*
> + * Backup the arm guest's machine check info to its vCPU
> + * For arm guests the vcpu pointer is stored to the sf during SAE
> + * The handling is forwarded via a callback.
> + */
> +static void notrace sae_backup_mci(void *vcpu)
> +{
> +	struct mcck_volatile_info mcck_backup =3D { 0 };
> +
> +	if (!vcpu || !kvm_sae_backup_mci) {
> +		/* Something's seriously wrong, stop system. */
> +		s390_handle_damage();
> +	}
> +
> +	mcck_backup.mcic =3D get_lowcore()->mcck_interruption_code & ~MCCK_CODE=
_NO_GUEST;
> +	mcck_backup.ext_damage_code =3D get_lowcore()->external_damage_code;
> +	mcck_backup.failing_storage_address =3D get_lowcore()->failing_storage_=
address;
> +
> +	kvm_sae_backup_mci(vcpu, &mcck_backup);
> +}
> +NOKPROBE_SYMBOL(sae_backup_mci);

[Severity: Low]
Should the NMI-context and lifetime contract for kvm_sae_backup_mci be
documented in arch/s390/include/asm/nmi.h or arch/s390/kernel/nmi.c?

sae_backup_mci() calls it from NMI context (notrace, NOKPROBE_SYMBOL)
with a stack-local mcck_backup, so the handler must be NMI-safe (no
sleeping or normal locks), copy *mcck_info before returning, and stay
registered while any SAE vCPU can run.

Since mcck_backup is a read-only input, mcck_info could also be const
struct mcck_volatile_info *.

Finally, the name and vcpu parameter type (kvm_sae_backup_mci(void *vcpu,
...)) differ from the sibling kvm_arm64 callback in
arch/s390/include/asm/irq.h added by commit "s390/irq: Add kvm_exit
callback for arm-on-s390" (kvm_s390_arm64_vcpu_exit(unsigned long vcpu)).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-host-irq-v=
1-0-a8387ee8a380@linux.ibm.com?part=3D7
