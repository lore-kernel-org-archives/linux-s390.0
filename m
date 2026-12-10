Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923262;
	b=KgCrvQeEU7yZvkTlrJk9UKZe4eX4/vBi6ED0CMe924bCQqBRV84nzSGG4rM9SewOGDab
	 R/f44liHT/ucnR8YXbkp1Do/rUk1YIws9Ty1xIXHTyzJvKLdDCn3O3533Z3yOHxAivIBe
	 njfw7ZVPhNcoV0l3qL3XYkcQwg8RHaEUWpdhIQTj7K2eV7qJnVFFdL+fgPh/8HrLhbaza
	 VVhx2IUwqvlxmreMEFTDToGGb2dzWKz/KRfhQrIaOWI/RFt27iyCW4QnbMcH0peKE2RMl
	 /UjT3LiP9mZfAL23xAw7xBqy/uMxWmwk1d1I7+fEDg4XQIBcAn00ewwo3LXLHGd8uGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fGrYZVoeZvJ8UbbADGJLVZzaPrn3bBpb/q9YA/5Q89Q=;
	b=Ie7NaBzGAxPz7OTF4VbJTmwyBZd3LLvhxyH10O52vSGm/6UXUnOMS+Zft58jsqYdaok4
	 wM0srTMGgB/cdEw8kyIKuGPM5HDngDmqIJ/OwFg0pdHzNZTPnerTI9H6IzIYv0xQHaynr
	 Sl8DJZ0j/Dy+ZK7G/2md8mI0kEnwI8M8VD3JWMjPPeenmcwnVhkN7BWXgrn6F3ZgHUbB2
	 leQ0TFtygRBsbmANY07MBJBTd3SL4YEaKtnb0wzg8U5TlKYdan5O6d8SpJ0r2cUOVhUrk
	 aY8EeDxPIDYmCWT0a0APlz1WecjMMHoZ6MfmT0EjiLn2GZk7z33YaYc6siGKHpoS+8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfPu4ESM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBEE606A31A;
	Thu, 10 Dec 2026 17:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfPu4ESM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07FB11F00936;
	Thu, 10 Dec 2026 17:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923262;
	bh=fGrYZVoeZvJ8UbbADGJLVZzaPrn3bBpb/q9YA/5Q89Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MfPu4ESMVXhPllFD6PLjMwulcgvWJsp9WyKqfFWnm1JHqtmSq3Hcdf0I33I6Bownv
	 h429VNSsUExCg0p6xx8hjKUlm3B9/AsG9TUBvMFH4EW3TmtNzLRFBv4g87RCXo1eKm
	 U5lmTF9JAspUXhNYcyB5vE4EFxTpKEPI1b8+oE5sZASf6cMj2Z37cJUMkZPK+EK/Oj
	 kWWCDXcBZtGYufMK1EW5p2u1GVdyBrTZe5rfxnEk3eK5IGGB68rZuF+ptreFdDbbb3
	 ORSfrpBMUW1OCfR2/p2RLsVkytQihbAhRjCVws9l2tacyqRlpO5/KLwCxiVkKqDiMh
	 tjbbUF8z39+Kw==
Message-ID: <sashiko-outbox-261732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 4/7] KVM: s390: Properly unmap prefixes when moving
 or deleting memslots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261210165233.277957-5-imbrenda@linux.ibm.com>
References: <20261210165233.277957-1-imbrenda@linux.ibm.com>
 <20261210165233.277957-5-imbrenda@linux.ibm.com>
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
Date: Thu, 10 Dec 2026 17:21:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: s390: premature prefix refresh causes KVM_RUN -EFAULT on
  KVM_MR_MOVE
--

commit 4456db1d556d2e1ae23255a527aa39f17664b7c8
Author: Claudio Imbrenda <imbrenda@linux.ibm.com>

KVM: s390: Properly unmap prefixes when moving or deleting memslots

This commit calls gmap_unmap_prefix() in
s390_kvm_mmu_prepare_memory_region() before dat_delete_slot() when a
memslot is deleted or moved, kicking vCPUs whose prefixes fall in the
removed memslot to refresh their prefix.

> diff --git a/arch/s390/kvm/gmap/kvm_mmu.c b/arch/s390/kvm/gmap/kvm_mmu.c
> index 1dbcdcb895dc8..955cb987f4ce8 100644
> --- a/arch/s390/kvm/gmap/kvm_mmu.c
> +++ b/arch/s390/kvm/gmap/kvm_mmu.c
> @@ -134,6 +134,8 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kv=
m,
>  	scoped_guard(write_lock, &kvm->mmu_lock) {
>  		kvm_s390_update_cmma_dirty(kvm, old);
>  		if (change =3D=3D KVM_MR_DELETE || change =3D=3D KVM_MR_MOVE) {
> +			gmap_unmap_prefix(kvm->arch.gmap, old->base_gfn,
> +					  old->base_gfn + old->npages);
>  			rc =3D dat_delete_slot(kvm->arch.gmap->asce, old->base_gfn, old->npag=
es);

[Severity: High]
Can calling gmap_unmap_prefix() in s390_kvm_mmu_prepare_memory_region()
cause KVM_RUN to fail with -EFAULT during an overlapping KVM_MR_MOVE?

In kvm_set_memslot(), kvm_invalidate_memslot() marks the slot
KVM_MEMSLOT_INVALID before calling kvm_prepare_memory_region(), and
kvm_move_memslot() installs the new slot only after it returns.  Since
kvm->mmu_lock is dropped first, the kicked vCPU can run before the move:

CPU0 (KVM_MR_MOVE)                     CPU1 (vCPU)
kvm_set_memslot()
  kvm_invalidate_memslot()
  s390_kvm_mmu_prepare_memory_region()
    write_lock(&kvm->mmu_lock)
    gmap_unmap_prefix()
      ...                              (kicked out of SIE)
                                       kvm_s390_handle_requests()
                                         kvm_s390_fixup_prefix()
                                           kvm_s390_faultin_gfn()
                                             read_lock(&kvm->mmu_lock)
    dat_delete_slot()
    write_unlock(&kvm->mmu_lock)
                                             ...
                                             kvm_vcpu_gfn_to_memslot()
                                               <-- sees KVM_MEMSLOT_INVALID
  kvm_move_memslot()

When a running vCPU's prefix stays in the overlap of the old and new
memslots, __gfn_to_hva_many() rejects the invalid slot and
kvm_s390_faultin_gfn() returns PGM_ADDRESSING.  kvm_s390_handle_requests()
then turns that into -EFAULT, aborting KVM_RUN back to userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210165233.2779=
57-1-imbrenda@linux.ibm.com?part=3D4
