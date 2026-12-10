Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922804;
	b=VleNKq3Je1sDa4uOHUM1ve166MuFXZvuPr8i0HbVKM2Q+mfoaKeRNUzSrMs3PaBjy7lg
	 rFcb1l/4y85qBgaMJbUSy4ceyOPrh+7X7aAhaw4ajKT/RPScnMaSLocoSn8xVRGNL0NIw
	 1XsuFS/dlV515k+4mdVDdGXYGiSUfHFhM7d34vI9ulHodakdRfD2cFizxR0N0JYrE0jS9
	 0KIw7eqdNEar8pDnxhcADmz3tbvXLV+qw4dWry6cyoaobxh/crsCfQOXk56ZCD+/GcTpU
	 WIL4+oE/GtaF4nJYH3I1M4aQ6fZb77djqvJZ0ieZVAmAgJODvjUQbacyebRlIQIRhvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r1BF+L79NaskiEuihYykFS7O1FO/TMzyixpLFjXjmFU=;
	b=i1SmYI42xwPZ4kSVG9uFhcAN/lNrCgFETO/z80Eja4IqgaE+BsmqZGNn4EfhxWUAuB2u
	 8xqmdetLzjZWZYG+okP/hvP6kyz25BGMk0XEZAn3mF8blq7gpW4Nao9e0fVxxWXVixSSq
	 JF7kWrbW28nSOa2BtFKxXwLjjBtbxOyv+q9eyL9jdIwiQ3twZrR6GF3DfV9HZlXp4DkEl
	 gRUBmCRNbtNwSTuD/4tITnnoJx/lxNKPJnlJjw2wWTDwMgSL4ibQ/gvjo6/YGzJJeKtc3
	 bRvLAxo0izh9jq7F5mm2F1oZBmEgS5Gupq0w3bs3A0IOTksyIXljAEvkz5rpKUknm8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnhbTxJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2922606A31A;
	Thu, 10 Dec 2026 17:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnhbTxJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7541F0092B;
	Thu, 10 Dec 2026 17:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922804;
	bh=r1BF+L79NaskiEuihYykFS7O1FO/TMzyixpLFjXjmFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fnhbTxJePSc/70wjBXSh4i0tsqF8IFeZ4f+t0jVEHSNGpNDsOey23xDJwq+1lZ9WC
	 bymaOrMmzr5yetnHk5rFM7xEt72XaEMiDie7PcTwYrTgYE4EL6Tgz+erZRFDb7EATj
	 NGDaJ3FYi0ENP8NOQ5r7rEaF51bfj0bqw1P1BvxNHhb2ooPnIjK5dMAKd2/69xPEMa
	 K2juVwoQ+mt+TBFmKUyCt3AZCxD22FgmKR1EDvLs5joKgEmiU2kkTDAGlPUCoPXcCu
	 U7HBtkKOxtOvIgE6LKHKltGff0M94a60T+wBb904BihsUK/roOZVjcJGeph4pmpS5F
	 XHc9No+XPP+BQ==
Message-ID: <sashiko-outbox-261718@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/7] KVM: s390: Prevent removing memslots containing
 prefixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210165233.277957-3-imbrenda@linux.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
 <20261210165233.277957-3-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:13:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: s390: is_gfn_still_in_memslot() allows racy overlapping
  prefix moves
- [Medium] KVM: s390: s390_kvm_mmu_prepare_memory_region() checks
  stopped vCPU prefixes
--

commit d8696e599850bf373a6e31ffd1c6e156fcf8f0cf
Author: Claudio Imbrenda <imbrenda@linux.ibm.com>

KVM: s390: Prevent removing memslots containing prefixes

This commit adds a check in s390_kvm_mmu_prepare_memory_region() to reject
KVM_MR_DELETE and KVM_MR_MOVE operations when a vCPU's two-page prefix would
no longer be covered by the memslot.

> diff --git a/arch/s390/kvm/gmap/kvm_mmu.c b/arch/s390/kvm/gmap/kvm_mmu.c
> index 7c03e27f65e69..1dbcdcb895dc8 100644
> --- a/arch/s390/kvm/gmap/kvm_mmu.c
> +++ b/arch/s390/kvm/gmap/kvm_mmu.c
> @@ -46,6 +46,14 @@ int s390_kvm_mmu_get_dirty_log(struct kvm *kvm, struct=
 kvm_dirty_log *log)
>  	return r;
>  }
> =20
> +static inline bool is_gfn_still_in_memslot(const struct kvm_memory_slot =
*oldslot,
> +					   struct kvm_memory_slot *newslot, gfn_t gfn)
> +{
> +	if (!is_gfn_in_memslot(oldslot, gfn))
> +		return true;
> +	return newslot ? is_gfn_in_memslot(newslot, gfn) : false;
> +}

[Severity: Medium]
Can an overlapping KVM_MR_MOVE on a prefix-containing memslot race with a
running vCPU and fail KVM_RUN?

is_gfn_still_in_memslot() allows KVM_MR_MOVE when prefix_gfn and
prefix_gfn + 1 stay in newslot.  However, kvm_set_memslot() calls
kvm_invalidate_memslot() before s390_kvm_mmu_prepare_memory_region(), and
kvm_move_memslot() only installs new after kvm->mmu_lock is dropped:

CPU0 (KVM_MR_MOVE)                  CPU1 (KVM_RUN)
kvm_set_memslot()
  kvm_invalidate_memslot()
    /* slot is KVM_MEMSLOT_INVALID */
  s390_kvm_mmu_prepare_memory_region()
    write_lock(&kvm->mmu_lock)
    dat_delete_slot() / dat_create_slot()
    write_unlock(&kvm->mmu_lock)
                                    kvm_s390_fixup_prefix()
                                      kvm_s390_faultin_gfn()
                                        read_lock(&kvm->mmu_lock)
                                        __kvm_faultin_pfn()
                                          <-- sees KVM_MEMSLOT_INVALID
  kvm_move_memslot()

When a vCPU faults in its prefix in that window, kvm_s390_faultin_gfn()
returns PGM_ADDRESSING and aborts KVM_RUN (returning -EFAULT after commit
"KVM: s390: Return proper error if kvm_s390_fixup_prefix() fails").

Commit "KVM: s390: Properly unmap prefixes when moving or deleting memslots"
directly triggers this race by kicking vCPUs with
KVM_REQ_REFRESH_GUEST_PREFIX right before kvm->mmu_lock is dropped.

Even without the race, KVM_MR_MOVE keeps userspace_addr and npages fixed wh=
ile
shifting base_gfn, so an overlapping move silently rebinds the prefix pages=
 to
different host pages.  Rejecting any KVM_MR_MOVE whose old slot contains a
vCPU prefix via is_gfn_in_memslot(old, ...) would avoid both issues.

> @@ -61,6 +69,23 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
>  	if (kvm_s390_pv_get_handle(kvm))
>  		return -EINVAL;
> =20
> +#if KVM_S390_MANAGES_S390_GUEST
> +	if (change =3D=3D KVM_MR_DELETE || change =3D=3D KVM_MR_MOVE) {
> +		struct kvm_vcpu *vcpu;
> +		gfn_t prefix_gfn;
> +		unsigned long i;
> +
> +		kvm_for_each_vcpu(i, vcpu, kvm) {
> +			prefix_gfn =3D gpa_to_gfn(kvm_s390_get_prefix(vcpu));
> +
> +			if (!is_gfn_still_in_memslot(old, new, prefix_gfn))
> +				return -EINVAL;
> +			if (!is_gfn_still_in_memslot(old, new, prefix_gfn + 1))
> +				return -EINVAL;
> +		}
> +	}
> +#endif /* KVM_S390_MANAGES_S390_GUEST */

[Severity: Medium]
Does checking stopped vCPUs here break userspace VMMs that delete and recre=
ate
memslot 0 while vCPUs are stopped?

kvm_arch_vcpu_create() sets every vCPU's prefix to 0 in CPUSTAT_STOPPED
state, and KVM has no vCPU destroy ioctl.  Because deleting and recreating a
memslot is the only way to resize it or change userspace_addr, any memslot
covering GPA 0..0x1fff can never be resized or replaced once a vCPU exists.

This also adds an undocumented -EINVAL restriction for s390 in
Documentation/virt/kvm/api.rst.  Skipping stopped vCPUs with
is_vcpu_stopped() would avoid regressing VMMs that reconfigure memslots whi=
le
vCPUs are stopped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210165233.2779=
57-1-imbrenda@linux.ibm.com?part=3D2
