Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000482;
	b=IilCDJ2btqnCpXb0XbHQh2xekArqs+XJdadDtgbTHfawVmwBdYYhZ9P9q21aR+E5J9qN
	 pls6zuPdxkAEZdHnmHBDvCRJ2Yg2mwXB4PZaJc52lx5kK+V86CVho0uWWbd+adoyCQOHB
	 yMJA3j1EUeo9i5Cbtbw8Eysty/0D6T580bXEZuwHnNtVO+WrlXNHDQsZ0VvuHptZgnvsT
	 QoXzwiQl5foKBaAZXr6NbbcDToJ+pl3leAmM9lSyCbILC562Y7CFuvs5XJ4CDeQWLZ6lw
	 /nC16yBtFYgcICRnCW7GWUgfOGdYv/1Ij/1LcEZ4dRbwv6fqPZBbawIyJ9kzWhYRVhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ACsqGSjpZ7tVQngKJSpeBoJCbhNLdmYJJLYMh5VWlGA=;
	b=GnSOi00HJF0jrMbV2kGCw1BtaFG809DxlS6oFO6jstywOds9tW6gPLhs7YtFmtV6Qsrs
	 xCikhkIppHumcg4CjYwdjyJ6s0koPmlMEPq8myTWNBjfQLdt119tzt+UuCJUl7QDvDDBg
	 jpAWddPQmqSzpeZycU2rrMt8fzqY+tCpoilvrTDjuoKAecgBErl87fDzlTuNpwcwHu3Bx
	 7rvE5BQAkxCWMUbPInMiD3yc+QbrM2gzQBT2DCQq+ltacbBbGOaaw2W9MP4UAtwS9WMLa
	 DxYsLvcd4HYqjiyLIzk1svSZoYrdKgJPtAqqyqQEqi6B1L/1vmyi64g7mHJPkNVQCuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ9p92R8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32ACA606A31A;
	Fri, 11 Dec 2026 14:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ9p92R8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D57F1F01563;
	Fri, 11 Dec 2026 14:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000481;
	bh=ACsqGSjpZ7tVQngKJSpeBoJCbhNLdmYJJLYMh5VWlGA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oQ9p92R8h0SStvFBPWe92kCU10eQ+RzP8hyl8stexQy1Mmx8+jTIn9JYoNapSyLAx
	 kBRaR+BkoReJpzMrx5GNdo7Dza03C73XZvVVqLMxxCOJRwvBmebBf8sIIgB/gxd6cF
	 Rh2/jdtZryYRFKTighUwIWVX/hb2FEXfz105Ynvw4BDQNDnmPvgPlUhxRr9qwlJnnI
	 IuHPGDpevMxGQ39vwBdq6GP+56NUBGEIbabAIaBPCYCHCJMTpHD6c8VwYsyen1tMW/
	 bXkojOlHD780zeOEcvnw9OFotwWeL8Xuk+xFi4HlyHmA/g6Wu915sGQL8aI5oYE8rH
	 s0tB7+VS5cubw==
Message-ID: <sashiko-outbox-263729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] KVM: s390: Properly unmap prefixes when moving
 or deleting memslots
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261211141911.286908-4-imbrenda@linux.ibm.com>
References: <20261211141911.286908-1-imbrenda@linux.ibm.com>
 <20261211141911.286908-4-imbrenda@linux.ibm.com>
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
Date: Fri, 11 Dec 2026 14:48:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: s390: premature prefix refresh causes KVM_RUN -EFAULT on
  KVM_MR_MOVE
--

commit 171eb4c6f7cda982c2662585f96f47f0a72e3014
Author: Claudio Imbrenda <imbrenda@linux.ibm.com>

KVM: s390: Properly unmap prefixes when moving or deleting memslots

This commit calls gmap_unmap_prefix() in s390_kvm_mmu_prepare_memory_region=
()
when deleting or moving a memslot so affected vCPUs exit SIE and refresh
their prefixes.

> diff --git a/arch/s390/kvm/gmap/kvm_mmu.c b/arch/s390/kvm/gmap/kvm_mmu.c
> index 7c03e27f65e69..0849ef712176c 100644
> --- a/arch/s390/kvm/gmap/kvm_mmu.c
> +++ b/arch/s390/kvm/gmap/kvm_mmu.c
> @@ -109,6 +109,8 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kv=
m,
>  	scoped_guard(write_lock, &kvm->mmu_lock) {
>  		kvm_s390_update_cmma_dirty(kvm, old);
>  		if (change =3D=3D KVM_MR_DELETE || change =3D=3D KVM_MR_MOVE) {
> +			gmap_unmap_prefix(kvm->arch.gmap, old->base_gfn,
> +					  old->base_gfn + old->npages);
>  			rc =3D dat_delete_slot(kvm->arch.gmap->asce, old->base_gfn, old->npag=
es);
>  			/*
>  			 * The parent entries were removed without vsie unshadow

[Severity: High]
Can this cause a running vCPU to fail KVM_RUN with -EFAULT during an
overlapping KVM_MR_MOVE?

In kvm_set_memslot(), KVM_MR_MOVE installs invalid_slot (flagged
KVM_MEMSLOT_INVALID) via kvm_invalidate_memslot() before calling
kvm_prepare_memory_region().  The new memslot is only activated later in
kvm_move_memslot().

Because s390_kvm_mmu_prepare_memory_region() drops kvm->mmu_lock before
returning, a kicked vCPU can run its prefix refresh while invalid_slot is
still active:

CPU0 (KVM_MR_MOVE)                     CPU1 (vCPU in KVM_RUN)
kvm_set_memslot()
  kvm_invalidate_memslot()
  s390_kvm_mmu_prepare_memory_region()
    write_lock(&kvm->mmu_lock)
    gmap_unmap_prefix()
                                       exit SIE, KVM_REQ_REFRESH_GUEST_PREF=
IX
                                       kvm_s390_fixup_prefix()
                                         kvm_s390_faultin_gfn()
                                           wait read_lock(&kvm->mmu_lock)
    dat_delete_slot() / dat_create_slot()
    write_unlock(&kvm->mmu_lock)
                                           read_lock/unlock(&kvm->mmu_lock)
                                           kvm_vcpu_gfn_to_memslot()
                                             -> invalid_slot
                                           __kvm_faultin_pfn()
                                             -> KVM_PFN_NOSLOT
                                           return PGM_ADDRESSING <-- -EFAULT
  kvm_move_memslot()

When kvm_s390_fixup_prefix() returns PGM_ADDRESSING,
kvm_s390_handle_requests() converts it to -EFAULT and aborts KVM_RUN to
userspace.  Contrary to the commit message, holding kvm->mmu_lock in write
mode here does not wait for the new memslot to be installed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211141911.2869=
08-1-imbrenda@linux.ibm.com?part=3D3
